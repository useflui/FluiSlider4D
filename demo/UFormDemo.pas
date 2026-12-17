unit UFormDemo;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage,
  FluiSlider4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlHeroCard: TPanel;
    lbPreviewTitle: TLabel;
    lbPreviewHint: TLabel;
    lbEventStatus: TLabel;
    pnlHorizontalCard: TPanel;
    lbHorizontalTitle: TLabel;
    pnlEqualizerCard: TPanel;
    lbEqualizerTitle: TLabel;
    ScrollBox1: TScrollBox;
    gbBasic: TGroupBox;
    lbMode: TLabel;
    lbOrientation: TLabel;
    lbMin: TLabel;
    lbMax: TLabel;
    lbStep: TLabel;
    lbTrackH: TLabel;
    lbThumbSize: TLabel;
    lbThumbShape: TLabel;
    lbTooltipMode: TLabel;
    cbbMode: TComboBox;
    cbbOrientation: TComboBox;
    edtMin: TEdit;
    edtMax: TEdit;
    edtStep: TEdit;
    tbarTrackH: TTrackBar;
    tbarThumbSize: TTrackBar;
    cbbThumbShape: TComboBox;
    cbbTooltipMode: TComboBox;
    btnFocusPreview: TButton;
    btnResetDemo: TButton;
    gbOptions: TGroupBox;
    chkShowTicks: TCheckBox;
    chkShowTickLabels: TCheckBox;
    chkShowMinMax: TCheckBox;
    chkShowHeaderVal: TCheckBox;
    chkUseGradient: TCheckBox;
    chkShowFocusRing: TCheckBox;
    chkShowShadow: TCheckBox;
    chkEnabled: TCheckBox;
    gbLabels: TGroupBox;
    lbTitleProp: TLabel;
    lbPrefix: TLabel;
    lbSuffix: TLabel;
    edtTitle: TEdit;
    edtPrefix: TEdit;
    edtSuffix: TEdit;
    gbColors: TGroupBox;
    lbTrackColor: TLabel;
    lbFillColor: TLabel;
    lbFillColorEnd: TLabel;
    lbThumbColor: TLabel;
    lbThumbBorder: TLabel;
    cbTrackColor: TColorBox;
    cbFillColor: TColorBox;
    cbFillColorEnd: TColorBox;
    cbThumbColor: TColorBox;
    cbThumbBorder: TColorBox;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cbbModeChange(Sender: TObject);
    procedure cbbOrientationChange(Sender: TObject);
    procedure ScaleConfigChange(Sender: TObject);
    procedure LiveConfigChange(Sender: TObject);
    procedure ColorConfigChange(Sender: TObject);
    procedure btnFocusPreviewClick(Sender: TObject);
    procedure btnResetDemoClick(Sender: TObject);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    FHeroStage: TPanel;
    FPreviewSlider: TFluiSlider;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure BuildHeroPreview;
    procedure LayoutPreviewSlider;
    procedure BuildHorizontalShowcase;
    procedure BuildEqualizerShowcase;
    procedure ApplyHeroDefaults;
    procedure SyncControlsFromPreview;
    procedure HandleSliderChange(Sender: TObject);
    procedure HandleSliderRangeChange(Sender: TObject; ARangeMin, ARangeMax: Double);
    procedure HandleSliderDragStart(Sender: TObject);
    procedure HandleSliderDragEnd(Sender: TObject);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;

procedure TFormDemo.RegisterGoogleSansFont;
var
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  FLoadedFontPath := '';
  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[1] := LBaseDir + '..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[2] := LBaseDir + '..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[3] := LBaseDir + '..\..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      if AddFontResourceEx(PChar(LCandidates[I]), FLUI_FR_PRIVATE, nil) > 0 then
      begin
        FLoadedFontPath := LCandidates[I];
        Font.Name := 'Google Sans';
        lbTitleSettings.Font.Name := 'Google Sans';
      end;
      Break;
    end;
  end;
end;

