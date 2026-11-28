# Based on https://github.com/RKNF404/chromium-hardening-guide with some
# additional wayland compat flags/features

{
  lib,
  pkgs,
  ...
}:
let
  enableFeatures = [
    "ClearCrossSiteCrossBrowsingContextGroupWindowName"
    "StrictOriginIsolation"
    "OriginKeyedProcessesByDefault"
    "IsolateSandboxedIframes:grouping/per-document"
    "PartitionAllocWithAdvancedChecks:enabled-processes/all-processes"
    "LocalNetworkAccessChecksWebRTC"
    "ReduceAcceptLanguage"
    "HstsTopLevelNavigationsOnly"
    "PartitionConnectionsByNetworkIsolationKey"
    "ScopeMemoryCachePerContext"
    "SplitCacheByIncludeCredentials"
    "SplitCacheByNetworkIsolationKey"
    "SplitCodeCacheByNetworkIsolationKey"
    "ExtensionInstallSiteAccessOptions"
    "DebuggerAPIRestrictedToDevMode"
    "SearchEngineExplicitChoiceDialog"
    "SearchEngineUnconditionalDialog"
    "CertificateTransparencyAskBeforeEnabling"

    "WaylandWindowDecorations"
  ];

  disableFeatures = [
    "AimEnabled"
    "LensStandalone"
    "SkillsEnabled"
    "StarterPackExpansion"
    "AutofillServerCommunication"
    "InterestFeedV2"
    "NTPPopularSitesBakedInContent"
    "Journeys"
    "MediaDrmPreprovisioning"
    "OptimizationHints"
    "OptimizationHintsFetchingSRP"
    "BrowsingTopics"
    "BrowsingTopicsDocumentAPI"
    "BrowsingTopicsParameters"
    "PrivacySandboxSettings4"
    "Reporting"
    "CrashReporting"
    "DocumentReporting"
    "TabHoverCardImages"
    "AllowSwiftShaderFallback"
    "AllowSoftwareGLFallbackDueToCrash"
    "WebGPUBlobCache"
    "WebGPUService"
  ];

  commandLineArgs = lib.concatStringsSep " " (
    [
      "--ozone-platform-hint=auto"
      "--enable-wayland-ime=true"

      "--component-updater=disable-pings"
      "--disable-breakpad"
      "--disable-crash-reporter"
      "--no-default-browser-check"
      "--no-pings"
      "--propagate-iph-for-testing"
      "--extension-content-verification=enforce_strict"
      "--extensions-install-verification=enforce_strict"
    ]
    ++ [
      "--enable-features=${lib.concatStringsSep "," enableFeatures}"
      "--disable-features=${lib.concatStringsSep "," disableFeatures}"
    ]
  );

  chromium-wrapped = pkgs.chromium.override { inherit commandLineArgs; };
in
{
  programs.chromium = {
    enable = true;

    extensions = [
      "ddkjiahejlhfcafbddmgiahcphecmpfh;https://clients2.google.com/service/update2/crx" # uBlock Origin Lite
      "nngceckbapebfimnlniiiahkandclblb;https://clients2.google.com/service/update2/crx" # Bitwarden
    ];

    extraOpts = {
      "MetricsReportingEnabled" = false;
      "UrlKeyedAnonymizedDataCollectionEnabled" = false;
      "TranslateEnabled" = false;
      "LiveTranslateEnabled" = false;
      "UserFeedbackAllowed" = false;

      "SafeBrowsingDeepScanningEnabled" = false;
      "SafeBrowsingSurveysEnabled" = false;
      "SafeBrowsingProtectionLevel" = 0;

      "SyncDisabled" = true;
      "BrowserSignin" = 0;

      "ChromeVariations" = 2;

      "AIModeSettings" = 1;
      "AutofillGenAiSettings" = 2;
      "AutomatedPasswordChangeSettings" = 2;
      "BuiltInAIAPIsEnabled" = false;
      "ChromeSuggestionsSettings" = 1;
      "CreateThemesSettings" = 2;
      "DevToolsGenAiSettings" = 2;
      "GeminiActOnWebSettings" = 1;
      "GeminiChromeFileUploadSettings" = 1;
      "GeminiSparkSettings" = 1;
      "GenAILocalFoundationalModelSettings" = 1;
      "GoogleSearchSidePanelEnabled" = false;
      "HelpMeWriteSettings" = 2;
      "HistorySearchSettings" = 2;
      "SearchContentSharingSettings" = 1;
      "TabCompareSettings" = 2;
      "ThirdPartyAiChatSettings" = 1;
      "TranslatorAPIAllowed" = false;
      "TryOnYouSettings" = 2;
      "VoiceTypingSettings" = 2;

      "AutofillSettings" = [
        {
          url_pattern = "*";
          blocked_types = [ "all" ];
        }
      ];
      "PasswordLeakDetectionEnabled" = false;
      "PasswordManagerEnabled" = false;
      "PaymentMethodQueryEnabled" = false;

      "PrivacySandboxAdMeasurementEnabled" = false;
      "PrivacySandboxAdTopicsEnabled" = false;
      "PrivacySandboxPromptEnabled" = false;
      "PrivacySandboxSiteEnabledAdsEnabled" = false;

      "WebRtcIPHandling" = "disable_non_proxied_udp";
      "WebRtcTextLogCollectionAllowed" = false;

      "DnsOverHttpsMode" = "automatic";

      "NetworkPredictionOptions" = 2;
      "SearchSuggestEnabled" = false;
      "AlternateErrorPagesEnabled" = false;

      "BlockThirdPartyCookies" = true;
      "ClearBrowsingDataOnExitList" = [
        "download_history"
        "cached_images_and_files"
        "autofill"
      ];

      "ExtensionInstallBlocklist" = [ "*" ];
      "ExtensionInstallAllowlist" = [
        "ddkjiahejlhfcafbddmgiahcphecmpfh" # uBlock Origin Lite
        "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
      ];

      "ExtensionAllowedTypes" = [
        "extension"
        # "theme"
      ];
      "ExtensionDeveloperModeSettings" = 1;
      "BlockExternalExtensions" = true;

      "NativeMessagingBlocklist" = [ "*" ];

      "BackgroundModeEnabled" = false;
      "EnableMediaRouter" = false;
      "MediaRecommendationsEnabled" = false;

      "RemoteAccessHostAllowRemoteAccessConnections" = false;
      "RemoteAccessHostFirewallTraversal" = false;
      "RemoteDebuggingAllowed" = false;

      "DefaultSensorsSetting" = 2;

      "NetworkServiceSandboxEnabled" = true;
      "AudioSandboxEnabled" = true;

      "SitePerProcess" = true;

      "PromptForDownloadLocation" = true;
      "DefaultBrowserSettingEnabled" = false;
      "ShowFullUrlsInAddressBar" = true;

      "HttpsOnlyMode" = "force_enabled";
      "NewTabPageLocation" = "chrome://new-tab-page-third-party";

      "HistoryClustersVisible" = false;
      "NTPCardsVisible" = false;

      "BrowserLabsEnabled" = false;
      "DesktopSharingHubEnabled" = false;
      "PromotionsEnabled" = false;
      "ShoppingListEnabled" = false;
    };
  };

  environment.systemPackages = [ chromium-wrapped ];
}
