{ inputs, pkgs, ... }:
{
  imports = [ inputs.zen-browser.homeModules.beta ];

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

      keyboardShortcuts = [
        {
          id = "key_undoCloseWindow";
          key = "A";
          modifiers.control = true;
        }
        {
          id = "key_restoreLastClosedTabOrWindowOrSession";
          key = "S";
          modifiers = {
            accel = true;
            shift = true;
          };
        }
        {
          id = "key_screenshot";
          key = "E";
          modifiers = {
            accel = true;
            shift = true;
          };
        }
        {
          id = "key_privatebrowsing";
          key = "N";
          modifiers = {
            accel = true;
            shift = true;
          };
        }
        {
          id = "key_gotoHistory";
          key = "Y";
          modifiers = {
            accel = true;
            shift = true;
          };
        }
        {
          id = "key_toggleReaderMode";
          key = "R";
          modifiers = {
            control = true;
            shift = true;
          };
        }
        {
          id = "key_exitFullScreen_compat";
          key = "F";
          modifiers = {
            alt = true;
            control = true;
          };
        }
        {
          id = "key_exitFullScreen_old";
          key = "F";
          modifiers = {
            accel = true;
            alt = true;
            control = true;
            shift = true;
          };
        }
        {
          id = "key_enterFullScreen_old";
          key = "F";
          modifiers = {
            accel = true;
            alt = true;
            control = true;
          };
        }
        {
          id = "key_openAddons";
          key = "A";
          modifiers = {
            accel = true;
            shift = true;
          };
        }
        {
          id = "key_search2";
          key = "F";
          modifiers = {
            control = true;
            shift = true;
          };
        }
        {
          id = "zen-compact-mode-show-sidebar";
          key = "S";
          modifiers.control = true;
        }
        {
          id = "zen-split-view-grid";
          key = "G";
          modifiers = {
            control = true;
            shift = true;
          };
        }
        {
          id = "zen-split-view-vertical";
          key = "V";
          modifiers = {
            control = true;
            shift = true;
          };
        }
        {
          id = "zen-split-view-horizontal";
          key = "H";
          modifiers = {
            control = true;
            shift = true;
          };
        }
        {
          id = "zen-split-view-unsplit";
          key = "U";
          modifiers = {
            control = true;
            shift = true;
          };
        }
        {
          id = "zen-new-empty-split-view";
          key = "8";
          modifiers = {
            control = true;
            shift = true;
          };
        }
        {
          id = "cmd_zenCopyCurrentURL";
          key = "C";
          modifiers = {
            accel = true;
            shift = true;
          };
        }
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
          google.metaData.alias = "g";
          ddg.metaData.alias = "ddg";
          bing.metaData.alias = "b";
          wikipedia.metaData.alias = "wiki";
          perplexity.metaData.alias = "p";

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
        # Privacy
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
        "app.normandy.first_run" = false;
        "browser.search.serpEventTelemetryCategorization.regionEnabled" = false;

        # DNS over HTTPS
        "network.trr.mode" = 2;
        "network.trr.uri" = "https://mozilla.cloudflare-dns.com/dns-query";
        "network.trr.default_provider_uri" = "https://mozilla.cloudflare-dns.com/dns-query";
        "network.trr.custom_uri" = "";
        "network.proxy.no_proxies_on" = "1.1.1.1\n";
        "doh-rollout.disable-heuristics" = true;

        # Security Keys / Passkeys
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

        # Dark Theme & Transparency
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "browser.theme.toolbar-theme" = 0;
        "layout.css.prefers-color-scheme.content-override" = 0;
        "widget.macos.titlebar-blend-mode" = "behind-window";
        "browser.tabs.allow_transparent_browser" = true;
        "zen.theme.acrylic-transparency" = true;
        "zen.view.grey-out-inactive-windows" = false;
        "zen.view.window.scheme" = 0;

        # Zen UI & Behavior
        "zen.view.compact" = true;
        "zen.view.compact.enable-at-startup" = true;
        "zen.urlbar.behavior" = "float";
        "zen.glance.activation-method" = "shift";
        "zen.swipe.is-fast-swipe" = false;
        "zen.themes.disable-all" = false;
        "zen.workspaces.indicator-name-center" = false;
        "zen.workspaces.show-workspace-indicator" = true;
        "zen.library.hidden-tabs" = "media";
        "zen.library.media.enabled" = true;
        "zen.site-data-panel.show-callout" = false;
        "nova.color.picker-gradient-new" = true;
        "nova.color.picker-grid" = true;
        "browser.urlbar.resultMenu.keyboardAccessible" = false;

        # Transparent Zen (642854b5-88b4-4c40-b256-e035532109df)
        "mod.sameerasw.zen_bg_color_enabled" = false;
        "mod.sameerasw.zen_bg_img_enabled" = false;
        "mod.sameerasw.zen_compact_sidebar_width" = "215px";
        "mod.sameerasw.zen_no_shadow" = true;
        "mod.sameerasw.zen_tab_switch_anim" = true;
        "mod.sameerasw.zen_trackpad_anim" = true;
        "mod.sameerasw.zen_transparency_color" = "#00000000";
        "mod.sameerasw.zen_transparent_glance_enabled" = true;
        "mod.sameerasw.zen_transparent_sidebar_enabled" = true;
        "mod.sameerasw.zen_urlbar_zoom_anim" = true;
        "mod.sameerasw_zen_animations" = "0";
        "mod.sameerasw_zen_compact_sidebar_type" = "0";
        "mod.sameerasw_zen_empty_tab_logo" = "0";
        "mod.sameerasw_zen_light_tint" = "2";

        # SuperPins (ad97bb70-0066-4e42-9b5f-173a5e42c6fc)
        "mod.superpins.essentials.grid-count" = "1";
        "mod.superpins.pins.grid-count" = "1";
        "uc.essentials.auto-grow" = false;
        "uc.essentials.box-like-corners" = false;
        "uc.essentials.same-height" = false;
        "uc.essentials.transition-bg" = false;
        "uc.essentials.transition-speed" = "100ms";
        "uc.pins.transition-speed" = "100ms";
        "uc.remove-sidebar-scrollbar" = true;

        # Better Find Bar (a6335949-4465-4b71-926c-4a52d34bc9c0)
        "theme-better_find_bar-enable_custom_background" = true;
        "theme.better_find_bar.custom_background" = "#11111b";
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

        # Better CtrlTab Panel (72f8f48d-86b9-4487-acea-eb4977b18f21)
        "psu.better_ctrltab.background" = "rgba(17, 17, 27, 1)";
        "psu.better_ctrltab.padding" = "18px";
        "psu.better_ctrltab.preview_border_color" = "rgba(0, 0, 0, 0)";
        "psu.better_ctrltab.preview_border_width" = "0px";
        "psu.better_ctrltab.preview_favicon_outdent" = "10px";
        "psu.better_ctrltab.preview_favicon_size" = "32px";
        "psu.better_ctrltab.preview_focus_background" = "rgba(203, 166, 247, 0.5)";
        "psu.better_ctrltab.preview_font_size" = "15px";
        "psu.better_ctrltab.preview_letter_spacing" = "0.2px";
        "psu.better_ctrltab.roundness" = "22px";
        "psu.better_ctrltab.shadow_size" = "24px";
        "psu.better_ctrltab.zoom" = "0.9";
        
        # Disable Built-In AI Features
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

        # New Tab, Startup & Input Behavior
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
        "browser.sessionstore.restore_windows_to_virtual_desktop" = false;
        "general.smoothScroll" = true;
        "general.autoScroll" = false;
        "layout.spellcheckDefault" = 0;
        "accessibility.typeaheadfind.flashBar" = 0;
        "extensions.pictureinpicture.enable_picture_in_picture_overrides" = true;

        # Disable Built-In Autofill & Search Suggestions
        "browser.urlbar.suggest.searches" = false;
        "browser.urlbar.suggest.recentsearches" = false;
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

        :root:root,
        #main-window {
          --zen-main-browser-background: transparent !important;
          --zen-themed-toolbar-bg: transparent !important;
          --lwt-sidebar-background-color: transparent !important;
          --toolbox-bgcolor: transparent !important;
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
          background: transparent !important;
          border: none !important;
          box-shadow: none !important;
        }
      '';
    };
  };
}