procedure TFormDemo.UnregisterGoogleSansFont;
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FLUI_FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  LStream: TResourceStream;
  LPng: TPngImage;
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      LPng := TPngImage.Create;
      try
        LPng.LoadFromStream(LStream);
        imgFlui.Picture.Assign(LPng);
        Exit;
      finally
        LPng.Free;
      end;
    finally
      LStream.Free;
    end;
  end;

  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'assets\FLUI-logo.png';
  LCandidates[1] := LBaseDir + '..\assets\FLUI-logo.png';
  LCandidates[2] := LBaseDir + '..\..\assets\FLUI-logo.png';
  LCandidates[3] := LBaseDir + '..\..\..\assets\FLUI-logo.png';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidates[I]);
      Exit;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterGoogleSansFont;
  LoadFluiLogo;

  FUpdatingUI := True;
  try
    BuildHeroPreview;
    BuildHorizontalShowcase;
    BuildEqualizerShowcase;
    SyncControlsFromPreview;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.BuildHeroPreview;
begin
  FHeroStage := TPanel.Create(Self);
  FHeroStage.Parent := pnlHeroCard;
  FHeroStage.SetBounds(18, 54, 484, 146);
  FHeroStage.BevelOuter := bvNone;
  FHeroStage.Color := FLUI_ZINC_50;
  FHeroStage.ParentBackground := False;
  FHeroStage.DoubleBuffered := True;

  FPreviewSlider := TFluiSlider.Create(Self);
  FPreviewSlider.Parent := FHeroStage;
  FPreviewSlider.Color := FLUI_ZINC_50;
  FPreviewSlider.Font.Name := 'Google Sans';
  FPreviewSlider.Font.Size := 9;
  FPreviewSlider.Font.Style := [fsBold];
  FPreviewSlider.LabelFont.Name := 'Google Sans';
  FPreviewSlider.LabelFont.Size := 8;
  FPreviewSlider.OnChange := HandleSliderChange;
  FPreviewSlider.OnRangeChange := HandleSliderRangeChange;
  FPreviewSlider.OnDragStart := HandleSliderDragStart;
  FPreviewSlider.OnDragEnd := HandleSliderDragEnd;

  ApplyHeroDefaults;
end;

procedure TFormDemo.ApplyHeroDefaults;
begin
  if FPreviewSlider = nil then
    Exit;

  FPreviewSlider.Mode := slmSingle;
  FPreviewSlider.Orientation := sloHorizontal;
  FPreviewSlider.Min := 0;
  FPreviewSlider.Max := 100;
  FPreviewSlider.Step := 1;
  FPreviewSlider.Value := 65;
  FPreviewSlider.RangeMin := 25;
  FPreviewSlider.RangeMax := 75;
  FPreviewSlider.TrackHeight := 6;
  FPreviewSlider.ThumbSize := 18;
  FPreviewSlider.ThumbShape := stsCircle;
  FPreviewSlider.TooltipMode := stmAlways;
  FPreviewSlider.ShowTicks := True;
  FPreviewSlider.TickInterval := 20;
  FPreviewSlider.ShowTickLabels := True;
  FPreviewSlider.ShowMinMaxLabels := False;
  FPreviewSlider.ShowHeaderValue := True;
  FPreviewSlider.UseGradient := True;
  FPreviewSlider.ShowFocusRing := True;
  FPreviewSlider.ShowThumbShadow := True;
  FPreviewSlider.Enabled := True;
  FPreviewSlider.TrackColor := FLUI_ZINC_200;
  FPreviewSlider.FillColor := FLUI_BLUE_600;
  FPreviewSlider.FillColorEnd := FLUI_VIOLET;
  FPreviewSlider.ThumbColor := clWhite;
  FPreviewSlider.ThumbBorderColor := FLUI_BLUE_600;
  FPreviewSlider.FocusRingColor := FLUI_BLUE_600;
  FPreviewSlider.Title := 'Volume Principal';
  FPreviewSlider.ValuePrefix := '';
  FPreviewSlider.ValueSuffix := '%';

  LayoutPreviewSlider;
end;

procedure TFormDemo.LayoutPreviewSlider;
begin
  if (FPreviewSlider = nil) or (FHeroStage = nil) then
    Exit;

  if FPreviewSlider.Orientation = sloHorizontal then
    FPreviewSlider.SetBounds(16, 18, FHeroStage.ClientWidth - 32, FHeroStage.ClientHeight - 36)
  else
    FPreviewSlider.SetBounds((FHeroStage.ClientWidth - 140) div 2, 4, 140, FHeroStage.ClientHeight - 8);
