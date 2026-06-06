{
  i18n.inputMethod.fcitx5.settings = {
    inputMethod = {
      GroupOrder = {
        "0" = "Default";
      };
      "Groups/0" = {
        Name = "Default";
        "Default Layout" = "cn";
        DefaultIM = "shuangpin";
      };
      "Groups/0/Items/0" = {
        Name = "keyboard-cn";
      };
      "Groups/0/Items/1" = {
        Name = "shuangpin";
      };
      "Groups/0/Items/2" = {
        Name = "mozc";
      };
    };

    globalOptions = {
      Behavior = {
        ActiveByDefault = "False";
        resetStateWhenFocusIn= "No";
        ShareInputState = "No";
        PreeditEnabledByDefault = "True";
        ShowInputMethodInformation = "True";
        showInputMethodInformationWhenFocusIn = "False";
        CompactInputMethodInformation = "True";
        ShowFirstInputMethodInformation = "True";
        DefaultPageSize = "5";
        OverrideXkbOption = "False";
        PreloadInputMethod = "True";
        AllowInputMethodForPassword = "False";
        ShowPreeditForPassword = "False";
        AutoSavePeriod = "30";
      };

      Hotkey = {
        EnumerateWithTriggerKeys = "True";
        EnumerateSkipFirst = "False";
        ModifierOnlyKeyTimeout = "250";
      };

      "Hotkey/TriggerKeys" = {
        "0" = "Control+space";
        "1" = "Zenkaku_Hankaku";
        "2" = "Hangul";
      };
      
      "Hotkey/ActivateKeys" = {
        "0" = "Hangul_Hanja";
      };

      "Hotkey/DeactivateKeys" = {
        "0" = "Hangul_Romaja";
      };
      
      "Hotkey/AltTriggerKeys" = {
        "0" = "Shift_L";
      };
      
      "Hotkey/EnumerateGroupForwardKeys" = {
        "0" = "Super+space";
      };
      
      "Hotkey/EnumerateGroupBackwardKeys" = {
        "0" = "Shift+Super+space";
      };
      
      "Hotkey/PrevPage" = {
        "0" = "Up";
      };

      "Hotkey/NextPage" = {
        "0" = "Down";
      };
      
      "Hotkey/PrevCandidate" = {
        "0" = "Shift+Tab";
      };
      
      "Hotkey/NextCandidate" = {
        "0" = "Tab";
      };
      
      "Hotkey/TogglePreedit" = {
        "0" = "Control+Alt+P";
      };
    };

    addons = {
      pinyin = {
        globalSection = {
          ShuangpinProfile = "Xiaohe";
          ShowShuangpinMode = "True";
          PageSize = "7";
          SpellEnabled = "True";
          SymbolsEnabled = "True";
          ChaiziEnabled = "True";
          ExtBEnabled = "True";
          StrokeCandidateEnabled = "True";
          CloudPinyinEnabled = "True";
          CloudPinyinIndex = "2";
          CloudPinyinAnimation = "True";
          KeepCloudPinyinPlaceHolder = "True";
          PreeditMode = "Composing pinyin";
          PreeditCursorPositionAtBeginning = "True";
          PinyinInPreedit = "True";
          Prediction = "False";
          KeepCurrentContext = "True";
          PredictionSize = "49";
          BackspaceBehaviorOnPrediction = "Backspace when not using on-screen keyboard";
          SwitchInputMethodBehavior = "Clear";
          UseKeypadAsSelection = "False";
          BackSpaceToUnselect = "True";
          "Number of sentence" = "2";
          WordCandidateLimit = "15";
          LongWordLengthLimit = "4";
          QuickPhraseKey = "semicolon";
          VAsQuickphrase = "True";
          FirstRun = "False";
        };
        sections = {
          ForgetWord = {
           "0" = "Control+7";
          };

          PrevPage = {
            "0" = "minus";
            "1" = "Up";
            "2" = "KP_Up";
            "3" = "Page_Up";
          };

          NextPage = {
            "0" = "equal";
            "1" = "Down";
            "2" = "KP_Down";
            "3" = "Next";
          };

          PrevCandidate = {
            "0" = "Shift+Tab";
          };
          
          NextCandidate = {
            "0" = "Tab";
          };
          
          CurrentCandidate = {
            "0" = "space";
            "1" = "KP_Space";
          };
          
          CommitRawInput = {
            "0" = "Return";
            "1" = "KP_Enter";
            "2" = "Control+Return";
            "3" = "Control+KP_Enter";
            "4" = "Shift+Return";
            "5" = "Shift+KP_Enter";
            "6" = "Control+Shift+Return";
            "7" = "Control+Shift+KP_Enter";
          };

          ChooseCharFromPhrase = {
            "0" = "bracketleft";
            "1" = "bracketright";
          };
          
          FilterByStroke = {
            "0" = "grave";
          };
          
          QuickPhraseTriggerRegex = {
            "0" = ".(/|@)$";
            "1" = "^(www|bbs|forum|mail|bbs)\\.";
            "2" = "^(http|https|ftp|telnet|mailto):";
          };

          Fuzzy = {
            VE_UE = "True";
            NG_GN = "True";
            Inner = "True";
            InnerShort = "True";
            PartialFinal = "True";
            PartialSp = "False";
            V_U = "False";
            AN_ANG = "False";
            EN_ENG = "False";
            IAN_IANG = "False";
            IN_ING = "False";
            U_OU = "False";
            UAN_UANG = "False";
            C_CH = "False";
            F_H = "False";
            L_N = "False";
            L_R = "False";
            S_SH = "False";
            Z_ZH = "False";
            Correction = "None";
          };
        };
      };
      classicui = {
        globalSection = {
          "Vertical Candidate List" = "True";
          WheelForPaging = "True";
          Font = "Sans 10";
          MenuFont = "Sans 10";
          TrayFont = "Sans Bold 10";
          TrayOutlineColor = "#000000";
          TrayTextColor = "#ffffff";
          PreferTextIcon = "True";
          ShowLayoutNameInIcon = "True";
          UseInputMethodLanguageToDisplayText = "True";
          Theme = "default";
          DarkTheme = "default-dark";
          UseDarkTheme = "True";
          UseAccentColor = "True";
          PerScreenDPI = "False";
          ForceWaylandDPI = "0";
          EnableFractionalScale = "True";
        };
      }; 
      cloudpinyin = {
        globalSection = {
          MinimumPinyinLength = "4";
          Backend = "Google";
        };
        
        sections = {
          "Toggle Key" = {
            "0" = "Control+Alt+Shift+C";
          };
        };
      };
    };
  };
}


