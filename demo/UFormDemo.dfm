object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiSlider4D - Demonstra'#231#227'o Interativa'
  ClientHeight = 796
  ClientWidth = 1000
  Color = clWhite
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
  object imgFlui: TImage
    Left = 20
    Top = 10
    Width = 174
    Height = 76
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 204
    Top = 30
    Width = 220
    Height = 30
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -21
    Font.Name = 'Google Sans'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlPreviewContainer: TPanel
    Left = 440
    Top = 0
    Width = 560
    Height = 796
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 0
    object pnlHeroCard: TPanel
      Left = 20
      Top = 14
      Width = 520
      Height = 232
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lbPreviewTitle: TLabel
        Left = 18
        Top = 12
        Width = 310
        Height = 20
        Caption = 'Pr'#233'-visualiza'#231#227'o ao Vivo (TFluiSlider)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -14
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbPreviewHint: TLabel
        Left = 18
        Top = 34
        Width = 484
        Height = 15
        Caption = 'Arraste o thumb, clique no trilho, use o scroll do mouse ou as setas do teclado.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
      object lbEventStatus: TLabel
        Left = 18
        Top = 206
        Width = 484
        Height = 18
        AutoSize = False
        Caption = 'Eventos: pronto '#8226' interaja com qualquer slider para acompanhar em tempo real.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object pnlHorizontalCard: TPanel
      Left = 20
      Top = 258
      Width = 520
      Height = 286
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lbHorizontalTitle: TLabel
        Left = 18
        Top = 12
        Width = 440
        Height = 20
        Caption = 'Variantes Horizontais '#8226' Intervalo, Marca'#231#245'es, Gradiente e Desabilitado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object pnlEqualizerCard: TPanel
      Left = 20
      Top = 556
      Width = 520
      Height = 224
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      object lbEqualizerTitle: TLabel
        Left = 18
        Top = 12
        Width = 380
        Height = 20
        Caption = 'Equalizador Vertical '#8226' 4 Bandas (sloVertical '#8226' Grave, M'#233'dio, Agudo, Master)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 92
    Width = 438
    Height = 704
    Anchors = [akLeft, akTop, akBottom]
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clWhite
    ParentColor = False
    TabOrder = 1
    object gbBasic: TGroupBox
      Left = 14
      Top = 6
      Width = 398
      Height = 290
      Caption = ' Modo, Orienta'#231#227'o e Geometria '
      TabOrder = 0
      object lbMode: TLabel
        Left = 14
        Top = 24
        Width = 84
        Height = 15
        Caption = 'Modo (Mode):'
      end
      object lbOrientation: TLabel
        Left = 208
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Orienta'#231#227'o:'
      end
      object lbMin: TLabel
        Left = 14
        Top = 74
        Width = 66
        Height = 15
        Caption = 'M'#237'nimo:'
      end
      object lbMax: TLabel
        Left = 142
        Top = 74
        Width = 68
        Height = 15
        Caption = 'M'#225'ximo:'
      end
      object lbStep: TLabel
        Left = 270
        Top = 74
        Width = 74
        Height = 15
        Caption = 'Passo (Step):'
      end
      object lbTrackH: TLabel
        Left = 14
        Top = 128
        Width = 140
        Height = 15
        Caption = 'Trilho (TrackHeight): 6 px'
      end
      object lbThumbSize: TLabel
        Left = 208
        Top = 128
        Width = 144
        Height = 15
        Caption = 'Thumb (ThumbSize): 18 px'
      end
      object lbThumbShape: TLabel
        Left = 14
        Top = 186
        Width = 116
        Height = 15
        Caption = 'Formato do Thumb:'
      end
      object lbTooltipMode: TLabel
        Left = 208
        Top = 186
        Width = 118
        Height = 15
        Caption = 'Tooltip Flutuante:'
      end
      object cbbMode: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = cbbModeChange
        Items.Strings = (
          'slmSingle (Valor '#218'nico)'
          'slmRange (Intervalo Duplo)')
      end
      object cbbOrientation: TComboBox
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = cbbOrientationChange
        Items.Strings = (
          'sloHorizontal'
          'sloVertical')
      end
      object edtMin: TEdit
        Left = 14
        Top = 92
        Width = 112
        Height = 23
        TabOrder = 2
        Text = '0'
        OnChange = ScaleConfigChange
      end
      object edtMax: TEdit
        Left = 142
        Top = 92
        Width = 112
        Height = 23
        TabOrder = 3
        Text = '100'
        OnChange = ScaleConfigChange
      end
      object edtStep: TEdit
        Left = 270
        Top = 92
        Width = 112
        Height = 23
        TabOrder = 4
        Text = '1'
        OnChange = ScaleConfigChange
      end
      object tbarTrackH: TTrackBar
        Left = 10
        Top = 146
        Width = 184
        Height = 30
        Frequency = 2
        Max = 20
        Min = 2
        Position = 6
        TabOrder = 5
        OnChange = LiveConfigChange
      end
      object tbarThumbSize: TTrackBar
        Left = 204
        Top = 146
        Width = 182
        Height = 30
        Frequency = 2
        Max = 30
        Min = 12
        Position = 18
        TabOrder = 6
        OnChange = LiveConfigChange
      end
      object cbbThumbShape: TComboBox
        Left = 14
        Top = 204
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 7
        OnChange = LiveConfigChange
        Items.Strings = (
          'stsCircle (Circular)'
          'stsRoundedSquare (Quadrado)'
          'stsPill (P'#237'lula)')
      end
      object cbbTooltipMode: TComboBox
        Left = 208
        Top = 204
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 8
        OnChange = LiveConfigChange
        Items.Strings = (
          'stmNever (Oculto)'
          'stmOnHoverDrag (Hover/Arraste)'
          'stmAlways (Sempre Vis'#237'vel)')
      end
      object btnFocusPreview: TButton
        Left = 14
        Top = 246
        Width = 178
        Height = 27
        Caption = 'Focar Preview (Teclado)'
        TabOrder = 9
        OnClick = btnFocusPreviewClick
      end
      object btnResetDemo: TButton
        Left = 208
        Top = 246
        Width = 174
        Height = 27
        Caption = 'Restaurar Padr'#245'es'
        TabOrder = 10
        OnClick = btnResetDemoClick
      end
    end
    object gbOptions: TGroupBox
      Left = 14
      Top = 304
      Width = 398
      Height = 136
      Caption = ' Marca'#231#245'es, Efeitos e Estado '
      TabOrder = 1
      object chkShowTicks: TCheckBox
        Left = 14
        Top = 24
        Width = 180
        Height = 17
        Caption = 'Marca'#231#245'es (ShowTicks)'
        TabOrder = 0
        OnClick = LiveConfigChange
      end
      object chkShowTickLabels: TCheckBox
        Left = 208
        Top = 24
        Width = 178
        Height = 17
        Caption = 'R'#243'tulos das Marca'#231#245'es'
        TabOrder = 1
        OnClick = LiveConfigChange
      end
      object chkShowMinMax: TCheckBox
        Left = 14
        Top = 50
        Width = 180
        Height = 17
        Caption = 'R'#243'tulos M'#237'n / M'#225'x'
        TabOrder = 2
        OnClick = LiveConfigChange
      end
      object chkShowHeaderVal: TCheckBox
        Left = 208
        Top = 50
        Width = 178
        Height = 17
        Caption = 'Valor no Cabe'#231'alho'
        Checked = True
        State = cbChecked
        TabOrder = 3
        OnClick = LiveConfigChange
      end
      object chkUseGradient: TCheckBox
        Left = 14
        Top = 76
        Width = 180
        Height = 17
        Caption = 'Gradiente Linear'
        TabOrder = 4
        OnClick = LiveConfigChange
      end
      object chkShowFocusRing: TCheckBox
        Left = 208
        Top = 76
        Width = 178
        Height = 17
        Caption = 'Anel de Foco (FocusRing)'
        Checked = True
        State = cbChecked
        TabOrder = 5
        OnClick = LiveConfigChange
      end
      object chkShowShadow: TCheckBox
        Left = 14
        Top = 102
        Width = 180
        Height = 17
        Caption = 'Sombra do Thumb'
        Checked = True
        State = cbChecked
        TabOrder = 6
        OnClick = LiveConfigChange
      end
      object chkEnabled: TCheckBox
        Left = 208
        Top = 102
        Width = 178
        Height = 17
        Caption = 'Habilitado (Enabled)'
        Checked = True
        State = cbChecked
        TabOrder = 7
        OnClick = LiveConfigChange
      end
    end
    object gbLabels: TGroupBox
      Left = 14
      Top = 448
      Width = 398
      Height = 128
      Caption = ' R'#243'tulo, Prefixo e Sufixo '
      TabOrder = 2
      object lbTitleProp: TLabel
        Left = 14
        Top = 22
        Width = 92
        Height = 15
        Caption = 'T'#237'tulo (Title):'
      end
      object lbPrefix: TLabel
        Left = 14
        Top = 74
        Width = 112
        Height = 15
        Caption = 'Prefixo (ValuePrefix):'
      end
      object lbSuffix: TLabel
        Left = 208
        Top = 74
        Width = 112
        Height = 15
        Caption = 'Sufixo (ValueSuffix):'
      end
      object edtTitle: TEdit
        Left = 14
        Top = 40
        Width = 368
        Height = 23
        TabOrder = 0
        Text = 'Volume Principal'
        OnChange = LiveConfigChange
      end
      object edtPrefix: TEdit
        Left = 14
        Top = 92
        Width = 178
        Height = 23
        TabOrder = 1
        OnChange = LiveConfigChange
      end
      object edtSuffix: TEdit
        Left = 208
        Top = 92
        Width = 174
        Height = 23
        TabOrder = 2
        Text = '%'
        OnChange = LiveConfigChange
      end
    end
    object gbColors: TGroupBox
      Left = 14
      Top = 584
      Width = 398
      Height = 186
      Caption = ' Cores do Componente '
      TabOrder = 3
      object lbTrackColor: TLabel
        Left = 14
        Top = 22
        Width = 120
        Height = 15
        Caption = 'Trilho (TrackColor):'
      end
      object lbFillColor: TLabel
        Left = 208
        Top = 22
        Width = 144
        Height = 15
        Caption = 'Preenchimento (FillColor):'
      end
      object lbFillColorEnd: TLabel
        Left = 14
        Top = 74
        Width = 166
        Height = 15
        Caption = 'Gradiente Final (FillColorEnd):'
      end
      object lbThumbColor: TLabel
        Left = 208
        Top = 74
        Width = 132
        Height = 15
        Caption = 'Thumb (ThumbColor):'
      end
      object lbThumbBorder: TLabel
        Left = 14
        Top = 126
        Width = 166
        Height = 15
        Caption = 'Borda do Thumb:'
      end
      object cbTrackColor: TColorBox
        Left = 14
        Top = 40
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 0
        OnChange = ColorConfigChange
      end
      object cbFillColor: TColorBox
        Left = 208
        Top = 40
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 1
        OnChange = ColorConfigChange
      end
      object cbFillColorEnd: TColorBox
        Left = 14
        Top = 92
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 2
        OnChange = ColorConfigChange
      end
      object cbThumbColor: TColorBox
        Left = 208
        Top = 92
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 3
        OnChange = ColorConfigChange
      end
      object cbThumbBorder: TColorBox
        Left = 14
        Top = 144
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 4
        OnChange = ColorConfigChange
      end
    end
  end
end