end;

procedure TFormDemo.BuildHorizontalShowcase;
var
  LSl: TFluiSlider;
begin
  // 1. Filtro de Preço (Range R$ 150 - R$ 750)
  LSl := TFluiSlider.Create(Self);
  LSl.Parent := pnlHorizontalCard;
  LSl.SetBounds(18, 36, 484, 58);
  LSl.Color := clWhite;
  LSl.Mode := slmRange;
  LSl.Min := 0;
  LSl.Max := 1000;
  LSl.Step := 10;
  LSl.SetRange(150, 750);
  LSl.TrackHeight := 6;
  LSl.ThumbSize := 18;
  LSl.FillColor := FLUI_ZINC_900;
  LSl.ThumbBorderColor := FLUI_ZINC_900;
  LSl.FocusRingColor := FLUI_ZINC_900;
  LSl.Title := 'Filtro de Preço (Intervalo Duplo)';
  LSl.ValuePrefix := 'R$ ';
  LSl.ShowHeaderValue := True;
  LSl.ShowMinMaxLabels := True;
  LSl.TooltipMode := stmOnHoverDrag;
  LSl.OnRangeChange := HandleSliderRangeChange;

  // 2. Escala com Marcações (Stepped Ticks 0..100)
  LSl := TFluiSlider.Create(Self);
  LSl.Parent := pnlHorizontalCard;
  LSl.SetBounds(18, 98, 484, 58);
  LSl.Color := clWhite;
  LSl.Mode := slmSingle;
  LSl.Min := 0;
  LSl.Max := 100;
  LSl.Step := 10;
  LSl.Value := 60;
  LSl.TrackHeight := 6;
  LSl.ThumbSize := 16;
  LSl.ThumbShape := stsRoundedSquare;
  LSl.FillColor := FLUI_EMERALD;
  LSl.ThumbBorderColor := FLUI_EMERALD;
  LSl.FocusRingColor := FLUI_EMERALD;
  LSl.ShowTicks := True;
  LSl.TickInterval := 20;
  LSl.ShowTickLabels := True;
  LSl.Title := 'Qualidade de Exportação (Passo 10)';
  LSl.ValueSuffix := '%';
  LSl.ShowHeaderValue := True;
  LSl.TooltipMode := stmOnHoverDrag;
  LSl.OnChange := HandleSliderChange;

  // 3. Volume com Gradiente e Tooltip Sempre Visível
  LSl := TFluiSlider.Create(Self);
  LSl.Parent := pnlHorizontalCard;
  LSl.SetBounds(18, 160, 484, 72);
  LSl.Color := clWhite;
  LSl.Mode := slmSingle;
  LSl.Min := 0;
  LSl.Max := 100;
  LSl.Value := 72;
  LSl.TrackHeight := 8;
  LSl.ThumbSize := 18;
  LSl.UseGradient := True;
  LSl.FillColor := FLUI_BLUE_600;
  LSl.FillColorEnd := FLUI_CYAN;
  LSl.ThumbBorderColor := FLUI_BLUE_600;
  LSl.TooltipMode := stmAlways;
  LSl.Title := 'Volume com Gradiente e Tooltip Fixo';
  LSl.ValueSuffix := '%';
  LSl.ShowHeaderValue := True;
  LSl.OnChange := HandleSliderChange;

  // 4. Desabilitado (Disabled)
  LSl := TFluiSlider.Create(Self);
  LSl.Parent := pnlHorizontalCard;
  LSl.SetBounds(18, 236, 484, 44);
  LSl.Color := clWhite;
  LSl.Mode := slmSingle;
  LSl.Min := 0;
  LSl.Max := 100;
  LSl.Value := 40;
  LSl.Title := 'Controle Bloqueado (Disabled)';
  LSl.ValueSuffix := '%';
  LSl.ShowHeaderValue := True;
  LSl.Enabled := False;
end;

procedure TFormDemo.BuildEqualizerShowcase;
var
  LSl: TFluiSlider;
