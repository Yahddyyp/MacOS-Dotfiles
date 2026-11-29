{ pkgs, ... }:
{
  programs.firefox = {
    enable = true;
    package = null;

    policies = {
      DisableAppUpdate = true;
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DontCheckDefaultBrowser = true;
      OfferToSaveLogins = false;
      PasswordManagerEnabled = false;

      FirefoxHome = {
        Search = false;
        TopSites = false;
        SponsoredTopSites = false;
        Highlights = false;
        Pocket = false;
        SponsoredPocket = false;
        Snippets = false;
      };

      UserMessaging = {
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        UrlbarInterventions = false;
        SkipOnboarding = true;
        MoreFromMozilla = false;
      };
    };

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      search = {
        force = true;
        default = "ddg";
        privateDefault = "ddg";

        order = [
          "ddg"
          "No AI DuckDuckgo"
          "MyNixOS"
          "GitHub"
          "Youtube"
          "Reddit"
          "Google Maps"
          "Amazon"
          "Spotify"
          "ChatGPT"
        ];

        engines = {
          "No AI DuckDuckgo" = {
            urls = [{ template = "https://noai.duckduckgo.com/?q={searchTerms}"; }];
            definedAliases = [ "noai" ];
          };

          "Reddit" = {
            urls = [{ template = "https://www.reddit.com/search/?q={searchTerms}"; }];
            definedAliases = [ "rd" ];
          };

          "Google Maps" = {
            urls = [{ template = "https://www.google.com/maps/search/{searchTerms}"; }];
            definedAliases = [ "gm" ];
          };

          "Amazon" = {
            urls = [{ template = "https://www.amazon.in/s?k={searchTerms}"; }];
            definedAliases = [ "Amz" ];
          };

          "Spotify" = {
            urls = [{ template = "https://open.spotify.com/search/{searchTerms}"; }];
            definedAliases = [ "S" ];
          };

          "ChatGPT" = {
            urls = [{ template = "https://chatgpt.com/?q={searchTerms}&hints=search"; }];
            definedAliases = [ "cg" ];
          };

          "GitHub" = {
            urls = [{ template = "https://github.com/search?q={searchTerms}"; }];
            definedAliases = [ "gh" ];
          };

          "Youtube" = {
            urls = [{ template = "https://www.youtube.com/results?search_query={searchTerms}"; }];
            definedAliases = [ "yt" ];
          };

          "MyNixOS" = {
            urls = [{ template = "https://mynixos.com/search?q={searchTerms}"; }];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "nix" ];
          };
        };
      };

      settings = {
        "sidebar.verticalTabs" = true;
        "sidebar.visibility" = "expand-on-hover";
        "sidebar.main.tools" = "opentabs,history";
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.bookmarks.showMobileBookmarks" = false;
        "browser.bookmarks.restore_default_bookmarks" = false;

        "font.default.x-western" = "sans-serif";
        "font.name.sans-serif.x-western" = "Maple Mono NF";
        "font.name.serif.x-western" = "Maple Mono NF";
        "font.name.monospace.x-western" = "Maple Mono NF";  

        "font.size.monospace.x-western" = 16;
        "font.size.variable.x-western" = 16;
        "font.size.variable.x-unicode" = 16;
        "font.size.monospace.x-unicode" = 16;

        "browser.theme.toolbar-theme" = 0; 
        "layout.css.prefers-color-scheme.content-override" = 0; 

        "browser.ai.control.default" = "blocked";
        "browser.ai.control.linkPreviewKeyPoints" = "blocked";
        "browser.ai.control.pdfjsAltText" = "blocked";
        "browser.ai.control.sidebarChatbot" = "blocked";
        "browser.ai.control.smartTabGroups" = "blocked";
        "browser.ai.control.smartWindow" = "blocked";
        "browser.ai.control.speechRecognition" = "blocked";
        "browser.ai.control.translations" = "blocked";
        "browser.ml.chat.enabled" = false;
        "browser.ml.chat.page" = false;
        "browser.ml.linkPreview.enabled" = false;
        "browser.smartwindow.memories.generateFromConversation" = false;
        "browser.smartwindow.memories.generateFromHistory" = false;
        "browser.tabs.groups.smart.enabled" = false;
        "browser.tabs.groups.smart.userEnabled" = false;
        "browser.translations.enable" = false;
        "pdfjs.enableAltText" = false;

        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.feeds.topsites" = false;
        "browser.newtabpage.activity-stream.hideLogo" = true;
        "browser.newtabpage.activity-stream.showSearch" = false;
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredCheckboxes" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.widgets.enabled" = false;
        "browser.newtabpage.activity-stream.newtabWallpapers.user.enabled" = true;

        "browser.startup.page" = 3;
        "browser.ctrlTab.sortByRecentlyUsed" = true;
        "browser.tabs.loadInBackground" = false;
        "browser.warnOnQuitShortcut" = false;
        "browser.shell.checkDefaultBrowser" = false;
        "general.autoScroll" = false;
        "layout.spellcheckDefault" = 0;

        "browser.urlbar.suggest.searches" = false;
        "signon.rememberSignons" = false;
        "signon.autofillForms" = false;
        "signon.generation.enabled" = false;
        "signon.management.page.breach-alerts.enabled" = false;
        "signon.firefoxRelay.feature" = "disabled";

        "extensions.formautofill.creditCards.enabled" = false;
        "extensions.formautofill.addresses.enabled" = false;
        "dom.forms.autocomplete.formautofill" = true;

        "network.dns.disablePrefetch" = true;
        "network.http.speculative-parallel-limit" = 0;
        "network.prefetch-next" = false;
        "nimbus.rollouts.enabled" = false;
        "privacy.clearOnShutdown_v2.formdata" = true;

        "network.trr.mode" = 2;
        "network.trr.uri" = "https://mozilla.cloudflare-dns.com/dns-query";
        "network.trr.default_provider_uri" = "https://mozilla.cloudflare-dns.com/dns-query";
        "network.trr.custom_uri" = "https://mozilla.cloudflare-dns.com/dns-query";
        "doh-rollout.disable-heuristics" = true;

        "privacy.globalprivacycontrol.enabled" = true;
        "privacy.globalprivacycontrol.functionality.enabled" = true;
        "privacy.globalprivacycontrol.pbmode.enabled" = true;

        "browser.pageActions.persistedActions" = builtins.toJSON {
          ids = [ "bookmark" ];
          idsInUrlbar = [ "bookmark" ];
          idsInUrlbarPreProton = [ ];
          version = 1;
        };

        "browser.uiCustomization.state" = builtins.toJSON {
          placements = {
            widget-overflow-fixed-list = [ ];
            unified-extensions-area = [
              "ublock0_raymondhill_net-browser-action"
              "sponsorblocker_ajay_app-browser-action"
              "_d7742d87-e61d-4b78-b8a1-b469842139fa_-browser-action"
              "_04188724-64d3-497b-a4fd-7caffe6eab29_-browser-action"
              "_762f9885-5a13-4abd-9c77-433dcd38b8fd_-browser-action"
              "firefoxcolor_mozilla_com-browser-action"
              "addon_darkreader_org-browser-action"
              "_7a7a4a92-a2a0-41d1-9fd7-1e92480d612d_-browser-action"
              "78272b6fa58f4a1abaac99321d503a20_proton_me-browser-action"
            ];
            nav-bar = [
              "back-button"
              "forward-button"
              "stop-reload-button"
              "customizableui-special-spring1"
              "vertical-spacer"
              "urlbar-container"
              "customizableui-special-spring2"
              "downloads-button"
              "fxa-toolbar-menu-button"
              "reset-pbm-toolbar-button"
              "unified-extensions-button"
              "smartwindow-group-tabs-button"
              "ai-window-toggle"
            ];
            TabsToolbar = [ ];
            vertical-tabs = [
              "tabbrowser-tabs"
            ];
            PersonalToolbar = [
              "import-button"
              "personal-bookmarks"
            ];
          };
          seen = [
            "reset-pbm-toolbar-button"
            "smartwindow-group-tabs-button"
            "ai-window-toggle"
            "developer-button"
            "screenshot-button"
            "_d7742d87-e61d-4b78-b8a1-b469842139fa_-browser-action"
            "ublock0_raymondhill_net-browser-action"
            "_04188724-64d3-497b-a4fd-7caffe6eab29_-browser-action"
            "_762f9885-5a13-4abd-9c77-433dcd38b8fd_-browser-action"
            "firefoxcolor_mozilla_com-browser-action"
            "addon_darkreader_org-browser-action"
            "_7a7a4a92-a2a0-41d1-9fd7-1e92480d612d_-browser-action"
            "sponsorblocker_ajay_app-browser-action"
            "78272b6fa58f4a1abaac99321d503a20_proton_me-browser-action"
          ];
          dirtyAreaCache = [
            "nav-bar"
            "TabsToolbar"
            "vertical-tabs"
            "PersonalToolbar"
            "unified-extensions-area"
          ];
          currentVersion = 28;
          newElementCount = 5;
        };
      };
    };
  };

  catppuccin.firefox = {
    enable = true;
    flavor = "mocha";
    accent = "mauve";
    force = true;
  };
}
