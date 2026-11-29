{ inputs, pkgs, ... }:
{
  imports = [ inputs.zen-browser.homeModules.beta ];

  home.file."Library/Application Support/zen/Profiles/default/customKeys.json".text = builtins.toJSON {
    key_undoCloseWindow = {
      modifiers = "control";
      key = "A";
    };

    key_restoreLastClosedTabOrWindowOrSession = {
      modifiers = "accel,shift";
      key = "S";
    };

    key_screenshot = {
      modifiers = "accel,shift";
      key = "E";
    };

    key_privatebrowsing = {
      modifiers = "accel,shift";
      key = "N";
    };

    key_gotoHistory = {
      modifiers = "accel,shift";
      key = "Y";
    };

    key_toggleReaderMode = {
      modifiers = "control,shift";
      key = "R";
    };

    key_exitFullScreen_compat = {
      modifiers = "alt,control";
      key = "F";
    };

    key_exitFullScreen_old = {
      modifiers = "accel,alt,control,shift";
      key = "F";
    };

    key_enterFullScreen_old = {
      modifiers = "accel,alt,control";
      key = "F";
    };

    key_openAddons = {
      modifiers = "accel,shift";
      key = "A";
    };

    key_search2 = {
      modifiers = "control,shift";
      key = "F";
    };

    zen-compact-mode-show-sidebar = {
      modifiers = "control";
      key = "S";
    };

    zen-split-view-grid = {
      modifiers = "control,shift";
      key = "G";
    };

    zen-split-view-vertical = {
      modifiers = "control,shift";
      key = "V";
    };

    zen-split-view-horizontal = {
      modifiers = "control,shift";
      key = "H";
    };

    zen-split-view-unsplit = { };

    zen-new-empty-split-view = {
      modifiers = "control,shift";
      key = "8";
    };

    "cmd_zenCopyCurrentURL" = {
      modifiers = "accel,shift";
      key = "C";
    };
  };

  programs.zen-browser = {
    enable = true;
    package = null;
    darwinDefaultsId = "app.zen-browser.zen";

    policies = {
      DisableAppUpdate = true;
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableFirefoxAccounts = false;
      DontCheckDefaultBrowser = true;
      NoDefaultBookmarks = true;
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

      mods = [
        "642854b5-88b4-4c40-b256-e035532109df" # Transparent Zen
        "ad97bb70-0066-4e42-9b5f-173a5e42c6fc" # SuperPins
        "a6335949-4465-4b71-926c-4a52d34bc9c0" # Better Find Bar
        "f7c71d9a-bce2-420f-ae44-a64bd92975ab" # Better Unloaded Tabs
        "e74cb40a-f3b8-445a-9826-1b1b6e41b846" # Custom uiFont
        "72f8f48d-86b9-4487-acea-eb4977b18f21" # Better CtrlTab Panel
      ];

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
          "google" = {
            metaData.alias = "g";
          };

          "ddg" = {
            metaData.alias = "ddg";
          };

          "bing" = {
            metaData.alias = "b";
          };

          "wikipedia" = {
            metaData.alias = "wiki";
          };

          "perplexity" = {
            metaData.alias = "p";
          };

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
        # Privacy & Fingerprinting 
        "privacy.trackingprotection.enabled" = true;
        "privacy.donottrackheader.enabled" = true;
        "dom.security.https_only_mode" = true;
        "privacy.globalprivacycontrol.enabled" = true;
        "privacy.globalprivacycontrol.functionality.enabled" = true;
        "privacy.globalprivacycontrol.pbmode.enabled" = true;
        "privacy.clearOnShutdown_v2.formdata" = true;
        "privacy.clearHistory.formdata" = true;
        "privacy.clearSiteData.browsingHistoryAndDownloads" = true;
        "privacy.clearSiteData.cache" = false;
        "privacy.clearSiteData.cookiesAndStorage" = false;
        "privacy.history.custom" = true;
        "network.dns.disablePrefetch" = true;
        "network.http.speculative-parallel-limit" = 0;
        "network.prefetch-next" = false;
        "nimbus.rollouts.enabled" = false;

        # DNS over HTTPS 
        "network.trr.mode" = 2;
        "network.trr.uri" = "https://mozilla.cloudflare-dns.com/dns-query";
        "network.trr.default_provider_uri" = "https://mozilla.cloudflare-dns.com/dns-query";
        "network.trr.custom_uri" = "";
        "network.proxy.no_proxies_on" = "1.1.1.1\n";
        "doh-rollout.disable-heuristics" = true;

        # Disable telemetry & studies
        "toolkit.telemetry.enabled" = false;
        "datareporting.healthreport.uploadEnabled" = false;
        "app.normandy.first_run" = false;
        "browser.search.serpEventTelemetryCategorization.regionEnabled" = false;

        # Enable macOS Touch ID for security keys
        "security.webauthn.enable_macos_passkeys" = true;

        # Fonts 
        "font.default.x-western" = "sans-serif";
        "font.name.sans-serif.x-western" = "Maple Mono NF";
        "font.name.serif.x-western" = "Maple Mono NF";
        "font.name.monospace.x-western" = "Maple Mono NF";
        "font.name.sans-serif.x-unicode" = "Maple Mono NF";
        "font.name.serif.x-unicode" = "Maple Mono NF";
        "font.name.monospace.x-unicode" = "Maple Mono NF";
        "font.size.monospace.x-western" = 16;
        "font.size.variable.x-western" = 16;
        "font.size.variable.x-unicode" = 16;
        "font.size.monospace.x-unicode" = 16;

        # Dark theme & Transparency
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "browser.theme.toolbar-theme" = 0;
        "layout.css.prefers-color-scheme.content-override" = 0;
        "widget.macos.titlebar-blend-mode" = "behind-window";
        "browser.tabs.allow_transparent_browser" = true;
        "zen.view.grey-out-inactive-windows" = false;
        "zen.view.window.scheme" = 0;

        # Zen-specific UI & behavior
        "zen.view.compact" = true;
        "zen.view.compact.enable-at-startup" = true;
        "zen.urlbar.behavior" = "float";
        "zen.glance.activation-method" = "shift";
        "zen.swipe.is-fast-swipe" = false;
        "zen.theme.gradient.show-custom-colors" = true;
        "zen.themes.disable-all" = false;
        "zen.workspaces.indicator-name-center" = false;
        "zen.workspaces.show-workspace-indicator" = true;
        "zen.library.hidden-tabs" = "media";
        "zen.library.media.enabled" = true;
        "zen.site-data-panel.show-callout" = false;
        "nova.color.picker-gradient-new" = true;
        "nova.color.picker-grid" = true;
        
        # Transparent Zen (642854b5-88b4-4c40-b256-e035532109df)
        "mod.sameerasw.zen_bg_blur" = "50px";
        "mod.sameerasw.zen_bg_color_enabled" = false;
        "mod.sameerasw.zen_bg_img_enabled" = false;
        "mod.sameerasw.zen_bg_img_not_fullscreen" = true;
        "mod.sameerasw.zen_bg_opacity" = "0.8";
        "mod.sameerasw.zen_compact_sidebar_width" = "165px";
        "mod.sameerasw.zen_no_shadow" = true;
        "mod.sameerasw.zen_tab_switch_anim" = true;
        "mod.sameerasw.zen_trackpad_anim" = true;
        "mod.sameerasw.zen_transparency_color" = "#00000000";
        "mod.sameerasw.zen_transparent_glance_enabled" = true;
        "mod.sameerasw.zen_transparent_sidebar_enabled" = true;
        "mod.sameerasw.zen_urlbar_zoom_anim" = true;
        "mod.sameerasw_zen_animations" = "0";
        "mod.sameerasw_zen_compact_sidebar_type" = "";
        "mod.sameerasw_zen_empty_tab_logo" = "0";
        "mod.sameerasw_zen_light_tint" = "2";

        # SuperPins (ad97bb70-0066-4e42-9b5f-173a5e42c6fc)
        "mod.superpins.essentials.grid-count" = "1";
        "mod.superpins.pins.grid-count" = "1";
        "uc.essentials.auto-grow" = false;
        "uc.essentials.box-like-corners" = false;
        "uc.essentials.color-scheme" = "";
        "uc.essentials.gap" = "";
        "uc.essentials.same-height" = false;
        "uc.essentials.transition-bg" = false;
        "uc.essentials.transition-speed" = "100ms";
        "uc.essentials.width" = "";
        "uc.pins.transition-speed" = "100ms";
        "uc.remove-sidebar-scrollbar" = false;
        "uc.superpins.border" = "";

        # Better Find Bar (a6335949-4465-4b71-926c-4a52d34bc9c0)
        "theme-better_find_bar-enable_custom_background" = false;
        "theme.better_find_bar.custom_background" = "#112233";
        "theme.better_find_bar.hide_find_status" = false;
        "theme.better_find_bar.hide_found_matches" = false;
        "theme.better_find_bar.hide_highlight" = "not_hide";
        "theme.better_find_bar.hide_match_case" = "not_hide";
        "theme.better_find_bar.hide_match_diacritics" = "not_hide";
        "theme.better_find_bar.hide_whole_words" = "not_hide";
        "theme.better_find_bar.horizontal_position" = "default";
        "theme.better_find_bar.instant_animations" = false;
        "theme.better_find_bar.textbox_width" = "800";
        "theme.better_find_bar.transparent_background" = true;
        "theme.better_find_bar.vertical_position" = "default";

        # Custom uiFont (e74cb40a-f3b8-445a-9826-1b1b6e41b846)
        "theme.custom_uifont.custom" = "Maple Mono NF";
        "theme.custom_uifont.default" = "Custom";
        "theme.custom_uifont.shadow" = "";

        # Better CtrlTab Panel (72f8f48d-86b9-4487-acea-eb4977b18f21)
        "psu.better_ctrltab.background" = "light-dark(rgba(144, 144, 144, 0.94), rgba(22, 22, 22, 0.92))";
        "psu.better_ctrltab.padding" = "16px";
        "psu.better_ctrltab.preview_border_color" = "light-dark(rgba(255, 255, 255, 0.1), rgba(1, 1, 1, 0.1))";
        "psu.better_ctrltab.preview_border_width" = "1px";
        "psu.better_ctrltab.preview_favicon_outdent" = "12px";
        "psu.better_ctrltab.preview_favicon_size" = "36px";
        "psu.better_ctrltab.preview_focus_background" = "light-dark(rgba(77, 77, 77, 0.8), rgba(204, 204, 204, 0.33))";
        "psu.better_ctrltab.preview_font_size" = "13px";
        "psu.better_ctrltab.preview_letter_spacing" = "0px";
        "psu.better_ctrltab.roundness" = "28px";
        "psu.better_ctrltab.shadow_size" = "18px";
        "psu.better_ctrltab.zoom" = "0.8";

        # Disable built-in AI features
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

        # New Tab & Startup behavior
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
        "browser.sessionstore.restore_windows_to_virtual_desktop" = false;
        "general.smoothScroll" = true;
        "general.autoScroll" = false;
        "layout.spellcheckDefault" = 0;
        "accessibility.typeaheadfind.flashBar" = 0;
        "extensions.pictureinpicture.enable_picture_in_picture_overrides" = true;

        # Disable built-in password manager & autofill
        "browser.urlbar.suggest.searches" = false;
        "browser.urlbar.suggest.recentsearches" = false;
        "signon.rememberSignons" = false;
        "signon.autofillForms" = false;
        "signon.generation.enabled" = false;
        "signon.management.page.breach-alerts.enabled" = false;
        "signon.firefoxRelay.feature" = "disabled";
        "extensions.formautofill.creditCards.enabled" = false;
        "extensions.formautofill.addresses.enabled" = false;
        "dom.forms.autocomplete.formautofill" = true;
      };

      presets.catppuccin = {
        enable = true;
        flavor = "Mocha";
        accent = "Mauve";
      };

      userChrome = ''
        @import "zen-themes.css";
        @import "catppuccin/userChrome.css";

        :root {
          --zen-main-browser-background: transparent !important;
          --zen-themed-toolbar-bg: transparent !important;
          --toolbox-bgcolor-inactive: transparent !important;
        }

        hbox#titlebar,
        #TabsToolbar,
        #zen-appcontent-navbar-container,
        .browserStack {
          background-color: transparent !important;
        }

        #zen-workspaces-button,
        #zen-current-workspace-indicator {
          background-color: transparent !important;
          background: transparent !important;
          border: none !important;
          box-shadow: none !important;
        }
      '';
    };
  };
}