begin
  // Banda 1: Grave
  LSl := TFluiSlider.Create(Self);
  LSl.Parent := pnlEqualizerCard;
  LSl.SetBounds(24, 40, 110, 172);
  LSl.Color := clWhite;
  LSl.Orientation := sloVertical;
  LSl.Min := 0;
  LSl.Max := 100;
  LSl.Value := 74;
  LSl.TrackHeight := 7;
  LSl.ThumbSize := 18;
  LSl.ThumbShape := stsPill;
  LSl.UseGradient := True;
  LSl.FillColor := FLUI_BLUE_600;
  LSl.FillColorEnd := FLUI_CYAN;
  LSl.ThumbBorderColor := FLUI_BLUE_600;
  LSl.ShowTicks := True;
  LSl.TickInterval := 25;
  LSl.ShowHeaderValue := True;
  LSl.Title := 'Grave';
  LSl.ValueSuffix := '%';
  LSl.TooltipMode := stmOnHoverDrag;
  LSl.OnChange := HandleSliderChange;

  // Banda 2: Médio
  LSl := TFluiSlider.Create(Self);
  LSl.Parent := pnlEqualizerCard;
  LSl.SetBounds(146, 40, 110, 172);
  LSl.Color := clWhite;
  LSl.Orientation := sloVertical;
  LSl.Min := 0;
  LSl.Max := 100;
  LSl.Value := 52;
  LSl.TrackHeight := 7;
  LSl.ThumbSize := 18;
  LSl.ThumbShape := stsPill;
  LSl.FillColor := FLUI_VIOLET;
  LSl.ThumbBorderColor := FLUI_VIOLET;
  LSl.FocusRingColor := FLUI_VIOLET;
  LSl.ShowTicks := True;
  LSl.TickInterval := 25;
  LSl.ShowHeaderValue := True;
  LSl.Title := 'Médio';
  LSl.ValueSuffix := '%';
  LSl.TooltipMode := stmOnHoverDrag;
  LSl.OnChange := HandleSliderChange;

  // Banda 3: Agudo
  LSl := TFluiSlider.Create(Self);
  LSl.Parent := pnlEqualizerCard;
  LSl.SetBounds(268, 40, 110, 172);
  LSl.Color := clWhite;
  LSl.Orientation := sloVertical;
  LSl.Min := 0;
  LSl.Max := 100;
  LSl.Value := 82;
  LSl.TrackHeight := 7;
  LSl.ThumbSize := 18;
  LSl.ThumbShape := stsPill;
  LSl.FillColor := FLUI_EMERALD;
  LSl.ThumbBorderColor := FLUI_EMERALD;
  LSl.FocusRingColor := FLUI_EMERALD;
  LSl.ShowTicks := True;
  LSl.TickInterval := 25;
  LSl.ShowHeaderValue := True;
  LSl.Title := 'Agudo';
  LSl.ValueSuffix := '%';
  LSl.TooltipMode := stmOnHoverDrag;
  LSl.OnChange := HandleSliderChange;

  // Banda 4: Master
  LSl := TFluiSlider.Create(Self);
  LSl.Parent := pnlEqualizerCard;
  LSl.SetBounds(390, 40, 110, 172);
  LSl.Color := clWhite;
  LSl.Orientation := sloVertical;
  LSl.Min := 0;
  LSl.Max := 100;
  LSl.Value := 68;
  LSl.TrackHeight := 7;
  LSl.ThumbSize := 18;
  LSl.ThumbShape := stsRoundedSquare;
  LSl.FillColor := FLUI_ZINC_900;
  LSl.ThumbBorderColor := FLUI_ZINC_900;
  LSl.FocusRingColor := FLUI_ZINC_900;
  LSl.ShowTicks := True;
  LSl.TickInterval := 25;
  LSl.ShowMinMaxLabels := True;
  LSl.ShowHeaderValue := True;
  LSl.Title := 'Master';
  LSl.ValueSuffix := '%';
  LSl.TooltipMode := stmOnHoverDrag;
  LSl.OnChange := HandleSliderChange;
end;

