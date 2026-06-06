{ lib, ... }:
{
  programs.firefox = {
    enable = true;
    languagePacks = [
      "en-US"
      "zh-CN"
    ];
    policies = {
      AIControls = lib.genAttrs [
        "Default"
        "Translations"
        "PDFAltText"
        "SmartTabGroups"
        "LinkPreviewKeyPoints"
        "SidebarChatbot"
        "SmartWindow"
      ] (_: {
          Value = "blocked";
          Locked = true;
        });
      AppAutoUpdate = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      BrowserDataBackup = false;
      DisableAppUpdate = true;
      DisableFeedbackCommands = true;
      DisableFirefoxAccounts = true;
      DisableFirefoxStudies = true;
      DisableFormHistory = true;
      DisableMasterPasswordCreation = true;
      DisablePasswordReveal = true;
      DisableProfileImport = true;
      DisableProfileRefresh = true;
      DisableRemoteImprovements = true;
      DisableSetDesktopBackground = true;
      DisableSystemAddonUpdate = true;
      DisableTelemetry = true;
      DisplayBookmarksToolbar = "never";
      DisplayMenuBar = "never";
      NoDefaultBookmarks = true;
      SearchBar = "unified";
      SkipTermsOfUse = true;
      TranslateEnabled = false;
      OverrideFirstRunPage = "";
      OverridePostUpdatePage = "";
      ExtensionSettings = {
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          installation_mode = "force_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
        };
      };
      UserMessaging = {
        WhatsNew = false;
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        UrlbarInterventions = false;
        SkipOnboarding = false;
        MoreFromMozilla = false;
        FirefoxLabs = false;
        Locked = true;
      };
      DNSOverHTTPS = {
        Enabled = false;
        Locked = true;
      };
      DontCheckDefaultBrowser = true;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
        EmailTracking = true;
        SuspectedFingerprinting = true;
        Category = "strict";
      };
      EncryptedMediaExtensions = {
        Enabled = true;
        Locked = true;
      };
      FirefoxSuggest = {
        WebSuggestions = false;
        SponsoredSuggestions = false;
        ImproveSuggest = false;
        Locked = true;
      };
      FirefoxHome = lib.genAttrs [
        "Search"
        "TopSites"
        "SponsoredTopSites"
        "Highlights"
        "Pocket"
        "Stories"
        "SponsoredPocket"
        "Snippets"
      ] (_: false) // {
        Locked = true;
      };
      Permissions = lib.genAttrs [
        "Camera"
        "Microphone"
        "Autoplay"
        "Location"
        "Notifications"
        "VirtualReality"
        "ScreenShare"
      ] (_: {
          BlockNewRequests = true;
          Locked = true;
        });
      SearchEngines = {
        Default = "Google";
        
        Remove = [
          "Bing"
          "DuckDuckGo"
          "Perplexity"
          "Wikipedia (en)"
          "维基百科"
          "百度"
        ];
        PreventInstalls = true;
      };
    };
    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;
      settings = {
        "app.normandy.first_run" = false;
        "browser.aboutwelcome.enabled" = false;
        "browser.bookmarks.restore_default_bookmarks" = false;
        "browser.ctrlTab.sortByRecentlyUsed" = true;
        "browser.download.always_ask_before_handling_new_types" = true;
        "browser.download.autohideButton" = false;
        "browser.download.deletePrivate" = true;
        "browser.download.deletePrivate.chosen" = true;
        "browser.download.viewableInternally.typeWasRegistered.avif" = true;
        "browser.download.viewableInternally.typeWasRegistered.webp" = true;
        "browser.laterrun.bookkeeping.sessionCount" = 1;
        "browser.laterrun.enabled" = true;
        "browser.newtabpage.activity-stream.newtabWallpapers.user.enabled.migrated" = false;
        "browser.newtabpage.activity-stream.showSponsoredCheckboxes" = false;
        "browser.newtabpage.enabled" = false;
        "browser.pageActions.persistedActions" = "{\"ids\":[\"bookmark\"],\"idsInUrlbar\":[\"bookmark\"],\"idsInUrlbarPreProton\":[],\"version\":1}";
        "browser.policies.applied" = true;
        "browser.policies.runOncePerModification.displayBookmarksToolbar" = "never";
        "browser.policies.runOncePerModification.searchInNavBar" = "unified";
        "browser.safebrowsing.malware.enabled" = false;
        "browser.safebrowsing.phishing.enabled" = false;
        "browser.search.serpEventTelemetryCategorization.regionEnabled" = false;
        "browser.search.suggest.enabled" = false;
        "browser.startup.couldRestoreSession.count" = "-1";
        "browser.startup.homepage" = "chrome://browser/content/blanktab.html";
        "browser.tabs.warnOnClose" = true;
        "browser.toolbarbuttons.introduced.sidebar-button" = true;
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.uiCustomization.horizontalTabsBackup" = "{\"placements\":{\"widget-overflow-fixed-list\":[],\"unified-extensions-area\":[],\"nav-bar\":[\"sidebar-button\",\"back-button\",\"forward-button\",\"stop-reload-button\",\"vertical-spacer\",\"urlbar-container\",\"downloads-button\",\"fxa-toolbar-menu-button\",\"reset-pbm-toolbar-button\",\"unified-extensions-button\"],\"toolbar-menubar\":[\"menubar-items\"],\"TabsToolbar\":[\"tabbrowser-tabs\",\"new-tab-button\",\"alltabs-button\"],\"vertical-tabs\":[],\"PersonalToolbar\":[\"personal-bookmarks\"]},\"seen\":[\"reset-pbm-toolbar-button\",\"developer-button\",\"screenshot-button\"],\"dirtyAreaCache\":[\"nav-bar\",\"vertical-tabs\",\"TabsToolbar\"],\"currentVersion\":24,\"newElementCount\":4}";
        "browser.uiCustomization.horizontalTabstrip" = "[\"tabbrowser-tabs\",\"new-tab-button\",\"alltabs-button\"]";
        "browser.uiCustomization.state" = "{\"placements\":{\"widget-overflow-fixed-list\":[],\"unified-extensions-area\":[],\"nav-bar\":[\"sidebar-button\",\"back-button\",\"forward-button\",\"stop-reload-button\",\"vertical-spacer\",\"urlbar-container\",\"downloads-button\",\"fxa-toolbar-menu-button\",\"reset-pbm-toolbar-button\",\"unified-extensions-button\",\"alltabs-button\"],\"toolbar-menubar\":[\"menubar-items\"],\"TabsToolbar\":[],\"vertical-tabs\":[\"tabbrowser-tabs\"],\"PersonalToolbar\":[\"personal-bookmarks\"]},\"seen\":[\"reset-pbm-toolbar-button\",\"developer-button\",\"screenshot-button\"],\"dirtyAreaCache\":[\"nav-bar\",\"vertical-tabs\",\"TabsToolbar\"],\"currentVersion\":24,\"newElementCount\":4}";
        "browser.urlbar.placeholderName" = "Google";
        "browser.urlbar.showSearchTerms.enabled" = false;
        "browser.urlbar.suggest.engines" = false;
        "browser.urlbar.suggest.quickactions" = false;
        "browser.urlbar.suggest.recentsearches" = false;
        "browser.urlbar.suggest.searches" = false;
        "browser.urlbar.suggest.topsites" = false;
        "distribution.iniFile.exists.value" = true;
        "distribution.nixos.bookmarksProcessed" = true;
        "dom.forms.autocomplete.formautofill" = true;
        "dom.security.https_only_mode" = true;
        "dom.security.https_only_mode_ever_enabled" = true;
        "extensions.activeThemeID" = "default-theme@mozilla.org";
        "extensions.pendingOperations" = false;
        "extensions.pictureinpicture.enable_picture_in_picture_overrides" = true;
        "intl.locale.requested" = "zh-CN";
        "layout.css.prefers-color-scheme.content-override" = 1;
        "layout.spellcheckDefault" = 0;
        "media.hardwaremediakeys.enabled" = false;
        "media.videocontrols.picture-in-picture.video-toggle.enabled" = false;
        "network.proxy.type" = 0;
        "nimbus.migrations.after-remote-settings-update" = 0;
        "nimbus.migrations.after-store-initialized" = 3;
        "nimbus.migrations.init-started" = 1;
        "pdfjs.enabledCache.state" = true;
        "privacy.bounceTrackingProtection.hasMigratedUserActivationData" = true;
        "privacy.clearHistory.cookiesAndStorage" = false;
        "privacy.clearHistory.formdata" = true;
        "privacy.clearOnShutdown_v2.formdata" = true;
        "privacy.sanitize.clearOnShutdown.hasMigratedToNewPrefs3" = true;
        "privacy.sanitize.cpd.hasMigratedToNewPrefs3" = true;
        "privacy.sanitize.pending" = "[]";
        "privacy.sanitize.timeSpan" = 0;
        "privacy.trackingprotection.allow_list.baseline.enabled" = false;
        "privacy.trackingprotection.allow_list.hasMigratedCategoryPrefs" = true;
        "services.sync.engine.addresses.available" = true;
        "sidebar.main.tools" = "";
        "sidebar.new-sidebar.has-used" = true;
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
        "sidebar.visibility" = "hide-sidebar";
        "sidebar.verticalTabs.dragToPinPromo.dismissed" = true;
        "signon.management.page.breach-alerts.enabled" = false;
        "signon.rememberSignons" = false;
        "toolkit.telemetry.reportingpolicy.firstRun" = false;
        "trailhead.firstrun.branches" = "nofirstrun-empty";
      };
    };
  };
}
