object frmAvroXMain: TfrmAvroXMain
  Left = 0
  Top = 0
  Caption = 'Avro X - Bangla Typing, Reimagined.'
  ClientHeight = 520
  ClientWidth = 840
  Color = clWindow
  Constraints.MinHeight = 460
  Constraints.MinWidth = 760
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 17
  object pnlSidebar: TPanel
    Left = 0
    Top = 0
    Width = 180
    Height = 520
    Align = alLeft
    BevelOuter = bvNone
    Padding.Left = 8
    Padding.Top = 8
    Padding.Right = 8
    Padding.Bottom = 8
    TabOrder = 0
    object pnlBrand: TPanel
      Left = 8
      Top = 8
      Width = 164
      Height = 54
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object imgBrandLogo: TImage
        Left = 4
        Top = 10
        Width = 34
        Height = 34
        Center = True
        Proportional = True
        Stretch = True
        Transparent = True
      end
      object lblBrandTitle: TLabel
        Left = 44
        Top = 6
        Width = 78
        Height = 24
        Caption = 'AVRO X'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -18
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblBrandTagline: TLabel
        Left = 44
        Top = 31
        Width = 116
        Height = 15
        Caption = 'Bangla, Reimagined.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGrayText
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
  end
  object pnlMainArea: TPanel
    Left = 180
    Top = 0
    Width = 660
    Height = 520
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object pnlTopBar: TPanel
      Left = 0
      Top = 0
      Width = 660
      Height = 54
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object lblPageTitle: TLabel
        Left = 16
        Top = 5
        Width = 96
        Height = 23
        Caption = 'Dashboard'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblPageDesc: TLabel
        Left = 16
        Top = 29
        Width = 244
        Height = 16
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'Live keyboard status, voice readiness, and quick controls.'
        EllipsisPosition = epEndEllipsis
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGrayText
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object btnTopModeToggle: TButton
        Left = 268
        Top = 12
        Width = 96
        Height = 28
        Anchors = [akTop, akRight]
        Caption = 'Mode: English'
        TabOrder = 0
        OnClick = btnTopModeToggleClick
      end
      object btnTopVoice: TButton
        Left = 368
        Top = 12
        Width = 88
        Height = 28
        Anchors = [akTop, akRight]
        Caption = 'Voice Panel'
        TabOrder = 1
        OnClick = btnTopVoiceClick
      end
      object btnTopTheme: TButton
        Left = 460
        Top = 12
        Width = 90
        Height = 28
        Anchors = [akTop, akRight]
        Caption = 'Next Theme'
        TabOrder = 2
        OnClick = btnTopThemeClick
      end
      object btnTopMinimizeTray: TButton
        Left = 554
        Top = 12
        Width = 76
        Height = 28
        Anchors = [akTop, akRight]
        Caption = 'To Tray'
        TabOrder = 3
        OnClick = btnTopMinimizeTrayClick
      end
    end
    object sbContent: TScrollBox
      Left = 0
      Top = 54
      Width = 660
      Height = 466
      Align = alClient
      BorderStyle = bsNone
      Padding.Left = 14
      Padding.Top = 10
      Padding.Right = 14
      Padding.Bottom = 12
      TabOrder = 1
      object pageDashboard: TPanel
        Left = 20
        Top = 16
        Width = 740
        Height = 520
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object cardDashStatus: TPanel
          Left = 0
          Top = 0
          Width = 740
          Height = 168
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object lblDashStatusTitle: TLabel
            Left = 18
            Top = 14
            Width = 104
            Height = 20
            Caption = 'Live Status'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblDashModeVal: TLabel
            Left = 18
            Top = 44
            Width = 420
            Height = 19
            Caption = 'Input Mode: English'
          end
          object lblDashLayoutVal: TLabel
            Left = 18
            Top = 68
            Width = 420
            Height = 19
            Caption = 'Keyboard Layout: Avro Phonetic'
          end
          object lblDashEncodingVal: TLabel
            Left = 18
            Top = 92
            Width = 420
            Height = 19
            Caption = 'Output Encoding: Unicode (Recommended)'
          end
          object lblDashVoiceVal: TLabel
            Left = 18
            Top = 116
            Width = 560
            Height = 19
            Caption = 'Voice Typing: Ready'
          end
          object lblDashMicVal: TLabel
            Left = 18
            Top = 140
            Width = 560
            Height = 19
            Caption = 'Microphone: Detecting...'
          end
        end
        object cardDashQuick: TPanel
          Left = 0
          Top = 182
          Width = 740
          Height = 108
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object lblDashQuickTitle: TLabel
            Left = 18
            Top = 14
            Width = 112
            Height = 20
            Caption = 'Quick Actions'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnDashToggleMode: TButton
            Left = 18
            Top = 46
            Width = 108
            Height = 32
            Caption = 'Bangla / EN'
            TabOrder = 0
            OnClick = btnTopModeToggleClick
          end
          object btnDashVoicePanel: TButton
            Left = 132
            Top = 46
            Width = 104
            Height = 32
            Caption = 'Voice Panel'
            TabOrder = 1
            OnClick = btnTopVoiceClick
          end
          object btnDashTopBar: TButton
            Left = 242
            Top = 46
            Width = 122
            Height = 32
            Caption = 'Floating TopBar'
            TabOrder = 2
            OnClick = btnDashTopBarClick
          end
          object btnDashAvroMouse: TButton
            Left = 370
            Top = 46
            Width = 96
            Height = 32
            Caption = 'Avro Mouse'
            TabOrder = 3
            OnClick = btnDashAvroMouseClick
          end
          object btnDashSpellChecker: TButton
            Left = 472
            Top = 46
            Width = 104
            Height = 32
            Caption = 'Spell Checker'
            TabOrder = 4
            OnClick = btnDashSpellCheckerClick
          end
        end
        object cardDashShortcuts: TPanel
          Left = 0
          Top = 304
          Width = 740
          Height = 138
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object lblDashShortcutsTitle: TLabel
            Left = 18
            Top = 14
            Width = 126
            Height = 20
            Caption = 'Active Shortcuts'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblDashShortcutsBody: TLabel
            Left = 18
            Top = 44
            Width = 560
            Height = 82
            AutoSize = False
            Caption = 'Shortcuts'
            WordWrap = True
          end
        end
      end
      object pageTyping: TPanel
        Left = 20
        Top = 16
        Width = 740
        Height = 640
        Align = alTop
        BevelOuter = bvNone
        Visible = False
        TabOrder = 1
        object cardTypPhonetic: TPanel
          Left = 0
          Top = 0
          Width = 740
          Height = 236
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object lblTypPhoneticTitle: TLabel
            Left = 18
            Top = 14
            Width = 162
            Height = 20
            Caption = 'Avro Phonetic Engine'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblPhoneticMode: TLabel
            Left = 18
            Top = 152
            Width = 112
            Height = 19
            Caption = 'Suggestion Mode:'
          end
          object chkPhoneticPreview: TCheckBox
            Left = 18
            Top = 46
            Width = 280
            Height = 22
            Caption = 'Show Phonetic Preview Window'
            TabOrder = 0
            OnClick = TypingControlChange
          end
          object chkAutoCorrect: TCheckBox
            Left = 304
            Top = 46
            Width = 274
            Height = 22
            Caption = 'Enable Phonetic AutoCorrect'
            TabOrder = 1
            OnClick = TypingControlChange
          end
          object chkTabBrowsing: TCheckBox
            Left = 18
            Top = 76
            Width = 274
            Height = 22
            Caption = 'Use Tab for browsing suggestions'
            TabOrder = 2
            OnClick = TypingControlChange
          end
          object chkRememberCandidate: TCheckBox
            Left = 304
            Top = 76
            Width = 274
            Height = 22
            Caption = 'Remember choice among suggestions'
            TabOrder = 3
            OnClick = TypingControlChange
          end
          object chkPipeToDot: TCheckBox
            Left = 18
            Top = 106
            Width = 274
            Height = 22
            Caption = 'Use pipe (|) key to type full stop (.)'
            TabOrder = 4
            OnClick = TypingControlChange
          end
          object chkEnableJoNukta: TCheckBox
            Left = 304
            Top = 106
            Width = 274
            Height = 22
            Caption = 'Type Jo-Nukta with Shift+J'
            TabOrder = 5
            OnClick = TypingControlChange
          end
          object cmbPhoneticMode: TComboBox
            Left = 148
            Top = 149
            Width = 290
            Height = 27
            Style = csDropDownList
            TabOrder = 6
            OnChange = TypingControlChange
          end
          object btnManageAutoCorrect: TButton
            Left = 18
            Top = 188
            Width = 196
            Height = 32
            Caption = 'Manage AutoCorrect Entries...'
            TabOrder = 7
            OnClick = btnManageAutoCorrectClick
          end
        end
        object cardTypFixed: TPanel
          Left = 0
          Top = 248
          Width = 740
          Height = 178
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object lblTypFixedTitle: TLabel
            Left = 18
            Top = 14
            Width = 174
            Height = 20
            Caption = 'Fixed Keyboard Layouts'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblFixedStyle: TLabel
            Left = 18
            Top = 48
            Width = 88
            Height = 19
            Caption = 'Typing Style:'
          end
          object cmbFixedStyle: TComboBox
            Left = 118
            Top = 45
            Width = 280
            Height = 27
            Style = csDropDownList
            TabOrder = 0
            OnChange = TypingControlChange
          end
          object chkOldReph: TCheckBox
            Left = 18
            Top = 86
            Width = 280
            Height = 22
            Caption = 'Old-style Reph in modern typing'
            TabOrder = 1
            OnClick = TypingControlChange
          end
          object chkVowelFormat: TCheckBox
            Left = 304
            Top = 86
            Width = 274
            Height = 22
            Caption = 'Automatic vowel formatting'
            TabOrder = 2
            OnClick = TypingControlChange
          end
          object chkFixChandra: TCheckBox
            Left = 18
            Top = 118
            Width = 274
            Height = 22
            Caption = 'Automatically fix Chandra position'
            TabOrder = 3
            OnClick = TypingControlChange
          end
          object chkNumPadBangla: TCheckBox
            Left = 304
            Top = 118
            Width = 274
            Height = 22
            Caption = 'Enable Bangla digits on NumPad'
            TabOrder = 4
            OnClick = TypingControlChange
          end
        end
        object cardTypOutput: TPanel
          Left = 0
          Top = 438
          Width = 740
          Height = 196
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object lblTypOutputTitle: TLabel
            Left = 18
            Top = 14
            Width = 176
            Height = 20
            Caption = 'Output & Global Hotkeys'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblHotkeysTitle: TLabel
            Left = 18
            Top = 82
            Width = 110
            Height = 19
            Caption = 'Global Hotkeys:'
          end
          object lblModeKey: TLabel
            Left = 18
            Top = 112
            Width = 90
            Height = 19
            Caption = 'Mode Switch:'
          end
          object lblOutputKey: TLabel
            Left = 202
            Top = 112
            Width = 112
            Height = 19
            Caption = 'Output (+Shift):'
          end
          object lblSpellerKey: TLabel
            Left = 304
            Top = 112
            Width = 96
            Height = 19
            Caption = 'Speller (+Ctrl):'
          end
          object lblVoiceKey: TLabel
            Left = 446
            Top = 112
            Width = 96
            Height = 19
            Caption = 'Voice Typing:'
          end
          object rbOutputUnicode: TRadioButton
            Left = 18
            Top = 46
            Width = 182
            Height = 22
            Caption = 'Unicode (Recommended)'
            Checked = True
            TabOrder = 0
            TabStop = True
            OnClick = TypingControlChange
          end
          object rbOutputANSI: TRadioButton
            Left = 206
            Top = 46
            Width = 152
            Height = 22
            Caption = 'ANSI (Bijoy Legacy)'
            TabOrder = 1
            OnClick = TypingControlChange
          end
          object chkWarnAnsi: TCheckBox
            Left = 364
            Top = 46
            Width = 222
            Height = 22
            Caption = 'Warn before ANSI mode'
            TabOrder = 2
            OnClick = TypingControlChange
          end
          object cmbModeSwitchKey: TComboBox
            Left = 18
            Top = 136
            Width = 132
            Height = 27
            Style = csDropDownList
            TabOrder = 3
            OnChange = TypingControlChange
          end
          object cmbOutputSwitchKey: TComboBox
            Left = 160
            Top = 136
            Width = 132
            Height = 27
            Style = csDropDownList
            TabOrder = 4
            OnChange = TypingControlChange
          end
          object cmbSpellerKey: TComboBox
            Left = 302
            Top = 136
            Width = 132
            Height = 27
            Style = csDropDownList
            TabOrder = 5
            OnChange = TypingControlChange
          end
          object cmbVoiceKey: TComboBox
            Left = 444
            Top = 136
            Width = 136
            Height = 27
            Style = csDropDownList
            TabOrder = 6
            OnChange = TypingControlChange
          end
        end
      end
      object pageVoice: TPanel
        Left = 20
        Top = 16
        Width = 740
        Height = 620
        Align = alTop
        BevelOuter = bvNone
        Visible = False
        TabOrder = 2
        object cardVoiceCore: TPanel
          Left = 0
          Top = 0
          Width = 740
          Height = 240
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object lblVoiceCoreTitle: TLabel
            Left = 18
            Top = 14
            Width = 210
            Height = 20
            Caption = 'Speech Recognition Engine'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblVoiceLangLbl: TLabel
            Left = 18
            Top = 82
            Width = 128
            Height = 19
            Caption = 'Dictation Language:'
          end
          object lblVoiceProvLbl: TLabel
            Left = 188
            Top = 82
            Width = 122
            Height = 19
            Caption = 'Primary Provider:'
          end
          object lblVoiceBrowserLbl: TLabel
            Left = 412
            Top = 82
            Width = 120
            Height = 19
            Caption = 'Browser Engine:'
          end
          object lblVoiceDiag: TLabel
            Left = 18
            Top = 146
            Width = 560
            Height = 38
            AutoSize = False
            Caption = 'Checking voice provider availability...'
            WordWrap = True
          end
          object chkVoiceEnabled: TCheckBox
            Left = 18
            Top = 46
            Width = 190
            Height = 22
            Caption = 'Enable Voice Typing'
            TabOrder = 0
            OnClick = VoiceControlChange
          end
          object chkVoiceAutoPunc: TCheckBox
            Left = 220
            Top = 46
            Width = 356
            Height = 22
            Caption = 'Auto-append sentence punctuation (Dari / Period)'
            TabOrder = 1
            OnClick = VoiceControlChange
          end
          object cmbVoiceLanguage: TComboBox
            Left = 18
            Top = 106
            Width = 158
            Height = 27
            Style = csDropDownList
            TabOrder = 2
            OnChange = VoiceControlChange
          end
          object cmbVoiceProvider: TComboBox
            Left = 188
            Top = 106
            Width = 212
            Height = 27
            Style = csDropDownList
            TabOrder = 3
            OnChange = VoiceControlChange
          end
          object cmbVoiceBrowser: TComboBox
            Left = 412
            Top = 106
            Width = 168
            Height = 27
            Style = csDropDownList
            TabOrder = 4
            OnChange = VoiceControlChange
          end
          object btnVoiceOpenPanel: TButton
            Left = 18
            Top = 192
            Width = 210
            Height = 34
            Caption = 'Open Floating Voice Panel'
            TabOrder = 5
            OnClick = btnTopVoiceClick
          end
        end
        object cardVoiceMics: TPanel
          Left = 0
          Top = 252
          Width = 740
          Height = 140
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object lblVoiceMicsTitle: TLabel
            Left = 18
            Top = 14
            Width = 186
            Height = 20
            Caption = 'Audio Input Devices'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lstMicrophones: TListBox
            Left = 18
            Top = 44
            Width = 456
            Height = 76
            ItemHeight = 19
            TabOrder = 0
          end
          object btnRefreshMics: TButton
            Left = 486
            Top = 44
            Width = 96
            Height = 32
            Caption = 'Refresh'
            TabOrder = 1
            OnClick = btnRefreshMicsClick
          end
        end
        object cardVoiceWhisper: TPanel
          Left = 0
          Top = 404
          Width = 740
          Height = 196
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object lblVoiceWhisperTitle: TLabel
            Left = 18
            Top = 14
            Width = 280
            Height = 20
            Caption = 'Optional Offline Fallback (whisper.cpp)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblVoiceWhisperDesc: TLabel
            Left = 18
            Top = 40
            Width = 560
            Height = 32
            AutoSize = False
            WordWrap = True
            Caption = 'Optional CPU offline transcription. No models are downloaded automatically; configure only if installed locally.'
          end
          object lblWhisperExe: TLabel
            Left = 18
            Top = 78
            Width = 110
            Height = 19
            Caption = 'whisper-cli.exe:'
          end
          object lblWhisperModel: TLabel
            Left = 18
            Top = 114
            Width = 110
            Height = 19
            Caption = 'GGML Model:'
          end
          object edtWhisperExe: TEdit
            Left = 132
            Top = 74
            Width = 350
            Height = 27
            TabOrder = 0
          end
          object btnBrowseWhisperExe: TButton
            Left = 490
            Top = 74
            Width = 92
            Height = 27
            Caption = 'Browse...'
            TabOrder = 1
            OnClick = btnBrowseWhisperExeClick
          end
          object edtWhisperModel: TEdit
            Left = 132
            Top = 110
            Width = 350
            Height = 27
            TabOrder = 2
          end
          object btnBrowseWhisperModel: TButton
            Left = 490
            Top = 110
            Width = 92
            Height = 27
            Caption = 'Browse...'
            TabOrder = 3
            OnClick = btnBrowseWhisperModelClick
          end
          object btnSaveWhisperPaths: TButton
            Left = 18
            Top = 148
            Width = 176
            Height = 32
            Caption = 'Save Offline Paths'
            TabOrder = 4
            OnClick = btnSaveWhisperPathsClick
          end
        end
      end
      object pageLayouts: TPanel
        Left = 20
        Top = 16
        Width = 740
        Height = 460
        Align = alTop
        BevelOuter = bvNone
        Visible = False
        TabOrder = 3
        object cardLayoutsList: TPanel
          Left = 0
          Top = 0
          Width = 740
          Height = 420
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object lblLayoutsTitle: TLabel
            Left = 18
            Top = 14
            Width = 220
            Height = 20
            Caption = 'Installed Keyboard Layouts'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblLayoutsActive: TLabel
            Left = 18
            Top = 42
            Width = 500
            Height = 19
            Caption = 'Active Layout: Avro Phonetic'
          end
          object lstLayouts: TListBox
            Left = 18
            Top = 70
            Width = 382
            Height = 290
            ItemHeight = 19
            TabOrder = 0
          end
          object btnLayoutActivate: TButton
            Left = 414
            Top = 70
            Width = 166
            Height = 34
            Caption = 'Activate Selected'
            TabOrder = 1
            OnClick = btnLayoutActivateClick
          end
          object btnLayoutViewer: TButton
            Left = 414
            Top = 114
            Width = 166
            Height = 34
            Caption = 'Open Layout Viewer'
            TabOrder = 2
            OnClick = btnLayoutViewerClick
          end
          object btnLayoutEditor: TButton
            Left = 414
            Top = 158
            Width = 166
            Height = 34
            Caption = 'Launch Layout Editor'
            TabOrder = 3
            OnClick = btnLayoutEditorClick
          end
          object btnLayoutInstall: TButton
            Left = 414
            Top = 202
            Width = 166
            Height = 34
            Caption = 'Install .avrolayout...'
            TabOrder = 4
            OnClick = btnLayoutInstallClick
          end
        end
      end
      object pageAppearance: TPanel
        Left = 20
        Top = 16
        Width = 740
        Height = 520
        Align = alTop
        BevelOuter = bvNone
        Visible = False
        TabOrder = 4
        object cardAppTheme: TPanel
          Left = 0
          Top = 0
          Width = 740
          Height = 310
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object lblAppThemeTitle: TLabel
            Left = 18
            Top = 14
            Width = 220
            Height = 20
            Caption = 'Theme & Liquid Glass'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblThemeModeLbl: TLabel
            Left = 18
            Top = 50
            Width = 98
            Height = 19
            Caption = 'Theme Mode:'
          end
          object lblAccentLbl: TLabel
            Left = 18
            Top = 92
            Width = 98
            Height = 19
            Caption = 'Accent Color:'
          end
          object lblGlassOpacityLbl: TLabel
            Left = 18
            Top = 172
            Width = 128
            Height = 19
            Caption = 'Glass Opacity:'
          end
          object lblReducedMotionLbl: TLabel
            Left = 18
            Top = 216
            Width = 128
            Height = 19
            Caption = 'Motion Preference:'
          end
          object lblUIDensityLbl: TLabel
            Left = 352
            Top = 216
            Width = 76
            Height = 19
            Caption = 'UI Density:'
          end
          object lblGlassStatus: TLabel
            Left = 18
            Top = 266
            Width = 560
            Height = 19
            Caption = 'Active Surface: Detecting...'
          end
          object cmbThemeMode: TComboBox
            Left = 152
            Top = 47
            Width = 230
            Height = 27
            Style = csDropDownList
            TabOrder = 0
            OnChange = AppearanceControlChange
          end
          object pnlAccentSwatch: TPanel
            Left = 152
            Top = 88
            Width = 36
            Height = 28
            BevelOuter = bvNone
            TabOrder = 1
          end
          object btnPickAccent: TButton
            Left = 198
            Top = 88
            Width = 126
            Height = 28
            Caption = 'Custom Color...'
            TabOrder = 2
            OnClick = btnPickAccentClick
          end
          object btnSystemAccent: TButton
            Left = 332
            Top = 88
            Width = 148
            Height = 28
            Caption = 'Use Windows Accent'
            TabOrder = 3
            OnClick = btnSystemAccentClick
          end
          object chkGlassTransparency: TCheckBox
            Left = 18
            Top = 132
            Width = 360
            Height = 22
            Caption = 'Enable Mica / Acrylic translucent surfaces'
            TabOrder = 4
            OnClick = AppearanceControlChange
          end
          object tbGlassOpacity: TTrackBar
            Left = 150
            Top = 166
            Width = 260
            Height = 32
            Max = 255
            Min = 185
            Frequency = 10
            Position = 234
            TabOrder = 5
            OnChange = AppearanceControlChange
          end
          object cmbReducedMotion: TComboBox
            Left = 152
            Top = 213
            Width = 184
            Height = 27
            Style = csDropDownList
            TabOrder = 6
            OnChange = AppearanceControlChange
          end
          object cmbUIDensity: TComboBox
            Left = 432
            Top = 213
            Width = 150
            Height = 27
            Style = csDropDownList
            TabOrder = 7
            OnChange = AppearanceControlChange
          end
        end
      end
      object pageSettings: TPanel
        Left = 20
        Top = 16
        Width = 740
        Height = 520
        Align = alTop
        BevelOuter = bvNone
        Visible = False
        TabOrder = 5
        object cardSetGeneral: TPanel
          Left = 0
          Top = 0
          Width = 740
          Height = 200
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object lblSetGeneralTitle: TLabel
            Left = 18
            Top = 14
            Width = 180
            Height = 20
            Caption = 'General Preferences'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblDefaultUILbl: TLabel
            Left = 18
            Top = 114
            Width = 128
            Height = 19
            Caption = 'TopBar Startup UI:'
          end
          object lblTopBarXLbl: TLabel
            Left = 312
            Top = 114
            Width = 136
            Height = 19
            Caption = 'TopBar Close Button:'
          end
          object chkStartWithWindows: TCheckBox
            Left = 18
            Top = 46
            Width = 260
            Height = 22
            Caption = 'Run Avro X when Windows starts'
            TabOrder = 0
            OnClick = GeneralSettingChange
          end
          object chkShowSplash: TCheckBox
            Left = 312
            Top = 46
            Width = 268
            Height = 22
            Caption = 'Show startup splash banner'
            TabOrder = 1
            OnClick = GeneralSettingChange
          end
          object chkShowDashboardStart: TCheckBox
            Left = 18
            Top = 76
            Width = 280
            Height = 22
            Caption = 'Open Avro X Dashboard on launch'
            TabOrder = 2
            OnClick = GeneralSettingChange
          end
          object chkAutoUpdateCheck: TCheckBox
            Left = 312
            Top = 76
            Width = 268
            Height = 22
            Caption = 'Check for updates automatically'
            TabOrder = 3
            OnClick = GeneralSettingChange
          end
          object cmbDefaultUI: TComboBox
            Left = 18
            Top = 138
            Width = 250
            Height = 27
            Style = csDropDownList
            TabOrder = 4
            OnChange = GeneralSettingChange
          end
          object cmbTopBarXBtn: TComboBox
            Left = 312
            Top = 138
            Width = 268
            Height = 27
            Style = csDropDownList
            TabOrder = 5
            OnChange = GeneralSettingChange
          end
        end
        object cardSetTools: TPanel
          Left = 0
          Top = 214
          Width = 740
          Height = 104
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object lblSetToolsTitle: TLabel
            Left = 18
            Top = 14
            Width = 180
            Height = 20
            Caption = 'Bundled Utilities'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnToolSpellChecker: TButton
            Left = 18
            Top = 48
            Width = 176
            Height = 34
            Caption = 'Avro Spell Checker'
            TabOrder = 0
            OnClick = btnDashSpellCheckerClick
          end
          object btnToolUnicodeBijoy: TButton
            Left = 204
            Top = 48
            Width = 196
            Height = 34
            Caption = 'Unicode to Bijoy Converter'
            TabOrder = 1
            OnClick = btnToolUnicodeBijoyClick
          end
          object btnToolAvroMouse: TButton
            Left = 408
            Top = 48
            Width = 172
            Height = 34
            Caption = 'Avro Mouse'
            TabOrder = 2
            OnClick = btnDashAvroMouseClick
          end
        end
        object cardSetBackup: TPanel
          Left = 0
          Top = 332
          Width = 740
          Height = 104
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object lblSetBackupTitle: TLabel
            Left = 18
            Top = 14
            Width = 240
            Height = 20
            Caption = 'Configuration Backup & Reset'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnExportBackup: TButton
            Left = 18
            Top = 48
            Width = 176
            Height = 34
            Caption = 'Export Settings (JSON)...'
            TabOrder = 0
            OnClick = btnExportBackupClick
          end
          object btnImportBackup: TButton
            Left = 204
            Top = 48
            Width = 176
            Height = 34
            Caption = 'Import Settings (JSON)...'
            TabOrder = 1
            OnClick = btnImportBackupClick
          end
          object btnResetDefaults: TButton
            Left = 390
            Top = 48
            Width = 176
            Height = 34
            Caption = 'Reset to Defaults'
            TabOrder = 2
            OnClick = btnResetDefaultsClick
          end
        end
      end
      object pageAbout: TPanel
        Left = 20
        Top = 16
        Width = 740
        Height = 260
        Align = alTop
        BevelOuter = bvNone
        Visible = False
        TabOrder = 6
        object cardAboutHero: TPanel
          Left = 0
          Top = 0
          Width = 740
          Height = 232
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object imgAboutLogo: TImage
            Left = 18
            Top = 18
            Width = 60
            Height = 60
            Center = True
            Proportional = True
            Stretch = True
            Transparent = True
          end
          object lblAboutTitle: TLabel
            Left = 92
            Top = 16
            Width = 420
            Height = 28
            Caption = 'AVRO X - Bangla Typing, Reimagined.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -18
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblAboutVersion: TLabel
            Left = 92
            Top = 48
            Width = 488
            Height = 19
            Caption = 'Version'
          end
          object lblAboutDev: TLabel
            Left = 92
            Top = 72
            Width = 488
            Height = 19
            Caption = 'Developer: Mahatab Hossen Sudip | Base: OmicronLab Avro (MPL-2.0)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblAboutUpdateStatus: TLabel
            Left = 18
            Top = 114
            Width = 560
            Height = 20
            Caption = 'Update status: Ready'
          end
          object btnAboutCheckUpdate: TButton
            Left = 18
            Top = 152
            Width = 148
            Height = 32
            Caption = 'Check for Updates'
            TabOrder = 0
            OnClick = btnAboutCheckUpdateClick
          end
          object btnAboutReleases: TButton
            Left = 174
            Top = 152
            Width = 128
            Height = 32
            Caption = 'Releases'
            TabOrder = 1
            OnClick = btnAboutReleasesClick
          end
          object btnAboutGitHub: TButton
            Left = 310
            Top = 152
            Width = 128
            Height = 32
            Caption = 'GitHub'
            TabOrder = 2
            OnClick = btnAboutDevGitHubClick
          end
          object btnAboutPortfolio: TButton
            Left = 446
            Top = 152
            Width = 132
            Height = 32
            Caption = 'Portfolio'
            TabOrder = 3
            OnClick = btnAboutPortfolioClick
          end
        end
      end
    end
  end
  object dlgColor: TColorDialog
    Left = 696
    Top = 24
  end
  object dlgOpen: TOpenDialog
    Left = 696
    Top = 80
  end
  object dlgSave: TSaveDialog
    Left = 696
    Top = 136
  end
end
