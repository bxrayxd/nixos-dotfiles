# Autologin + gnome-keyring glue.
#
# With SDDM autologin there's no password at login, so the keyring starts
# locked. Hyprland then locks the screen with noctalia right away, and typing
# the password there unlocks the `login` keyring through PAM.
#
# Two things still go wrong without this helper:
#  1. Apps store their secrets in the separate `Default` keyring (Zed, Brave,
#     noctalia's clipboard key). Its password is saved in `login`, but it is
#     only unlocked when something explicitly asks, so plain lookups from apps
#     return "not found" and e.g. Zed signs you out.
#  2. noctalia reads its clipboard-encryption key at startup, before you've
#     typed the password, finds the keyring locked and gives up. It only
#     retries when the keyring service *appears*, not when it *unlocks*.
#
# keyring-unlock-sync (started from hypr/env.lua) waits for the unlock, opens
# `Default` silently with the saved password, then restarts noctalia once.
{ pkgs, ... }:
let
  keyring-unlock-sync = pkgs.writeShellApplication {
    name = "keyring-unlock-sync";
    runtimeInputs = with pkgs; [ systemd libsecret procps util-linux coreutils ];
    text = ''
      locked() {
        busctl --user get-property org.freedesktop.secrets \
          "/org/freedesktop/secrets/collection/$1" \
          org.freedesktop.Secret.Collection Locked 2>/dev/null
      }

      # 1. Wait until the password has been typed at the lock screen.
      until [ "$(locked login)" = "b false" ]; do sleep 1; done

      # 2. Unlock `Default`. A lookup through libsecret goes through the unlock
      #    prompt, which gnome-keyring answers silently with the password
      #    stored in `login`. The secret itself is discarded.
      if [ "$(locked Default)" = "b true" ]; then
        timeout 30 secret-tool lookup application noctalia >/dev/null 2>&1 || true
      fi

      # 3. Restart noctalia so it re-reads its clipboard key from the keyring.
      if pkill -x .noctalia-wrapp; then
        while pgrep -x .noctalia-wrapp >/dev/null; do sleep 0.2; done
        setsid -f noctalia >/dev/null 2>&1
      fi
    '';
  };
in
{
  home.packages = [ keyring-unlock-sync ];
}
