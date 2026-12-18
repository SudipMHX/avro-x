object frmAvroXMain: TfrmAvroXMain
  Left = 0
  Top = 0
  Caption = 'Avro X - Bangla Typing, Reimagined.'
  ClientHeight = 620
  ClientWidth = 960
  Color = clWindow
  Constraints.MinHeight = 520
  Constraints.MinWidth = 820
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 19
  object pnlSidebar: TPanel
    Left = 0
    Top = 0
    Width = 224
    Height = 680
    Align = alLeft
    BevelOuter = bvNone
    Padding.Left = 10
    Padding.Top = 10
    Padding.Right = 10
    Padding.Bottom = 10
    TabOrder = 0
    object pnlBrand: TPanel
      Left = 10
      Top = 10
      Width = 204
      Height = 66
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object lblBrandTitle: TLabel
        Left = 8
        Top = 6
        Width = 84
        Height = 28
        Caption = 'AVRO X'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblBrandTagline: TLabel
        Left = 8
        Top = 36
        Width = 172
        Height = 17
        Caption = 'Bangla Typing, Reimagined.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGrayText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
    object navDashboard: TSpeedButton
      Tag = 0
      Left = 10
      Top = 82
      Width = 204
      Height = 38
      Align = alTop
      AllowAllUp = False
      GroupIndex = 1
      Down = True
      Caption = '  Dashboard'
      Flat = True
      OnClick = NavButtonClick
    end
    object navTyping: TSpeedButton
      Tag = 1
      Left = 10
      Top = 120
      Width = 204
      Height = 38
      Align = alTop
      AllowAllUp = False
      GroupIndex = 1
      Caption = '  Typing'
      Flat = True
      OnClick = NavButtonClick
    end
    object navVoice: TSpeedButton
      Tag = 2
      Left = 10
      Top = 158
      Width = 204
      Height = 38
      Align = alTop
      AllowAllUp = False
      GroupIndex = 1
      Caption = '  Voice Typing'
      Flat = True
      OnClick = NavButtonClick
    end
    object navLayouts: TSpeedButton
      Tag = 3
      Left = 10
      Top = 196
      Width = 204
      Height = 38
      Align = alTop
      AllowAllUp = False
      GroupIndex = 1
      Caption = '  Keyboard Layouts'
      Flat = True
      OnClick = NavButtonClick
    end
    object navAppearance: TSpeedButton
      Tag = 4
      Left = 10
      Top = 234
      Width = 204
      Height = 38
      Align = alTop
      AllowAllUp = False
      GroupIndex = 1
      Caption = '  Appearance'
      Flat = True
      OnClick = NavButtonClick
    end
    object navSettings: TSpeedButton
      Tag = 5
      Left = 10
      Top = 272
      Width = 204
      Height = 38
      Align = alTop
      AllowAllUp = False
      GroupIndex = 1
      Caption = '  Settings'
      Flat = True
      OnClick = NavButtonClick
    end
    object navAbout: TSpeedButton
      Tag = 6
      Left = 10
      Top = 310
      Width = 204
      Height = 38
      Align = alTop
      AllowAllUp = False
      GroupIndex = 1
      Caption = '  About'
      Flat = True
      OnClick = NavButtonClick
    end
  end
  object pnlMainArea: TPanel
    Left = 224
    Top = 0
    Width = 796
    Height = 680
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object pnlTopBar: TPanel
      Left = 0
      Top = 0
      Width = 736
      Height = 62
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object lblPageTitle: TLabel
        Left = 20
        Top = 8
        Width = 96
        Height = 25
        Caption = 'Dashboard'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblPageDesc: TLabel
        Left = 20
        Top = 35
        Width = 310
        Height = 17
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'Live keyboard status, voice readiness, and quick controls.'
        EllipsisPosition = epEndEllipsis
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGrayText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object btnTopModeToggle: TButton
        Left = 348
        Top = 16
        Width = 104
        Height = 30
        Anchors = [akTop, akRight]
        Caption = 'Mode: English'
        TabOrder = 0
        OnClick = btnTopModeToggleClick
      end
      object btnTopVoice: TButton
        Left = 458
        Top = 16
        Width = 96
        Height = 30
        Anchors = [akTop, akRight]
        Caption = 'Voice Panel'
        TabOrder = 1
        OnClick = btnTopVoiceClick
      end
      object btnTopTheme: TButton
        Left = 560
        Top = 16
        Width = 76
        Height = 30
        Anchors = [akTop, akRight]
        Caption = 'Theme'
        TabOrder = 2
        OnClick = btnTopThemeClick
      end
      object btnTopMinimizeTray: TButton
        Left = 642
        Top = 16
        Width = 80
        Height = 30
        Anchors = [akTop, akRight]
        Caption = 'To Tray'
        TabOrder = 3
        OnClick = btnTopMinimizeTrayClick
      end
    end
    object sbContent: TScrollBox
      Left = 0
      Top = 62
      Width = 796
      Height = 618
      Align = alClient
      BorderStyle = bsNone
      Padding.Left = 20
      Padding.Top = 16
      Padding.Right = 20
      Padding.Bottom = 20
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
            Width = 700
            Height = 19
            Caption = 'Voice Typing: Ready'
          end
          object lblDashMicVal: TLabel
            Left = 18
            Top = 140
            Width = 700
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
            Top = 48
            Width = 138
            Height = 36
            Caption = 'Toggle Bangla / EN'
            TabOrder = 0
            OnClick = btnTopModeToggleClick
          end
          object btnDashVoicePanel: TButton
            Left = 164
            Top = 48
            Width = 138
            Height = 36
            Caption = 'Open Voice Typing'
            TabOrder = 1
            OnClick = btnTopVoiceClick
          end
          object btnDashTopBar: TButton
            Left = 310
            Top = 48
            Width = 146
            Height = 36
            Caption = 'Show Floating TopBar'
            TabOrder = 2
            OnClick = btnDashTopBarClick
          end
          object btnDashAvroMouse: TButton
            Left = 464
            Top = 48
            Width = 118
            Height = 36
            Caption = 'Avro Mouse'
            TabOrder = 3
            OnClick = btnDashAvroMouseClick
          end
          object btnDashSpellChecker: TButton
            Left = 590
            Top = 48
            Width = 128
            Height = 36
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
            Width = 680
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
            Left = 340
            Top = 46
            Width = 280
            Height = 22
            Caption = 'Enable Phonetic AutoCorrect'
            TabOrder = 1
            OnClick = TypingControlChange
          end
          object chkTabBrowsing: TCheckBox
            Left = 18
            Top = 76
            Width = 280
            Height = 22
            Caption = 'Use Tab for browsing suggestions'
            TabOrder = 2
            OnClick = TypingControlChange
          end
          object chkRememberCandidate: TCheckBox
            Left = 340
            Top = 76
            Width = 320
            Height = 22
            Caption = 'Remember my choice among suggestions'
            TabOrder = 3
            OnClick = TypingControlChange
          end
          object chkPipeToDot: TCheckBox
            Left = 18
            Top = 106
            Width = 280
            Height = 22
            Caption = 'Use pipe (|) key to type full stop (.)'
            TabOrder = 4
            OnClick = TypingControlChange
          end
          object chkEnableJoNukta: TCheckBox
            Left = 340
            Top = 106
            Width = 280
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
            Left = 340
            Top = 86
            Width = 320
            Height = 22
            Caption = 'Automatic vowel formatting'
            TabOrder = 2
            OnClick = TypingControlChange
          end
          object chkFixChandra: TCheckBox
            Left = 18
            Top = 118
            Width = 280
            Height = 22
            Caption = 'Automatically fix Chandra position'
            TabOrder = 3
            OnClick = TypingControlChange
          end
          object chkNumPadBangla: TCheckBox
            Left = 340
            Top = 118
            Width = 320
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
            Left = 386
            Top = 112
            Width = 96
            Height = 19
            Caption = 'Speller (+Ctrl):'
          end
          object lblVoiceKey: TLabel
            Left = 562
            Top = 112
            Width = 96
            Height = 19
            Caption = 'Voice Typing:'
          end
          object rbOutputUnicode: TRadioButton
            Left = 18
            Top = 46
            Width = 220
            Height = 22
            Caption = 'Unicode (Recommended)'
            Checked = True
            TabOrder = 0
            TabStop = True
            OnClick = TypingControlChange
          end
          object rbOutputANSI: TRadioButton
            Left = 248
            Top = 46
            Width = 180
            Height = 22
            Caption = 'ANSI (Bijoy Legacy)'
            TabOrder = 1
            OnClick = TypingControlChange
          end
          object chkWarnAnsi: TCheckBox
            Left = 440
            Top = 46
            Width = 260
            Height = 22
            Caption = 'Show warning before ANSI mode'
            TabOrder = 2
            OnClick = TypingControlChange
          end
          object cmbModeSwitchKey: TComboBox
            Left = 18
            Top = 136
            Width = 160
            Height = 27
            Style = csDropDownList
            TabOrder = 3
            OnChange = TypingControlChange
          end
          object cmbOutputSwitchKey: TComboBox
            Left = 202
            Top = 136
            Width = 160
            Height = 27
            Style = csDropDownList
            TabOrder = 4
            OnChange = TypingControlChange
          end
          object cmbSpellerKey: TComboBox
            Left = 386
            Top = 136
            Width = 152
            Height = 27
            Style = csDropDownList
            TabOrder = 5
            OnChange = TypingControlChange
          end
          object cmbVoiceKey: TComboBox
            Left = 562
            Top = 136
            Width = 160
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
            Left = 240
            Top = 82
            Width = 122
            Height = 19
            Caption = 'Primary Provider:'
          end
          object lblVoiceBrowserLbl: TLabel
            Left = 508
            Top = 82
            Width = 120
            Height = 19
            Caption = 'Browser Engine:'
          end
          object lblVoiceDiag: TLabel
            Left = 18
            Top = 146
            Width = 700
            Height = 38
            AutoSize = False
            Caption = 'Checking voice provider availability...'
            WordWrap = True
          end
          object chkVoiceEnabled: TCheckBox
            Left = 18
            Top = 46
            Width = 220
            Height = 22
            Caption = 'Enable Voice Typing'
            TabOrder = 0
            OnClick = VoiceControlChange
          end
          object chkVoiceAutoPunc: TCheckBox
            Left = 260
            Top = 46
            Width = 340
            Height = 22
            Caption = 'Auto-append sentence punctuation (Dari / Period)'
            TabOrder = 1
            OnClick = VoiceControlChange
          end
          object cmbVoiceLanguage: TComboBox
            Left = 18
            Top = 106
            Width = 204
            Height = 27
            Style = csDropDownList
            TabOrder = 2
            OnChange = VoiceControlChange
          end
          object cmbVoiceProvider: TComboBox
            Left = 240
            Top = 106
            Width = 250
            Height = 27
            Style = csDropDownList
            TabOrder = 3
            OnChange = VoiceControlChange
          end
          object cmbVoiceBrowser: TComboBox
            Left = 508
            Top = 106
            Width = 210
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
            Width = 576
            Height = 76
            ItemHeight = 19
            TabOrder = 0
          end
          object btnRefreshMics: TButton
            Left = 608
            Top = 44
            Width = 110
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
            Width = 700
            Height = 20
            Caption = 'Optional CPU offline transcription. No models are downloaded automatically; configure only if installed locally.'
          end
          object lblWhisperExe: TLabel
            Left = 18
            Top = 74
            Width = 110
            Height = 19
            Caption = 'whisper-cli.exe:'
          end
          object lblWhisperModel: TLabel
            Left = 18
            Top = 112
            Width = 110
            Height = 19
            Caption = 'GGML Model:'
          end
          object edtWhisperExe: TEdit
            Left = 136
            Top = 70
            Width = 480
            Height = 27
            TabOrder = 0
          end
          object btnBrowseWhisperExe: TButton
            Left = 624
            Top = 70
            Width = 94
            Height = 27
            Caption = 'Browse...'
            TabOrder = 1
            OnClick = btnBrowseWhisperExeClick
          end
          object edtWhisperModel: TEdit
            Left = 136
            Top = 108
            Width = 480
            Height = 27
            TabOrder = 2
          end
          object btnBrowseWhisperModel: TButton
            Left = 624
            Top = 108
            Width = 94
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
            Width = 510
            Height = 326
            ItemHeight = 19
            TabOrder = 0
          end
          object btnLayoutActivate: TButton
            Left = 546
            Top = 70
            Width = 172
            Height = 34
            Caption = 'Activate Selected'
            TabOrder = 1
            OnClick = btnLayoutActivateClick
          end
          object btnLayoutViewer: TButton
            Left = 546
            Top = 114
            Width = 172
            Height = 34
            Caption = 'Open Layout Viewer'
            TabOrder = 2
            OnClick = btnLayoutViewerClick
          end
          object btnLayoutEditor: TButton
            Left = 546
            Top = 158
            Width = 172
            Height = 34
            Caption = 'Launch Layout Editor'
            TabOrder = 3
            OnClick = btnLayoutEditorClick
          end
          object btnLayoutInstall: TButton
            Left = 546
            Top = 202
            Width = 172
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
            Left = 380
            Top = 216
            Width = 84
            Height = 19
            Caption = 'UI Density:'
          end
          object lblGlassStatus: TLabel
            Left = 18
            Top = 266
            Width = 700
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
            Width = 200
            Height = 27
            Style = csDropDownList
            TabOrder = 6
            OnChange = AppearanceControlChange
          end
          object cmbUIDensity: TComboBox
            Left = 474
            Top = 213
            Width = 180
            Height = 27
            Style = csDropDownList
            TabOrder = 7
            OnChange = AppearanceControlChange
          end
        end
        object cardAppClassic: TPanel
          Left = 0
          Top = 324
          Width = 740
          Height = 142
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object lblAppClassicTitle: TLabel
            Left = 18
            Top = 14
            Width = 180
            Height = 20
            Caption = 'Classic Floating TopBar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblClassicSkinLbl: TLabel
            Left = 18
            Top = 50
            Width = 88
            Height = 19
            Caption = 'TopBar Skin:'
          end
          object cmbClassicSkin: TComboBox
            Left = 120
            Top = 47
            Width = 300
            Height = 27
            Style = csDropDownList
            TabOrder = 0
            OnChange = ClassicSkinControlChange
          end
          object chkTopBarTransparent: TCheckBox
            Left = 18
            Top = 90
            Width = 260
            Height = 22
            Caption = 'TopBar auto-transparency when idle'
            TabOrder = 1
            OnClick = ClassicSkinControlChange
          end
          object btnLaunchSkinDesigner: TButton
            Left = 440
            Top = 46
            Width = 180
            Height = 30
            Caption = 'Launch Skin Designer'
            TabOrder = 2
            OnClick = btnLaunchSkinDesignerClick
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
            Left = 360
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
            Left = 360
            Top = 46
            Width = 280
            Height = 22
            Caption = 'Show startup splash banner'
            TabOrder = 1
            OnClick = GeneralSettingChange
          end
          object chkShowDashboardStart: TCheckBox
            Left = 18
            Top = 76
            Width = 290
            Height = 22
            Caption = 'Open Avro X Dashboard on launch'
            TabOrder = 2
            OnClick = GeneralSettingChange
          end
          object chkAutoUpdateCheck: TCheckBox
            Left = 360
            Top = 76
            Width = 280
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
            Left = 360
            Top = 138
            Width = 250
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
            Left = 410
            Top = 48
            Width = 160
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
        Height = 420
        Align = alTop
        BevelOuter = bvNone
        Visible = False
        TabOrder = 6
        object cardAboutHero: TPanel
          Left = 0
          Top = 0
          Width = 740
          Height = 190
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object lblAboutTitle: TLabel
            Left = 18
            Top = 16
            Width = 300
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
            Left = 18
            Top = 50
            Width = 560
            Height = 19
            Caption = 'Version'
          end
          object lblAboutDesc: TLabel
            Left = 18
            Top = 76
            Width = 696
            Height = 48
            AutoSize = False
            Caption = 'Built directly upon OmicronLab''s Avro Keyboard open-source typing engine (MPL 2.0), preserving phonetic and fixed-layout Bangla input while adding Fluent / Liquid Glass UI and Bangla/English voice typing.'
            WordWrap = True
          end
          object btnAboutCheckUpdate: TButton
            Left = 18
            Top = 136
            Width = 172
            Height = 34
            Caption = 'Check for Updates'
            TabOrder = 0
            OnClick = btnAboutCheckUpdateClick
          end
          object btnAboutGitHub: TButton
            Left = 200
            Top = 136
            Width = 172
            Height = 34
            Caption = 'Avro X Repository'
            TabOrder = 1
            OnClick = btnAboutGitHubClick
          end
        end
        object cardAboutHelp: TPanel
          Left = 0
          Top = 204
          Width = 740
          Height = 112
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object lblAboutHelpTitle: TLabel
            Left = 18
            Top = 14
            Width = 220
            Height = 20
            Caption = 'Documentation & Guides'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnHelpBeforeStart: TButton
            Tag = 23
            Left = 18
            Top = 48
            Width = 158
            Height = 34
            Caption = 'Before You Start'
            TabOrder = 0
            OnClick = HelpButtonClick
          end
          object btnHelpOverview: TButton
            Tag = 24
            Left = 184
            Top = 48
            Width = 140
            Height = 34
            Caption = 'Overview'
            TabOrder = 1
            OnClick = HelpButtonClick
          end
          object btnHelpPhonetic: TButton
            Tag = 26
            Left = 332
            Top = 48
            Width = 166
            Height = 34
            Caption = 'Avro Phonetic Guide'
            TabOrder = 2
            OnClick = HelpButtonClick
          end
          object btnHelpFixed: TButton
            Tag = 27
            Left = 506
            Top = 48
            Width = 176
            Height = 34
            Caption = 'Fixed Layouts Guide'
            TabOrder = 3
            OnClick = HelpButtonClick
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
