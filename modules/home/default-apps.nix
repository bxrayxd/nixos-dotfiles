# Default applications (writes ~/.config/mimeapps.list)
{ lib, ... }:
let
  browser = "zen.desktop";
  imageViewer = "imv.desktop";

  imageTypes = [
    "image/png" "image/jpeg" "image/gif" "image/webp" "image/bmp"
    "image/tiff" "image/svg+xml" "image/avif" "image/heif" "image/x-portable-pixmap"
  ];
  browserTypes = [
    "text/html" "application/xhtml+xml"
    "x-scheme-handler/http" "x-scheme-handler/https" "x-scheme-handler/chrome"
    "application/x-extension-htm" "application/x-extension-html"
    "application/x-extension-shtml" "application/x-extension-xhtml"
    "application/x-extension-xht"
  ];
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications =
      lib.genAttrs imageTypes (_: imageViewer)
      // lib.genAttrs browserTypes (_: browser)
      // {
        "x-scheme-handler/about" = "brave-browser.desktop";
        "x-scheme-handler/unknown" = "brave-browser.desktop";
        "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
      };
  };
}