procedure TFormDemo.SyncControlsFromPreview;
begin
  if FPreviewSlider = nil then
    Exit;

  cbbMode.ItemIndex := Ord(FPreviewSlider.Mode);
  cbbOrientation.ItemIndex := Ord(FPreviewSlider.Orientation);
  edtMin.Text := FloatToStr(FPreviewSlider.Min);
  edtMax.Text := FloatToStr(FPreviewSlider.Max);
  edtStep.Text := FloatToStr(FPreviewSlider.Step);

  tbarTrackH.Position := FPreviewSlider.TrackHeight;
  tbarThumbSize.Position := FPreviewSlider.ThumbSize;
  lbTrackH.Caption := Format('Trilho (TrackHeight): %d px', [FPreviewSlider.TrackHeight]);
  lbThumbSize.Caption := Format('Thumb (ThumbSize): %d px', [FPreviewSlider.ThumbSize]);

  cbbThumbShape.ItemIndex := Ord(FPreviewSlider.ThumbShape);
  cbbTooltipMode.ItemIndex := Ord(FPreviewSlider.TooltipMode);

  chkShowTicks.Checked := FPreviewSlider.ShowTicks;
  chkShowTickLabels.Checked := FPreviewSlider.ShowTickLabels;
  chkShowMinMax.Checked := FPreviewSlider.ShowMinMaxLabels;
  chkShowHeaderVal.Checked := FPreviewSlider.ShowHeaderValue;
  chkUseGradient.Checked := FPreviewSlider.UseGradient;
  chkShowFocusRing.Checked := FPreviewSlider.ShowFocusRing;
  chkShowShadow.Checked := FPreviewSlider.ShowThumbShadow;
  chkEnabled.Checked := FPreviewSlider.Enabled;

  edtTitle.Text := FPreviewSlider.Title;
  edtPrefix.Text := FPreviewSlider.ValuePrefix;
  edtSuffix.Text := FPreviewSlider.ValueSuffix;

  cbTrackColor.Selected := FPreviewSlider.TrackColor;
  cbFillColor.Selected := FPreviewSlider.FillColor;
  cbFillColorEnd.Selected := FPreviewSlider.FillColorEnd;
  cbThumbColor.Selected := FPreviewSlider.ThumbColor;
  cbThumbBorder.Selected := FPreviewSlider.ThumbBorderColor;
end;

procedure TFormDemo.cbbModeChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewSlider = nil) then
    Exit;

  if cbbMode.ItemIndex >= 0 then
  begin
    FPreviewSlider.Mode := TFluiSliderMode(cbbMode.ItemIndex);
    lbEventStatus.Caption := Format('Modo alterado para: %s', [cbbMode.Text]);
  end;
end;

procedure TFormDemo.cbbOrientationChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewSlider = nil) then
    Exit;

  if cbbOrientation.ItemIndex >= 0 then
  begin
    FPreviewSlider.Orientation := TFluiSliderOrientation(cbbOrientation.ItemIndex);
    LayoutPreviewSlider;
    lbEventStatus.Caption := Format('Orientação alterada para: %s', [cbbOrientation.Text]);
  end;
end;

procedure TFormDemo.ScaleConfigChange(Sender: TObject);
var
  LMin, LMax, LStep: Double;
