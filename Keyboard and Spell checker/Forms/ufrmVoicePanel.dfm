object frmVoicePanel: TfrmVoicePanel
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'Avro X Voice Typing'
  ClientHeight = 340
  ClientWidth = 440
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsStayOnTop
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 17
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 440
    Height = 42
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    OnMouseDown = pnlHeaderMouseDown
    object lblTitle: TLabel
      Left = 14
      Top = 5
      Width = 128
      Height = 17
      Caption = 'Avro X Voice Typing'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      OnMouseDown = lblTitleMouseDown
    end
    object lblTargetApp: TLabel
      Left = 14
      Top = 23
      Width = 240
      Height = 15
      AutoSize = False
      Caption = 'Target: Ready'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGrayText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnMouseDown = lblTitleMouseDown
    end
    object btnExpand: TButton
      Left = 304
      Top = 8
      Width = 72
      Height = 26
      Anchors = [akTop, akRight]
      Caption = 'Compact'
      TabOrder = 0
      OnClick = btnExpandClick
    end
    object btnClose: TButton
      Left = 382
      Top = 8
      Width = 46
      Height = 26
      Anchors = [akTop, akRight]
      Caption = 'Hide'
      TabOrder = 1
      OnClick = btnCloseClick
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 42
    Width = 440
    Height = 298
    Align = alClient
    BevelOuter = bvNone
    Padding.Left = 12
    Padding.Top = 10
    Padding.Right = 12
    Padding.Bottom = 10
    TabOrder = 1
    object pnlControls: TPanel
      Left = 12
      Top = 10
      Width = 416
      Height = 76
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object lblDuration: TLabel
        Left = 358
        Top = 12
        Width = 44
        Height = 17
        Alignment = taRightJustify
        Anchors = [akTop, akRight]
        Caption = '00:00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object pbWaveform: TPaintBox
        Left = 10
        Top = 42
        Width = 396
        Height = 24
        Anchors = [akLeft, akTop, akRight]
        OnPaint = pbWaveformPaint
      end
      object cmbLanguage: TComboBox
        Left = 10
        Top = 9
        Width = 140
        Height = 25
        Style = csDropDownList
        TabOrder = 0
        OnChange = cmbLanguageChange
      end
      object cmbProvider: TComboBox
        Left = 156
        Top = 9
        Width = 194
        Height = 25
        Anchors = [akLeft, akTop, akRight]
        Style = csDropDownList
        TabOrder = 1
        OnChange = cmbProviderChange
      end
    end
    object lblStatus: TLabel
      Left = 12
      Top = 92
      Width = 416
      Height = 20
      Align = alTop
      AutoSize = False
      Caption = 'Ready'
      EllipsisPosition = epEndEllipsis
    end
    object memoTranscript: TMemo
      Left = 12
      Top = 114
      Width = 416
      Height = 96
      Align = alClient
      ScrollBars = ssVertical
      TabOrder = 1
    end
    object lblGuidance: TLabel
      Left = 12
      Top = 214
      Width = 416
      Height = 32
      Align = alBottom
      AutoSize = False
      Caption = ''
      WordWrap = True
    end
    object pnlActions: TPanel
      Left = 12
      Top = 248
      Width = 416
      Height = 40
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      object btnStartStop: TButton
        Left = 0
        Top = 7
        Width = 112
        Height = 28
        Caption = 'Start Listening'
        TabOrder = 0
        OnClick = btnStartStopClick
      end
      object btnCancel: TButton
        Left = 118
        Top = 7
        Width = 68
        Height = 28
        Caption = 'Cancel'
        TabOrder = 1
        Visible = False
        OnClick = btnCancelClick
      end
      object btnRetry: TButton
        Left = 118
        Top = 7
        Width = 68
        Height = 28
        Caption = 'Retry'
        TabOrder = 2
        Visible = False
        OnClick = btnRetryClick
      end
      object btnCopy: TButton
        Left = 244
        Top = 7
        Width = 66
        Height = 28
        Anchors = [akTop, akRight]
        Caption = 'Copy'
        Enabled = False
        TabOrder = 3
        OnClick = btnCopyClick
      end
      object btnInsert: TButton
        Left = 316
        Top = 7
        Width = 100
        Height = 28
        Anchors = [akTop, akRight]
        Caption = 'Insert Text'
        Enabled = False
        TabOrder = 4
        OnClick = btnInsertClick
      end
    end
  end
  object tmrDuration: TTimer
    Enabled = False
    OnTimer = tmrDurationTimer
    Left = 392
    Top = 48
  end
end