begin
  if FUpdatingUI or (FPreviewSlider = nil) then
    Exit;

  if TryStrToFloat(edtMin.Text, LMin) and TryStrToFloat(edtMax.Text, LMax) and (LMax > LMin) then
  begin
    FPreviewSlider.Min := LMin;
    FPreviewSlider.Max := LMax;
    FPreviewSlider.TickInterval := (LMax - LMin) / 5.0;
  end;

  if TryStrToFloat(edtStep.Text, LStep) and (LStep > 0) then
    FPreviewSlider.Step := LStep;
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewSlider = nil) then
    Exit;

  FUpdatingUI := True;
  try
    FPreviewSlider.TrackHeight := tbarTrackH.Position;
    FPreviewSlider.ThumbSize := tbarThumbSize.Position;
    lbTrackH.Caption := Format('Trilho (TrackHeight): %d px', [tbarTrackH.Position]);
    lbThumbSize.Caption := Format('Thumb (ThumbSize): %d px', [tbarThumbSize.Position]);

    if cbbThumbShape.ItemIndex >= 0 then
      FPreviewSlider.ThumbShape := TFluiSliderThumbShape(cbbThumbShape.ItemIndex);
    if cbbTooltipMode.ItemIndex >= 0 then
      FPreviewSlider.TooltipMode := TFluiSliderTooltipMode(cbbTooltipMode.ItemIndex);

    FPreviewSlider.ShowTicks := chkShowTicks.Checked;
    FPreviewSlider.ShowTickLabels := chkShowTickLabels.Checked;
    FPreviewSlider.ShowMinMaxLabels := chkShowMinMax.Checked;
    FPreviewSlider.ShowHeaderValue := chkShowHeaderVal.Checked;
    FPreviewSlider.UseGradient := chkUseGradient.Checked;
    FPreviewSlider.ShowFocusRing := chkShowFocusRing.Checked;
    FPreviewSlider.ShowThumbShadow := chkShowShadow.Checked;
    FPreviewSlider.Enabled := chkEnabled.Checked;

    FPreviewSlider.Title := edtTitle.Text;
    FPreviewSlider.ValuePrefix := edtPrefix.Text;
    FPreviewSlider.ValueSuffix := edtSuffix.Text;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewSlider = nil) then
    Exit;

  FPreviewSlider.TrackColor := cbTrackColor.Selected;
  FPreviewSlider.FillColor := cbFillColor.Selected;
  FPreviewSlider.FillColorEnd := cbFillColorEnd.Selected;
  FPreviewSlider.ThumbColor := cbThumbColor.Selected;
  FPreviewSlider.ThumbBorderColor := cbThumbBorder.Selected;
  FPreviewSlider.FocusRingColor := cbFillColor.Selected;
end;

procedure TFormDemo.btnFocusPreviewClick(Sender: TObject);
begin
  if Assigned(FPreviewSlider) and FPreviewSlider.CanFocus then
  begin
    FPreviewSlider.SetFocus;
    lbEventStatus.Caption := 'Foco ativo no Preview — use Setas, PageUp/Down, Home/End ou Space (Range)!';
  end;
end;

procedure TFormDemo.btnResetDemoClick(Sender: TObject);
begin
  FUpdatingUI := True;
  try
    ApplyHeroDefaults;
    SyncControlsFromPreview;
  finally
    FUpdatingUI := False;
  end;
  lbEventStatus.Caption := 'Configurações padrão restauradas no Preview.';
end;

procedure TFormDemo.HandleSliderChange(Sender: TObject);
var
  LSl: TFluiSlider;
begin
  if FUpdatingUI then
    Exit;
  if Sender is TFluiSlider then
  begin
    LSl := TFluiSlider(Sender);
    if LSl.Mode = slmSingle then
      lbEventStatus.Caption := Format('OnChange: "%s" -> %s',
        [LSl.Title, LSl.FormatValue(LSl.Value)]);
  end;
end;

procedure TFormDemo.HandleSliderRangeChange(Sender: TObject;
  ARangeMin, ARangeMax: Double);
var
  LSl: TFluiSlider;
begin
  if FUpdatingUI then
    Exit;
  if Sender is TFluiSlider then
  begin
    LSl := TFluiSlider(Sender);
    lbEventStatus.Caption := Format('OnRangeChange: "%s" -> %s até %s',
      [LSl.Title, LSl.FormatValue(ARangeMin), LSl.FormatValue(ARangeMax)]);
  end;
end;

procedure TFormDemo.HandleSliderDragStart(Sender: TObject);
begin
  lbEventStatus.Caption := 'OnDragStart: arrastando thumb do Preview...';
end;

procedure TFormDemo.HandleSliderDragEnd(Sender: TObject);
begin
  if Assigned(FPreviewSlider) then
  begin
    if FPreviewSlider.Mode = slmSingle then
      lbEventStatus.Caption := Format('OnDragEnd: valor confirmado em %s',
        [FPreviewSlider.FormatValue(FPreviewSlider.Value)])
    else
      lbEventStatus.Caption := Format('OnDragEnd: intervalo confirmado (%s – %s)',
        [FPreviewSlider.FormatValue(FPreviewSlider.RangeMin),
         FPreviewSlider.FormatValue(FPreviewSlider.RangeMax)]);
  end;
end;

end.
