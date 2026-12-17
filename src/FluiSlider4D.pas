unit FluiSlider4D;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ;

const
  FLUI_ZINC_900 = $001B1818; // #18181B
  FLUI_ZINC_700 = $00463F3F; // #3F3F46
  FLUI_ZINC_500 = $007A7171; // #71717A
  FLUI_ZINC_400 = $00AAA1A1; // #A1A1AA
  FLUI_ZINC_300 = $00D8D4D4; // #D4D4D8
  FLUI_ZINC_200 = $00E7E4E4; // #E4E4E7
  FLUI_ZINC_100 = $00F5F4F4; // #F4F4F5
  FLUI_ZINC_50  = $00FAFAFA; // #FAFAFA
  FLUI_BLUE_600 = $00EB6325; // #2563EB
  FLUI_BLUE_50  = $00FFF6EF; // #EFF6FF
  FLUI_VIOLET   = $00ED3A7C; // #7C3AED
  FLUI_CYAN     = $00D4B606; // #06B6D4
  FLUI_EMERALD  = $00699605; // #059669
  FLUI_AMBER    = $000677D9; // #D97706
  FLUI_ROSE     = $00481DE1; // #E11D48

type
  TFluiSliderMode = (
    slmSingle,
    slmRange
  );

  TFluiSliderOrientation = (
    sloHorizontal,
    sloVertical
  );

  TFluiSliderThumbShape = (
    stsCircle,
    stsRoundedSquare,
    stsPill
  );

  TFluiSliderTooltipMode = (
    stmNever,
    stmOnHoverDrag,
    stmAlways
  );

  TFluiSliderRangeChangeEvent = procedure(Sender: TObject;
    ARangeMin, ARangeMax: Double) of object;

  TFluiSlider = class(TCustomControl)
  private
    FMode: TFluiSliderMode;
    FOrientation: TFluiSliderOrientation;
    FMin: Double;
    FMax: Double;
    FValue: Double;
    FRangeMin: Double;
    FRangeMax: Double;
    FStep: Double;
    FSnapToStep: Boolean;

    FTrackHeight: Integer;
    FThumbSize: Integer;
    FThumbShape: TFluiSliderThumbShape;
    FTrackColor: TColor;
    FFillColor: TColor;
    FFillColorEnd: TColor;
    FUseGradient: Boolean;
    FThumbColor: TColor;
    FThumbBorderColor: TColor;
    FThumbBorderWidth: Single;
    FFocusRingColor: TColor;
    FShowFocusRing: Boolean;
    FShowThumbShadow: Boolean;

    FShowTicks: Boolean;
    FTickInterval: Double;
    FShowTickLabels: Boolean;
    FShowMinMaxLabels: Boolean;
    FTitle: string;
    FValuePrefix: string;
    FValueSuffix: string;
    FDecimalPlaces: Integer;
    FShowHeaderValue: Boolean;
    FTooltipMode: TFluiSliderTooltipMode;
    FLabelFont: TFont;

    FActiveThumb: Integer;
    FHoveredThumb: Integer;
    FDraggingThumb: Integer;
    FTrackHovered: Boolean;

    FOnChange: TNotifyEvent;
    FOnRangeChange: TFluiSliderRangeChangeEvent;
    FOnDragStart: TNotifyEvent;
    FOnDragEnd: TNotifyEvent;

    function IsMinStored: Boolean;
    function IsMaxStored: Boolean;
    function IsValueStored: Boolean;
    function IsRangeMinStored: Boolean;
    function IsRangeMaxStored: Boolean;
    function IsStepStored: Boolean;
    function IsTickIntervalStored: Boolean;
    function IsThumbBorderWidthStored: Boolean;
    function GetIsDragging: Boolean;

    procedure SetMode(const Value: TFluiSliderMode);
    procedure SetOrientation(const Value: TFluiSliderOrientation);
    procedure SetMin(const Value: Double);
    procedure SetMax(const Value: Double);
    procedure SetValue(const Value: Double);
    procedure SetRangeMin(const Value: Double);
    procedure SetRangeMax(const Value: Double);
    procedure SetStep(const Value: Double);
    procedure SetSnapToStep(const Value: Boolean);

    procedure SetTrackHeight(const Value: Integer);
    procedure SetThumbSize(const Value: Integer);
    procedure SetThumbShape(const Value: TFluiSliderThumbShape);
    procedure SetTrackColor(const Value: TColor);
    procedure SetFillColor(const Value: TColor);
    procedure SetFillColorEnd(const Value: TColor);
    procedure SetUseGradient(const Value: Boolean);
    procedure SetThumbColor(const Value: TColor);
    procedure SetThumbBorderColor(const Value: TColor);
    procedure SetThumbBorderWidth(const Value: Single);
    procedure SetFocusRingColor(const Value: TColor);
    procedure SetShowFocusRing(const Value: Boolean);
    procedure SetShowThumbShadow(const Value: Boolean);

    procedure SetShowTicks(const Value: Boolean);
    procedure SetTickInterval(const Value: Double);
    procedure SetShowTickLabels(const Value: Boolean);
    procedure SetShowMinMaxLabels(const Value: Boolean);
    procedure SetTitle(const Value: string);
    procedure SetValuePrefix(const Value: string);
    procedure SetValueSuffix(const Value: string);
    procedure SetDecimalPlaces(const Value: Integer);
    procedure SetShowHeaderValue(const Value: Boolean);
    procedure SetTooltipMode(const Value: TFluiSliderTooltipMode);
    procedure SetLabelFont(const Value: TFont);

    procedure LabelFontChanged(Sender: TObject);
    function ClampValue(const AVal: Double): Double;
    function SnapValue(const AVal: Double): Double;
    function ValueToRatio(const AVal: Double): Single;
    function RatioToValue(ARatio: Single): Double;
    procedure NormalizeValues;

    procedure GetTrackRect(out ATrackRect: TGPRectF);
    function GetThumbCenter(const AVal: Double; const ATrackRect: TGPRectF): TGPPointF;
    procedure GetThumbDimensions(out AWidth, AHeight: Single);
    function GetThumbRect(const ACenter: TGPPointF; AExtraSize: Single): TGPRectF;
    function HitTestThumb(AX, AY: Integer): Integer;
    function PointToValue(AX, AY: Integer): Double;
    procedure ApplyThumbValue(AThumbIdx: Integer; const AVal: Double; AFireEvents: Boolean);
    procedure AdjustActiveThumbBy(const ADelta: Double);

    function ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
    function CreateRoundedRectPath(const ARect: TGPRectF; ARadius: Single): TGPGraphicsPath;
    function CreateThumbPath(const ARect: TGPRectF): TGPGraphicsPath;
    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    function GetGDIPlusFontStyle(AStyle: TFontStyles): Integer;

    procedure DrawTextGP(AGraphics: TGPGraphics; const AText: string;
      AFont: TFont; const ARect: TGPRectF; AHAlign, AVAlign: TStringAlignment;
      AColorOverride: TColor; AUseColorOverride: Boolean; AOpacity: Single;
      AFontSizeOverride: Single = 0.0);
    function MeasureTextWidthGP(AGraphics: TGPGraphics; const AText: string;
      AFont: TFont; AFontSizeOverride: Single = 0.0): Single;
    procedure DrawTicksAndLabels(AGraphics: TGPGraphics;
      const ATrackRect: TGPRectF; AOpacity: Single);
    procedure DrawThumb(AGraphics: TGPGraphics; const ACenter: TGPPointF;
      AThumbIdx: Integer; AOpacity: Single);
    procedure DrawTooltip(AGraphics: TGPGraphics; const ACenter: TGPPointF;
      const AText: string; AOffsetShift: Single; AOpacity: Single);
    procedure DrawHorizontal(AGraphics: TGPGraphics; AOpacity: Single);
    procedure DrawVertical(AGraphics: TGPGraphics; AOpacity: Single);
  protected
    procedure Loaded; override;
    procedure Paint; override;
    procedure Resize; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    function DoMouseWheel(Shift: TShiftState; WheelDelta: Integer;
      MousePos: TPoint): Boolean; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure DoEnter; override;
    procedure DoExit; override;

    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMDialogKey(var Message: TCMDialogKey); message CM_DIALOGKEY;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMSetCursor(var Message: TWMSetCursor); message WM_SETCURSOR;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;

    procedure DoChange; virtual;
    procedure DoRangeChange; virtual;
    procedure DoDragStart; virtual;
    procedure DoDragEnd; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    function FormatValue(const AValue: Double): string;
    procedure SetRange(const AMinVal, AMaxVal: Double);

    property ActiveThumb: Integer read FActiveThumb;
    property IsDragging: Boolean read GetIsDragging;
  published
    property Mode: TFluiSliderMode read FMode write SetMode default slmSingle;
    property Orientation: TFluiSliderOrientation read FOrientation write SetOrientation default sloHorizontal;

    property Min: Double read FMin write SetMin stored IsMinStored;
    property Max: Double read FMax write SetMax stored IsMaxStored;
    property Value: Double read FValue write SetValue stored IsValueStored;
    property RangeMin: Double read FRangeMin write SetRangeMin stored IsRangeMinStored;
    property RangeMax: Double read FRangeMax write SetRangeMax stored IsRangeMaxStored;
    property Step: Double read FStep write SetStep stored IsStepStored;
    property SnapToStep: Boolean read FSnapToStep write SetSnapToStep default True;

    property TrackHeight: Integer read FTrackHeight write SetTrackHeight default 6;
    property ThumbSize: Integer read FThumbSize write SetThumbSize default 18;
    property ThumbShape: TFluiSliderThumbShape read FThumbShape write SetThumbShape default stsCircle;

    property TrackColor: TColor read FTrackColor write SetTrackColor default FLUI_ZINC_200;
    property FillColor: TColor read FFillColor write SetFillColor default FLUI_BLUE_600;
    property FillColorEnd: TColor read FFillColorEnd write SetFillColorEnd default FLUI_VIOLET;
    property UseGradient: Boolean read FUseGradient write SetUseGradient default False;
    property ThumbColor: TColor read FThumbColor write SetThumbColor default clWhite;
    property ThumbBorderColor: TColor read FThumbBorderColor write SetThumbBorderColor default FLUI_BLUE_600;
    property ThumbBorderWidth: Single read FThumbBorderWidth write SetThumbBorderWidth stored IsThumbBorderWidthStored;
    property FocusRingColor: TColor read FFocusRingColor write SetFocusRingColor default FLUI_BLUE_600;
    property ShowFocusRing: Boolean read FShowFocusRing write SetShowFocusRing default True;
    property ShowThumbShadow: Boolean read FShowThumbShadow write SetShowThumbShadow default True;

    property ShowTicks: Boolean read FShowTicks write SetShowTicks default False;
    property TickInterval: Double read FTickInterval write SetTickInterval stored IsTickIntervalStored;
    property ShowTickLabels: Boolean read FShowTickLabels write SetShowTickLabels default False;
    property ShowMinMaxLabels: Boolean read FShowMinMaxLabels write SetShowMinMaxLabels default False;
    property Title: string read FTitle write SetTitle;
    property ValuePrefix: string read FValuePrefix write SetValuePrefix;
    property ValueSuffix: string read FValueSuffix write SetValueSuffix;
    property DecimalPlaces: Integer read FDecimalPlaces write SetDecimalPlaces default 0;
    property ShowHeaderValue: Boolean read FShowHeaderValue write SetShowHeaderValue default True;
    property TooltipMode: TFluiSliderTooltipMode read FTooltipMode write SetTooltipMode default stmOnHoverDrag;
    property LabelFont: TFont read FLabelFont write SetLabelFont;

    property Align;
    property Anchors;
    property Color default clWhite;
    property Constraints;
    property Cursor;
    property Enabled;
    property Font;
    property Hint;
    property ParentColor default False;
    property ParentFont default False;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default True;
    property Visible;

    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnRangeChange: TFluiSliderRangeChangeEvent read FOnRangeChange write FOnRangeChange;
    property OnDragStart: TNotifyEvent read FOnDragStart write FOnDragStart;
    property OnDragEnd: TNotifyEvent read FOnDragEnd write FOnDragEnd;
    property OnClick;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnResize;
  end;

procedure Register;

implementation

const
  EPSILON = 1.0E-6;

function ClampByte(AValue: Integer): Byte;
begin
  if AValue < 0 then
    Result := 0
  else if AValue > 255 then
    Result := 255
  else
    Result := Byte(AValue);
end;

{ TFluiSlider }

constructor TFluiSlider.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csOpaque, csClickEvents];
  DoubleBuffered := True;
  TabStop := True;
  ParentColor := False;
  ParentFont := False;
  Color := clWhite;

  Width := 320;
  Height := 72;

  Font.Name := 'Google Sans';
  Font.Size := 9;
  Font.Style := [fsBold];
  Font.Color := FLUI_ZINC_900;

  FLabelFont := TFont.Create;
  FLabelFont.Name := 'Google Sans';
  FLabelFont.Size := 8;
  FLabelFont.Color := FLUI_ZINC_500;
  FLabelFont.OnChange := LabelFontChanged;

  FMode := slmSingle;
  FOrientation := sloHorizontal;
  FMin := 0.0;
  FMax := 100.0;
  FValue := 50.0;
  FRangeMin := 25.0;
  FRangeMax := 75.0;
  FStep := 1.0;
  FSnapToStep := True;

  FTrackHeight := 6;
  FThumbSize := 18;
  FThumbShape := stsCircle;

  FTrackColor := FLUI_ZINC_200;
  FFillColor := FLUI_BLUE_600;
  FFillColorEnd := FLUI_VIOLET;
  FUseGradient := False;
  FThumbColor := clWhite;
  FThumbBorderColor := FLUI_BLUE_600;
  FThumbBorderWidth := 2.0;
  FFocusRingColor := FLUI_BLUE_600;
  FShowFocusRing := True;
  FShowThumbShadow := True;

  FShowTicks := False;
  FTickInterval := 20.0;
  FShowTickLabels := False;
  FShowMinMaxLabels := False;
  FTitle := '';
  FValuePrefix := '';
  FValueSuffix := '';
  FDecimalPlaces := 0;
  FShowHeaderValue := True;
  FTooltipMode := stmOnHoverDrag;

  FActiveThumb := 0;
  FHoveredThumb := -1;
  FDraggingThumb := -1;
  FTrackHovered := False;
end;

destructor TFluiSlider.Destroy;
begin
  FreeAndNil(FLabelFont);
  inherited Destroy;
end;

procedure TFluiSlider.Loaded;
begin
  inherited Loaded;
  NormalizeValues;
end;

function TFluiSlider.IsMinStored: Boolean;
begin
  Result := Abs(FMin - 0.0) > EPSILON;
end;

function TFluiSlider.IsMaxStored: Boolean;
begin
  Result := Abs(FMax - 100.0) > EPSILON;
end;

function TFluiSlider.IsValueStored: Boolean;
begin
  Result := Abs(FValue - 50.0) > EPSILON;
end;

function TFluiSlider.IsRangeMinStored: Boolean;
begin
  Result := Abs(FRangeMin - 25.0) > EPSILON;
end;

function TFluiSlider.IsRangeMaxStored: Boolean;
begin
  Result := Abs(FRangeMax - 75.0) > EPSILON;
end;

function TFluiSlider.IsStepStored: Boolean;
begin
  Result := Abs(FStep - 1.0) > EPSILON;
end;

function TFluiSlider.IsTickIntervalStored: Boolean;
begin
  Result := Abs(FTickInterval - 20.0) > EPSILON;
end;

function TFluiSlider.IsThumbBorderWidthStored: Boolean;
begin
  Result := Abs(FThumbBorderWidth - 2.0) > 0.001;
end;

function TFluiSlider.GetIsDragging: Boolean;
begin
  Result := FDraggingThumb >= 0;
end;

function TFluiSlider.ClampValue(const AVal: Double): Double;
begin
  if AVal < FMin then
    Result := FMin
  else if AVal > FMax then
    Result := FMax
  else
    Result := AVal;
end;

function TFluiSlider.SnapValue(const AVal: Double): Double;
var
  LSteps: Double;
begin
  Result := ClampValue(AVal);
  if FSnapToStep and (FStep > EPSILON) then
  begin
    LSteps := Round((Result - FMin) / FStep);
    Result := ClampValue(FMin + LSteps * FStep);
  end;
end;

function TFluiSlider.ValueToRatio(const AVal: Double): Single;
var
  LRange: Double;
begin
  LRange := FMax - FMin;
  if LRange <= EPSILON then
    Result := 0.0
  else
    Result := EnsureRange((AVal - FMin) / LRange, 0.0, 1.0);
end;

function TFluiSlider.RatioToValue(ARatio: Single): Double;
var
  LClamped: Single;
begin
  LClamped := EnsureRange(ARatio, 0.0, 1.0);
  Result := FMin + (FMax - FMin) * LClamped;
end;

procedure TFluiSlider.NormalizeValues;
begin
  if FMax < FMin then
    FMax := FMin;
  FValue := ClampValue(FValue);
  FRangeMin := ClampValue(FRangeMin);
  FRangeMax := ClampValue(FRangeMax);
  if FRangeMin > FRangeMax then
    FRangeMin := FRangeMax;
end;

function TFluiSlider.FormatValue(const AValue: Double): string;
begin
  if FDecimalPlaces <= 0 then
    Result := FValuePrefix + IntToStr(Round(AValue)) + FValueSuffix
  else
    Result := FValuePrefix + Format('%.*f', [FDecimalPlaces, AValue]) + FValueSuffix;
end;

procedure TFluiSlider.SetRange(const AMinVal, AMaxVal: Double);
var
  LNewMin, LNewMax: Double;
  LChanged: Boolean;
begin
  LNewMin := SnapValue(AMinVal);
  LNewMax := SnapValue(AMaxVal);
  if LNewMin > LNewMax then
  begin
    LNewMin := LNewMax;
  end;

  LChanged := (Abs(FRangeMin - LNewMin) > EPSILON) or (Abs(FRangeMax - LNewMax) > EPSILON);
  if LChanged then
  begin
    FRangeMin := LNewMin;
    FRangeMax := LNewMax;
    Invalidate;
    if not (csLoading in ComponentState) then
    begin
      DoChange;
      DoRangeChange;
    end;
  end;
end;

procedure TFluiSlider.SetMode(const Value: TFluiSliderMode);
begin
  if FMode <> Value then
  begin
    FMode := Value;
    FActiveThumb := 0;
    FHoveredThumb := -1;
    FDraggingThumb := -1;
    NormalizeValues;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetOrientation(const Value: TFluiSliderOrientation);
begin
  if FOrientation <> Value then
  begin
    FOrientation := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetMin(const Value: Double);
begin
  if Abs(FMin - Value) > EPSILON then
  begin
    FMin := Value;
    NormalizeValues;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetMax(const Value: Double);
begin
  if Abs(FMax - Value) > EPSILON then
  begin
    FMax := Value;
    NormalizeValues;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetValue(const Value: Double);
var
  LNewVal: Double;
begin
  if csLoading in ComponentState then
  begin
    FValue := Value;
    Exit;
  end;

  LNewVal := SnapValue(Value);
  if Abs(FValue - LNewVal) > EPSILON then
  begin
    FValue := LNewVal;
    Invalidate;
    DoChange;
  end;
end;

procedure TFluiSlider.SetRangeMin(const Value: Double);
var
  LNewVal: Double;
begin
  if csLoading in ComponentState then
  begin
    FRangeMin := Value;
    Exit;
  end;

  LNewVal := System.Math.Min(SnapValue(Value), FRangeMax);
  if Abs(FRangeMin - LNewVal) > EPSILON then
  begin
    FRangeMin := LNewVal;
    Invalidate;
    DoChange;
    DoRangeChange;
  end;
end;

procedure TFluiSlider.SetRangeMax(const Value: Double);
var
  LNewVal: Double;
begin
  if csLoading in ComponentState then
  begin
    FRangeMax := Value;
    Exit;
  end;

  LNewVal := System.Math.Max(SnapValue(Value), FRangeMin);
  if Abs(FRangeMax - LNewVal) > EPSILON then
  begin
    FRangeMax := LNewVal;
    Invalidate;
    DoChange;
    DoRangeChange;
  end;
end;

procedure TFluiSlider.SetStep(const Value: Double);
var
  LClamped: Double;
begin
  LClamped := System.Math.Max(0.001, Value);
  if Abs(FStep - LClamped) > EPSILON then
  begin
    FStep := LClamped;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetSnapToStep(const Value: Boolean);
begin
  if FSnapToStep <> Value then
    FSnapToStep := Value;
end;

procedure TFluiSlider.SetTrackHeight(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := EnsureRange(Value, 2, 24);
  if FTrackHeight <> LClamped then
  begin
    FTrackHeight := LClamped;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetThumbSize(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := EnsureRange(Value, 10, 36);
  if FThumbSize <> LClamped then
  begin
    FThumbSize := LClamped;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetThumbShape(const Value: TFluiSliderThumbShape);
begin
  if FThumbShape <> Value then
  begin
    FThumbShape := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetTrackColor(const Value: TColor);
begin
  if FTrackColor <> Value then
  begin
    FTrackColor := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetFillColor(const Value: TColor);
begin
  if FFillColor <> Value then
  begin
    FFillColor := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetFillColorEnd(const Value: TColor);
begin
  if FFillColorEnd <> Value then
  begin
    FFillColorEnd := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetUseGradient(const Value: Boolean);
begin
  if FUseGradient <> Value then
  begin
    FUseGradient := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetThumbColor(const Value: TColor);
begin
  if FThumbColor <> Value then
  begin
    FThumbColor := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetThumbBorderColor(const Value: TColor);
begin
  if FThumbBorderColor <> Value then
  begin
    FThumbBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetThumbBorderWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 0.0, 6.0);
  if Abs(FThumbBorderWidth - LClamped) > 0.001 then
  begin
    FThumbBorderWidth := LClamped;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetFocusRingColor(const Value: TColor);
begin
  if FFocusRingColor <> Value then
  begin
    FFocusRingColor := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetShowFocusRing(const Value: Boolean);
begin
  if FShowFocusRing <> Value then
  begin
    FShowFocusRing := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetShowThumbShadow(const Value: Boolean);
begin
  if FShowThumbShadow <> Value then
  begin
    FShowThumbShadow := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetShowTicks(const Value: Boolean);
begin
  if FShowTicks <> Value then
  begin
    FShowTicks := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetTickInterval(const Value: Double);
var
  LClamped: Double;
begin
  LClamped := System.Math.Max(0.1, Value);
  if Abs(FTickInterval - LClamped) > EPSILON then
  begin
    FTickInterval := LClamped;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetShowTickLabels(const Value: Boolean);
begin
  if FShowTickLabels <> Value then
  begin
    FShowTickLabels := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetShowMinMaxLabels(const Value: Boolean);
begin
  if FShowMinMaxLabels <> Value then
  begin
    FShowMinMaxLabels := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetTitle(const Value: string);
begin
  if FTitle <> Value then
  begin
    FTitle := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetValuePrefix(const Value: string);
begin
  if FValuePrefix <> Value then
  begin
    FValuePrefix := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetValueSuffix(const Value: string);
begin
  if FValueSuffix <> Value then
  begin
    FValueSuffix := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetDecimalPlaces(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := EnsureRange(Value, 0, 4);
  if FDecimalPlaces <> LClamped then
  begin
    FDecimalPlaces := LClamped;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetShowHeaderValue(const Value: Boolean);
begin
  if FShowHeaderValue <> Value then
  begin
    FShowHeaderValue := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetTooltipMode(const Value: TFluiSliderTooltipMode);
begin
  if FTooltipMode <> Value then
  begin
    FTooltipMode := Value;
    Invalidate;
  end;
end;

procedure TFluiSlider.SetLabelFont(const Value: TFont);
begin
  FLabelFont.Assign(Value);
end;

procedure TFluiSlider.LabelFontChanged(Sender: TObject);
begin
  Invalidate;
end;

procedure TFluiSlider.GetThumbDimensions(out AWidth, AHeight: Single);
begin
  case FThumbShape of
    stsPill:
      if FOrientation = sloHorizontal then
      begin
        AWidth := System.Math.Max(8.0, FThumbSize * 0.64);
        AHeight := System.Math.Max(14.0, FThumbSize * 1.18);
      end
      else
      begin
        AWidth := System.Math.Max(14.0, FThumbSize * 1.18);
        AHeight := System.Math.Max(8.0, FThumbSize * 0.64);
      end;
  else
    begin
      AWidth := FThumbSize;
      AHeight := FThumbSize;
    end;
  end;
end;

procedure TFluiSlider.GetTrackRect(out ATrackRect: TGPRectF);
var
  LThumbW, LThumbH: Single;
  LPadX: Single;
  LHeaderH: Single;
  LTooltipRoom: Single;
  LBottomH: Single;
  LTrackBlockH: Single;
  LTotalH: Single;
  LStartY: Single;
  LCenterY: Single;
  LTopH: Single;
  LFooterH: Single;
  LPadY: Single;
  LCenterX: Single;
  LAvailH: Single;
begin
  GetThumbDimensions(LThumbW, LThumbH);

  if FOrientation = sloHorizontal then
  begin
    LPadX := System.Math.Max(LThumbW * 0.5 + 6.0, 14.0);
    if (FTitle <> '') or FShowHeaderValue then
      LHeaderH := 20.0
    else
      LHeaderH := 0.0;

    if FTooltipMode = stmAlways then
      LTooltipRoom := 24.0
    else if (FTooltipMode = stmOnHoverDrag) and (ClientHeight >= 76) then
      LTooltipRoom := 22.0
    else
      LTooltipRoom := 0.0;

    if FShowTickLabels or FShowMinMaxLabels then
      LBottomH := 18.0
    else if FShowTicks then
      LBottomH := 8.0
    else
      LBottomH := 0.0;

    LTrackBlockH := System.Math.Max(LThumbH + 6.0, FTrackHeight + 6.0);
    LTotalH := LHeaderH + LTooltipRoom + LTrackBlockH + LBottomH;
    LStartY := System.Math.Max(2.0, (ClientHeight - LTotalH) * 0.5);
    LCenterY := LStartY + LHeaderH + LTooltipRoom + LTrackBlockH * 0.5;

    ATrackRect := MakeRect(
      LPadX,
      LCenterY - FTrackHeight * 0.5,
      System.Math.Max(20.0, ClientWidth - LPadX * 2.0),
      FTrackHeight
    );
  end
  else
  begin
    if FShowHeaderValue then
      LTopH := 20.0
    else
      LTopH := 4.0;

    if FTitle <> '' then
      LFooterH := 20.0
    else
      LFooterH := 4.0;

    LPadY := System.Math.Max(LThumbH * 0.5 + 6.0, 12.0);
    LAvailH := System.Math.Max(24.0, ClientHeight - LTopH - LFooterH - LPadY * 2.0);

    if (FShowTickLabels or FShowMinMaxLabels) and (ClientWidth >= 72) and (ClientWidth < 96) then
      LCenterX := ClientWidth * 0.40
    else
      LCenterX := ClientWidth * 0.5;

    ATrackRect := MakeRect(
      LCenterX - FTrackHeight * 0.5,
      LTopH + LPadY,
      FTrackHeight,
      LAvailH
    );
  end;
end;

function TFluiSlider.GetThumbCenter(const AVal: Double;
  const ATrackRect: TGPRectF): TGPPointF;
var
  LRatio: Single;
begin
  LRatio := ValueToRatio(AVal);
  if FOrientation = sloHorizontal then
  begin
    Result.X := ATrackRect.X + ATrackRect.Width * LRatio;
    Result.Y := ATrackRect.Y + ATrackRect.Height * 0.5;
  end
  else
  begin
    Result.X := ATrackRect.X + ATrackRect.Width * 0.5;
    Result.Y := ATrackRect.Y + ATrackRect.Height * (1.0 - LRatio);
  end;
end;

function TFluiSlider.GetThumbRect(const ACenter: TGPPointF;
  AExtraSize: Single): TGPRectF;
var
  LW, LH: Single;
begin
  GetThumbDimensions(LW, LH);
  LW := LW + AExtraSize;
  LH := LH + AExtraSize;
  Result := MakeRect(ACenter.X - LW * 0.5, ACenter.Y - LH * 0.5, LW, LH);
end;

function TFluiSlider.HitTestThumb(AX, AY: Integer): Integer;
var
  LTrackRect: TGPRectF;
  LC1, LC2: TGPPointF;
  LR1, LR2: TGPRectF;
  LHit1, LHit2: Boolean;
begin
  Result := -1;
  GetTrackRect(LTrackRect);

  if FMode = slmSingle then
  begin
    LC1 := GetThumbCenter(FValue, LTrackRect);
    LR1 := GetThumbRect(LC1, 8.0);
    if (AX >= LR1.X) and (AX <= LR1.X + LR1.Width) and
       (AY >= LR1.Y) and (AY <= LR1.Y + LR1.Height) then
      Result := 0;
  end
  else
  begin
    LC1 := GetThumbCenter(FRangeMin, LTrackRect);
    LC2 := GetThumbCenter(FRangeMax, LTrackRect);
    LR1 := GetThumbRect(LC1, 8.0);
    LR2 := GetThumbRect(LC2, 8.0);

    LHit1 := (AX >= LR1.X) and (AX <= LR1.X + LR1.Width) and
             (AY >= LR1.Y) and (AY <= LR1.Y + LR1.Height);
    LHit2 := (AX >= LR2.X) and (AX <= LR2.X + LR2.Width) and
             (AY >= LR2.Y) and (AY <= LR2.Y + LR2.Height);

    if LHit1 and LHit2 then
      Result := FActiveThumb
    else if LHit2 then
      Result := 1
    else if LHit1 then
      Result := 0;
  end;
end;

function TFluiSlider.PointToValue(AX, AY: Integer): Double;
var
  LTrackRect: TGPRectF;
  LRatio: Single;
begin
  GetTrackRect(LTrackRect);
  if FOrientation = sloHorizontal then
  begin
    if LTrackRect.Width <= 1.0 then
      LRatio := 0.0
    else
      LRatio := (AX - LTrackRect.X) / LTrackRect.Width;
  end
  else
  begin
    if LTrackRect.Height <= 1.0 then
      LRatio := 0.0
    else
      LRatio := 1.0 - ((AY - LTrackRect.Y) / LTrackRect.Height);
  end;

  Result := SnapValue(RatioToValue(LRatio));
end;

procedure TFluiSlider.ApplyThumbValue(AThumbIdx: Integer; const AVal: Double;
  AFireEvents: Boolean);
var
  LNewVal: Double;
  LChanged: Boolean;
begin
  LNewVal := SnapValue(AVal);
  LChanged := False;

  if FMode = slmSingle then
  begin
    if Abs(FValue - LNewVal) > EPSILON then
    begin
      FValue := LNewVal;
      LChanged := True;
    end;
  end
  else
  begin
    if AThumbIdx = 0 then
    begin
      LNewVal := System.Math.Min(LNewVal, FRangeMax);
      if Abs(FRangeMin - LNewVal) > EPSILON then
      begin
        FRangeMin := LNewVal;
        LChanged := True;
      end;
    end
    else
    begin
      LNewVal := System.Math.Max(LNewVal, FRangeMin);
      if Abs(FRangeMax - LNewVal) > EPSILON then
      begin
        FRangeMax := LNewVal;
        LChanged := True;
      end;
    end;
  end;

  if LChanged then
  begin
    Invalidate;
    if AFireEvents then
    begin
      DoChange;
      if FMode = slmRange then
        DoRangeChange;
    end;
  end;
end;

procedure TFluiSlider.AdjustActiveThumbBy(const ADelta: Double);
begin
  if not Enabled then
    Exit;

  if FMode = slmSingle then
    ApplyThumbValue(0, FValue + ADelta, True)
  else if FActiveThumb = 0 then
    ApplyThumbValue(0, FRangeMin + ADelta, True)
  else
    ApplyThumbValue(1, FRangeMax + ADelta, True);
end;

function TFluiSlider.ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
var
  LRGB: COLORREF;
begin
  LRGB := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LRGB), GetGValue(LRGB), GetBValue(LRGB));
end;

function TFluiSlider.CreateRoundedRectPath(const ARect: TGPRectF;
  ARadius: Single): TGPGraphicsPath;
var
  LRadius: Single;
  LDiam: Single;
  LRight: Single;
  LBottom: Single;
begin
  Result := TGPGraphicsPath.Create;
  if (ARect.Width <= 0.1) or (ARect.Height <= 0.1) then
    Exit;

  LRadius := System.Math.Max(0.0, System.Math.Min(ARadius, System.Math.Min(ARect.Width, ARect.Height) * 0.5));
  if LRadius <= 0.5 then
  begin
    Result.AddRectangle(ARect);
    Exit;
  end;

  LDiam := LRadius * 2.0;
  LRight := ARect.X + ARect.Width;
  LBottom := ARect.Y + ARect.Height;

  Result.AddArc(ARect.X, ARect.Y, LDiam, LDiam, 180.0, 90.0);
  Result.AddArc(LRight - LDiam, ARect.Y, LDiam, LDiam, 270.0, 90.0);
  Result.AddArc(LRight - LDiam, LBottom - LDiam, LDiam, LDiam, 0.0, 90.0);
  Result.AddArc(ARect.X, LBottom - LDiam, LDiam, LDiam, 90.0, 90.0);
  Result.CloseFigure;
end;

function TFluiSlider.CreateThumbPath(const ARect: TGPRectF): TGPGraphicsPath;
begin
  case FThumbShape of
    stsCircle:
      begin
        Result := TGPGraphicsPath.Create;
        Result.AddEllipse(ARect);
      end;
    stsRoundedSquare:
      Result := CreateRoundedRectPath(ARect, System.Math.Min(ARect.Width, ARect.Height) * 0.28);
    stsPill:
      Result := CreateRoundedRectPath(ARect, System.Math.Min(ARect.Width, ARect.Height) * 0.5);
  else
    begin
      Result := TGPGraphicsPath.Create;
      Result.AddEllipse(ARect);
    end;
  end;
end;

function TFluiSlider.CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
begin
  Result := TGPFontFamily.Create(AFontName);
  if Result.GetLastStatus <> Ok then
  begin
    Result.Free;
    Result := TGPFontFamily.Create('Segoe UI');
    if Result.GetLastStatus <> Ok then
    begin
      Result.Free;
      Result := TGPFontFamily.GenericSansSerif.Clone;
    end;
  end;
end;

function TFluiSlider.GetGDIPlusFontStyle(AStyle: TFontStyles): Integer;
begin
  Result := FontStyleRegular;
  if fsBold in AStyle then
    Result := Result or FontStyleBold;
  if fsItalic in AStyle then
    Result := Result or FontStyleItalic;
  if fsUnderline in AStyle then
    Result := Result or FontStyleUnderline;
  if fsStrikeOut in AStyle then
    Result := Result or FontStyleStrikeout;
end;

procedure TFluiSlider.DrawTextGP(AGraphics: TGPGraphics; const AText: string;
  AFont: TFont; const ARect: TGPRectF; AHAlign, AVAlign: TStringAlignment;
  AColorOverride: TColor; AUseColorOverride: Boolean; AOpacity: Single;
  AFontSizeOverride: Single);
var
  LFamily: TGPFontFamily;
  LGPFont: TGPFont;
  LFormat: TGPStringFormat;
  LBrush: TGPSolidBrush;
  LColor: TColor;
  LSize: Single;
begin
  if (AText = '') or (ARect.Width <= 1.0) or (ARect.Height <= 1.0) then
    Exit;

  if AUseColorOverride then
    LColor := AColorOverride
  else
    LColor := AFont.Color;

  if AFontSizeOverride > 0.0 then
    LSize := AFontSizeOverride
  else
    LSize := System.Math.Max(6.0, Abs(AFont.Size));

  LFamily := CreateFontFamilySafe(AFont.Name);
  try
    LGPFont := TGPFont.Create(LFamily, LSize, GetGDIPlusFontStyle(AFont.Style), UnitPoint);
    try
      LFormat := TGPStringFormat.Create;
      try
        LFormat.SetAlignment(AHAlign);
        LFormat.SetLineAlignment(AVAlign);
        LFormat.SetTrimming(StringTrimmingEllipsisCharacter);
        LFormat.SetFormatFlags(StringFormatFlagsNoWrap);

        LBrush := TGPSolidBrush.Create(ColorToGDIP(LColor, ClampByte(Round(255.0 * AOpacity))));
        try
          AGraphics.DrawString(AText, -1, LGPFont, ARect, LFormat, LBrush);
        finally
          LBrush.Free;
        end;
      finally
        LFormat.Free;
      end;
    finally
      LGPFont.Free;
    end;
  finally
    LFamily.Free;
  end;
end;

function TFluiSlider.MeasureTextWidthGP(AGraphics: TGPGraphics;
  const AText: string; AFont: TFont; AFontSizeOverride: Single): Single;
var
  LFamily: TGPFontFamily;
  LGPFont: TGPFont;
  LFormat: TGPStringFormat;
  LBounds: TGPRectF;
  LSize: Single;
begin
  Result := 0.0;
  if AText = '' then
    Exit;

  if AFontSizeOverride > 0.0 then
    LSize := AFontSizeOverride
  else
    LSize := System.Math.Max(6.0, Abs(AFont.Size));

  LFamily := CreateFontFamilySafe(AFont.Name);
  try
    LGPFont := TGPFont.Create(LFamily, LSize, GetGDIPlusFontStyle(AFont.Style), UnitPoint);
    try
      LFormat := TGPStringFormat.Create;
      try
        LFormat.SetFormatFlags(StringFormatFlagsNoWrap);
        AGraphics.MeasureString(AText, -1, LGPFont, MakeRect(0.0, 0.0, 600.0, 60.0), LFormat, LBounds);
        Result := LBounds.Width;
      finally
        LFormat.Free;
      end;
    finally
      LGPFont.Free;
    end;
  finally
    LFamily.Free;
  end;
end;

procedure TFluiSlider.DrawTicksAndLabels(AGraphics: TGPGraphics;
  const ATrackRect: TGPRectF; AOpacity: Single);
var
  LThumbW, LThumbH: Single;
  LPen: TGPPen;
  LVal: Double;
  LInterval: Double;
  LRatio: Single;
  LPtX, LPtY: Single;
  LTickTopY: Single;
  LLabelY: Single;
  LCount: Integer;
  LStepCount: Integer;
  LText: string;
  LRect: TGPRectF;
begin
  if (not FShowTicks) and (not FShowTickLabels) and (not FShowMinMaxLabels) then
    Exit;

  GetThumbDimensions(LThumbW, LThumbH);
  LInterval := System.Math.Max(0.1, FTickInterval);
  LStepCount := Trunc((FMax - FMin) / LInterval + 0.0001);
  if LStepCount > 50 then
  begin
    LInterval := (FMax - FMin) / 10.0;
    LStepCount := 10;
  end;

  if FOrientation = sloHorizontal then
  begin
    LTickTopY := ATrackRect.Y + ATrackRect.Height * 0.5 + System.Math.Max(LThumbH * 0.5, FTrackHeight * 0.5) + 2.0;
    LLabelY := LTickTopY + 5.0;

    if FShowTicks and (LStepCount >= 1) then
    begin
      LPen := TGPPen.Create(ColorToGDIP(FLUI_ZINC_300, ClampByte(Round(235.0 * AOpacity))), 1.2);
      try
        LPen.SetStartCap(LineCapRound);
        LPen.SetEndCap(LineCapRound);
        for LCount := 0 to LStepCount do
        begin
          LVal := FMin + LCount * LInterval;
          if LVal > FMax + EPSILON then
            Break;
          LRatio := ValueToRatio(LVal);
          LPtX := ATrackRect.X + ATrackRect.Width * LRatio;
          AGraphics.DrawLine(LPen, LPtX, LTickTopY, LPtX, LTickTopY + 4.5);
        end;
      finally
        LPen.Free;
      end;
    end;

    if FShowTickLabels and (LStepCount >= 1) then
    begin
      for LCount := 0 to LStepCount do
      begin
        LVal := FMin + LCount * LInterval;
        if LVal > FMax + EPSILON then
          Break;
        LRatio := ValueToRatio(LVal);
        LPtX := ATrackRect.X + ATrackRect.Width * LRatio;
        LText := FormatValue(LVal);
        LRect := MakeRect(LPtX - 28.0, LLabelY, 56.0, 14.0);
        if LCount = 0 then
        begin
          LRect.X := System.Math.Max(2.0, ATrackRect.X - 6.0);
          DrawTextGP(AGraphics, LText, FLabelFont, LRect,
            StringAlignmentNear, StringAlignmentNear, clNone, False, AOpacity, 7.5);
        end
        else if LCount = LStepCount then
        begin
          LRect.X := System.Math.Min(ClientWidth - 58.0, ATrackRect.X + ATrackRect.Width - 50.0);
          DrawTextGP(AGraphics, LText, FLabelFont, LRect,
            StringAlignmentFar, StringAlignmentNear, clNone, False, AOpacity, 7.5);
        end
        else
        begin
          DrawTextGP(AGraphics, LText, FLabelFont, LRect,
            StringAlignmentCenter, StringAlignmentNear, clNone, False, AOpacity, 7.5);
        end;
      end;
    end
    else if FShowMinMaxLabels then
    begin
      DrawTextGP(AGraphics, FormatValue(FMin), FLabelFont,
        MakeRect(System.Math.Max(2.0, ATrackRect.X - 6.0), LTickTopY + 2.0, 90.0, 15.0),
        StringAlignmentNear, StringAlignmentNear, clNone, False, AOpacity, 7.5);
      DrawTextGP(AGraphics, FormatValue(FMax), FLabelFont,
        MakeRect(ATrackRect.X + ATrackRect.Width - 84.0, LTickTopY + 2.0, 90.0, 15.0),
        StringAlignmentFar, StringAlignmentNear, clNone, False, AOpacity, 7.5);
    end;
  end
  else
  begin
    LPtX := ATrackRect.X + ATrackRect.Width * 0.5 + System.Math.Max(LThumbW * 0.5, FTrackHeight * 0.5) + 3.0;

    if FShowTicks and (LStepCount >= 1) then
    begin
      LPen := TGPPen.Create(ColorToGDIP(FLUI_ZINC_300, ClampByte(Round(235.0 * AOpacity))), 1.2);
      try
        LPen.SetStartCap(LineCapRound);
        LPen.SetEndCap(LineCapRound);
        for LCount := 0 to LStepCount do
        begin
          LVal := FMin + LCount * LInterval;
          if LVal > FMax + EPSILON then
            Break;
          LRatio := ValueToRatio(LVal);
          LPtY := ATrackRect.Y + ATrackRect.Height * (1.0 - LRatio);
          AGraphics.DrawLine(LPen, LPtX, LPtY, LPtX + 4.5, LPtY);
        end;
      finally
        LPen.Free;
      end;
    end;

    if FShowTickLabels and (LStepCount >= 1) then
    begin
      for LCount := 0 to LStepCount do
      begin
        LVal := FMin + LCount * LInterval;
        if LVal > FMax + EPSILON then
          Break;
        LRatio := ValueToRatio(LVal);
        LPtY := ATrackRect.Y + ATrackRect.Height * (1.0 - LRatio);
        LText := FormatValue(LVal);
        DrawTextGP(AGraphics, LText, FLabelFont,
          MakeRect(LPtX + 6.0, LPtY - 7.0, System.Math.Max(20.0, ClientWidth - LPtX - 8.0), 14.0),
          StringAlignmentNear, StringAlignmentCenter, clNone, False, AOpacity, 7.5);
      end;
    end
    else if FShowMinMaxLabels then
    begin
      DrawTextGP(AGraphics, FormatValue(FMax), FLabelFont,
        MakeRect(LPtX + 4.0, ATrackRect.Y - 7.0, System.Math.Max(20.0, ClientWidth - LPtX - 6.0), 14.0),
        StringAlignmentNear, StringAlignmentCenter, clNone, False, AOpacity, 7.5);
      DrawTextGP(AGraphics, FormatValue(FMin), FLabelFont,
        MakeRect(LPtX + 4.0, ATrackRect.Y + ATrackRect.Height - 7.0, System.Math.Max(20.0, ClientWidth - LPtX - 6.0), 14.0),
        StringAlignmentNear, StringAlignmentCenter, clNone, False, AOpacity, 7.5);
    end;
  end;
end;

procedure TFluiSlider.DrawThumb(AGraphics: TGPGraphics;
  const ACenter: TGPPointF; AThumbIdx: Integer; AOpacity: Single);
var
  LIsHovered: Boolean;
  LIsDragging: Boolean;
  LIsFocused: Boolean;
  LExtra: Single;
  LRect: TGPRectF;
  LShadowRect: TGPRectF;
  LRingRect: TGPRectF;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LAlpha: Byte;
  LRingAlpha: Byte;
begin
  LIsHovered := Enabled and (FHoveredThumb = AThumbIdx);
  LIsDragging := Enabled and (FDraggingThumb = AThumbIdx);
  LIsFocused := Enabled and Focused and ((FMode = slmSingle) or (FActiveThumb = AThumbIdx));
  LAlpha := ClampByte(Round(255.0 * AOpacity));

  if LIsDragging then
    LExtra := 2.0
  else if LIsHovered then
    LExtra := 1.0
  else
    LExtra := 0.0;

  LRect := GetThumbRect(ACenter, LExtra);

  // Focus / hover halo ring
  if FShowFocusRing and (LIsFocused or LIsDragging or LIsHovered) then
  begin
    if LIsDragging or LIsFocused then
      LRingAlpha := ClampByte(Round(72.0 * AOpacity))
    else
      LRingAlpha := ClampByte(Round(44.0 * AOpacity));

    LRingRect := MakeRect(LRect.X - 4.0, LRect.Y - 4.0, LRect.Width + 8.0, LRect.Height + 8.0);
    LPath := CreateThumbPath(LRingRect);
    try
      LBrush := TGPSolidBrush.Create(ColorToGDIP(FFocusRingColor, LRingAlpha));
      try
        AGraphics.FillPath(LBrush, LPath);
      finally
        LBrush.Free;
      end;
    finally
      LPath.Free;
    end;
  end;

  // Elevation shadow
  if FShowThumbShadow then
  begin
    LShadowRect := MakeRect(LRect.X - 0.5, LRect.Y + 1.5, LRect.Width + 1.0, LRect.Height + 1.0);
    LPath := CreateThumbPath(LShadowRect);
    try
      LBrush := TGPSolidBrush.Create(MakeColor(ClampByte(Round(36.0 * AOpacity)), 15, 23, 42));
      try
        AGraphics.FillPath(LBrush, LPath);
      finally
        LBrush.Free;
      end;
    finally
      LPath.Free;
    end;
  end;

  // Thumb body + border
  LPath := CreateThumbPath(LRect);
  try
    LBrush := TGPSolidBrush.Create(ColorToGDIP(FThumbColor, LAlpha));
    try
      AGraphics.FillPath(LBrush, LPath);
    finally
      LBrush.Free;
    end;

    if FThumbBorderWidth > 0.1 then
    begin
      LPen := TGPPen.Create(ColorToGDIP(FThumbBorderColor, LAlpha), FThumbBorderWidth);
      try
        AGraphics.DrawPath(LPen, LPath);
      finally
        LPen.Free;
      end;
    end;
  finally
    LPath.Free;
  end;
end;

procedure TFluiSlider.DrawTooltip(AGraphics: TGPGraphics;
  const ACenter: TGPPointF; const AText: string; AOffsetShift: Single;
  AOpacity: Single);
var
  LThumbW, LThumbH: Single;
  LTextW: Single;
  LPillW: Single;
  LPillH: Single;
  LPillX: Single;
  LPillY: Single;
  LPillRect: TGPRectF;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LTri: array[0..2] of TGPPointF;
  LPointerX: Single;
  LAlpha: Byte;
begin
  if AText = '' then
    Exit;

  GetThumbDimensions(LThumbW, LThumbH);
  LTextW := MeasureTextWidthGP(AGraphics, AText, Font, 8.0);
  LPillW := System.Math.Max(28.0, LTextW + 14.0);
  LPillH := 20.0;
  LAlpha := ClampByte(Round(244.0 * AOpacity));

  if FOrientation = sloHorizontal then
  begin
    LPillX := ACenter.X - LPillW * 0.5 + AOffsetShift;
    LPillX := EnsureRange(LPillX, 2.0, System.Math.Max(2.0, ClientWidth - LPillW - 2.0));
    LPillY := System.Math.Max(2.0, ACenter.Y - LThumbH * 0.5 - LPillH - 7.0);
    LPointerX := EnsureRange(ACenter.X, LPillX + 6.0, LPillX + LPillW - 6.0);

    LPillRect := MakeRect(LPillX, LPillY, LPillW, LPillH);

    LPath := CreateRoundedRectPath(LPillRect, 5.5);
    try
      LBrush := TGPSolidBrush.Create(ColorToGDIP(FLUI_ZINC_900, LAlpha));
      try
        AGraphics.FillPath(LBrush, LPath);

        // Downward pointer triangle
        LTri[0] := MakePoint(LPointerX - 4.0, LPillY + LPillH - 0.5);
        LTri[1] := MakePoint(LPointerX + 4.0, LPillY + LPillH - 0.5);
        LTri[2] := MakePoint(LPointerX, LPillY + LPillH + 4.0);
        AGraphics.FillPolygon(LBrush, PGPPointF(@LTri[0]), 3);
      finally
        LBrush.Free;
      end;
    finally
      LPath.Free;
    end;

    DrawTextGP(AGraphics, AText, Font, LPillRect,
      StringAlignmentCenter, StringAlignmentCenter, clWhite, True, AOpacity, 8.0);
  end
  else
  begin
    // Vertical: bubble to right if space, else above thumb
    if (ACenter.X + LThumbW * 0.5 + 8.0 + LPillW) <= (ClientWidth - 2.0) then
    begin
      LPillX := ACenter.X + LThumbW * 0.5 + 7.0;
      LPillY := EnsureRange(ACenter.Y - LPillH * 0.5 + AOffsetShift, 2.0,
        System.Math.Max(2.0, ClientHeight - LPillH - 2.0));
      LPillRect := MakeRect(LPillX, LPillY, LPillW, LPillH);

      LPath := CreateRoundedRectPath(LPillRect, 5.5);
      try
        LBrush := TGPSolidBrush.Create(ColorToGDIP(FLUI_ZINC_900, LAlpha));
        try
          AGraphics.FillPath(LBrush, LPath);
          LTri[0] := MakePoint(LPillX + 0.5, EnsureRange(ACenter.Y, LPillY + 5.0, LPillY + LPillH - 5.0) - 4.0);
          LTri[1] := MakePoint(LPillX + 0.5, EnsureRange(ACenter.Y, LPillY + 5.0, LPillY + LPillH - 5.0) + 4.0);
          LTri[2] := MakePoint(LPillX - 4.0, EnsureRange(ACenter.Y, LPillY + 5.0, LPillY + LPillH - 5.0));
          AGraphics.FillPolygon(LBrush, PGPPointF(@LTri[0]), 3);
        finally
          LBrush.Free;
        end;
      finally
        LPath.Free;
      end;
    end
    else
    begin
      LPillX := EnsureRange(ACenter.X - LPillW * 0.5, 2.0,
        System.Math.Max(2.0, ClientWidth - LPillW - 2.0));
      LPillY := System.Math.Max(2.0, ACenter.Y - LThumbH * 0.5 - LPillH - 6.0);
      LPillRect := MakeRect(LPillX, LPillY, LPillW, LPillH);

      LPath := CreateRoundedRectPath(LPillRect, 5.5);
      try
        LBrush := TGPSolidBrush.Create(ColorToGDIP(FLUI_ZINC_900, LAlpha));
        try
          AGraphics.FillPath(LBrush, LPath);
        finally
          LBrush.Free;
        end;
      finally
        LPath.Free;
      end;
    end;

    DrawTextGP(AGraphics, AText, Font, LPillRect,
      StringAlignmentCenter, StringAlignmentCenter, clWhite, True, AOpacity, 8.0);
  end;
end;

procedure TFluiSlider.DrawHorizontal(AGraphics: TGPGraphics; AOpacity: Single);
var
  LTrackRect: TGPRectF;
  LFillRect: TGPRectF;
  LTrackPath: TGPGraphicsPath;
  LFillPath: TGPGraphicsPath;
  LTrackBrush: TGPSolidBrush;
  LFillSolid: TGPSolidBrush;
  LFillGrad: TGPLinearGradientBrush;
  LRadius: Single;
  LAlpha: Byte;
  LC1, LC2: TGPPointF;
  LHeaderValText: string;
  LHeaderY: Single;
  LShowTip0, LShowTip1: Boolean;
  LShift0, LShift1: Single;
  LDist: Single;
begin
  GetTrackRect(LTrackRect);
  LRadius := LTrackRect.Height * 0.5;
  LAlpha := ClampByte(Round(255.0 * AOpacity));

  // Header row (Title + Value)
  if (FTitle <> '') or FShowHeaderValue then
  begin
    LHeaderY := 2.0;
    if FTitle <> '' then
      DrawTextGP(AGraphics, FTitle, Font,
        MakeRect(2.0, LHeaderY, System.Math.Max(20.0, ClientWidth - 110.0), 18.0),
        StringAlignmentNear, StringAlignmentCenter, clNone, False, AOpacity);

    if FShowHeaderValue then
    begin
      if FMode = slmSingle then
        LHeaderValText := FormatValue(FValue)
      else
        LHeaderValText := FormatValue(FRangeMin) + ' – ' + FormatValue(FRangeMax);

      DrawTextGP(AGraphics, LHeaderValText, Font,
        MakeRect(ClientWidth - 160.0, LHeaderY, 158.0, 18.0),
        StringAlignmentFar, StringAlignmentCenter, FLUI_ZINC_700, True, AOpacity);
    end;
  end;

  // Track background
  LTrackPath := CreateRoundedRectPath(LTrackRect, LRadius);
  try
    LTrackBrush := TGPSolidBrush.Create(ColorToGDIP(FTrackColor, LAlpha));
    try
      AGraphics.FillPath(LTrackBrush, LTrackPath);
    finally
      LTrackBrush.Free;
    end;
  finally
    LTrackPath.Free;
  end;

  // Active fill segment
  if FMode = slmSingle then
  begin
    LC1 := GetThumbCenter(FValue, LTrackRect);
    LFillRect := MakeRect(LTrackRect.X, LTrackRect.Y,
      System.Math.Max(0.0, LC1.X - LTrackRect.X), LTrackRect.Height);
  end
  else
  begin
    LC1 := GetThumbCenter(FRangeMin, LTrackRect);
    LC2 := GetThumbCenter(FRangeMax, LTrackRect);
    LFillRect := MakeRect(LC1.X, LTrackRect.Y,
      System.Math.Max(0.0, LC2.X - LC1.X), LTrackRect.Height);
  end;

  if LFillRect.Width > 0.5 then
  begin
    LFillPath := CreateRoundedRectPath(LFillRect, LRadius);
    try
      if FUseGradient then
      begin
        LFillGrad := TGPLinearGradientBrush.Create(
          LTrackRect,
          ColorToGDIP(FFillColor, LAlpha),
          ColorToGDIP(FFillColorEnd, LAlpha),
          0.0,
          False
        );
        try
          AGraphics.FillPath(LFillGrad, LFillPath);
        finally
          LFillGrad.Free;
        end;
      end
      else
      begin
        LFillSolid := TGPSolidBrush.Create(ColorToGDIP(FFillColor, LAlpha));
        try
          AGraphics.FillPath(LFillSolid, LFillPath);
        finally
          LFillSolid.Free;
        end;
      end;
    finally
      LFillPath.Free;
    end;
  end;

  // Ticks and labels
  DrawTicksAndLabels(AGraphics, LTrackRect, AOpacity);

  // Thumbs (active thumb drawn on top in range mode)
  if FMode = slmSingle then
  begin
    DrawThumb(AGraphics, LC1, 0, AOpacity);
  end
  else
  begin
    if FActiveThumb = 0 then
    begin
      DrawThumb(AGraphics, LC2, 1, AOpacity);
      DrawThumb(AGraphics, LC1, 0, AOpacity);
    end
    else
    begin
      DrawThumb(AGraphics, LC1, 0, AOpacity);
      DrawThumb(AGraphics, LC2, 1, AOpacity);
    end;
  end;

  // Floating Tooltips
  if FTooltipMode <> stmNever then
  begin
    if FMode = slmSingle then
    begin
      LShowTip0 := (FTooltipMode = stmAlways) or
                   (Enabled and ((FHoveredThumb = 0) or (FDraggingThumb = 0)));
      if LShowTip0 then
        DrawTooltip(AGraphics, LC1, FormatValue(FValue), 0.0, AOpacity);
    end
    else
    begin
      LShowTip0 := (FTooltipMode = stmAlways) or
                   (Enabled and ((FHoveredThumb = 0) or (FDraggingThumb = 0)));
      LShowTip1 := (FTooltipMode = stmAlways) or
                   (Enabled and ((FHoveredThumb = 1) or (FDraggingThumb = 1)));

      LShift0 := 0.0;
      LShift1 := 0.0;
      if LShowTip0 and LShowTip1 then
      begin
        LDist := LC2.X - LC1.X;
        if LDist < 48.0 then
        begin
          LShift0 := -(48.0 - LDist) * 0.5;
          LShift1 := (48.0 - LDist) * 0.5;
        end;
      end;

      if LShowTip0 then
        DrawTooltip(AGraphics, LC1, FormatValue(FRangeMin), LShift0, AOpacity);
      if LShowTip1 then
        DrawTooltip(AGraphics, LC2, FormatValue(FRangeMax), LShift1, AOpacity);
    end;
  end;
end;

procedure TFluiSlider.DrawVertical(AGraphics: TGPGraphics; AOpacity: Single);
var
  LTrackRect: TGPRectF;
  LFillRect: TGPRectF;
  LTrackPath: TGPGraphicsPath;
  LFillPath: TGPGraphicsPath;
  LTrackBrush: TGPSolidBrush;
  LFillSolid: TGPSolidBrush;
  LFillGrad: TGPLinearGradientBrush;
  LRadius: Single;
  LAlpha: Byte;
  LC1, LC2: TGPPointF;
  LValText: string;
  LShowTip0, LShowTip1: Boolean;
begin
  GetTrackRect(LTrackRect);
  LRadius := LTrackRect.Width * 0.5;
  LAlpha := ClampByte(Round(255.0 * AOpacity));

  // Top value readout
  if FShowHeaderValue then
  begin
    if FMode = slmSingle then
      LValText := FormatValue(FValue)
    else
      LValText := FormatValue(FRangeMin) + '–' + FormatValue(FRangeMax);

    DrawTextGP(AGraphics, LValText, Font,
      MakeRect(2.0, 2.0, ClientWidth - 4.0, 18.0),
      StringAlignmentCenter, StringAlignmentCenter, FLUI_ZINC_700, True, AOpacity, 8.5);
  end;

  // Track background
  LTrackPath := CreateRoundedRectPath(LTrackRect, LRadius);
  try
    LTrackBrush := TGPSolidBrush.Create(ColorToGDIP(FTrackColor, LAlpha));
    try
      AGraphics.FillPath(LTrackBrush, LTrackPath);
    finally
      LTrackBrush.Free;
    end;
  finally
    LTrackPath.Free;
  end;

  // Active fill segment (bottom-up for vertical)
  if FMode = slmSingle then
  begin
    LC1 := GetThumbCenter(FValue, LTrackRect);
    LFillRect := MakeRect(
      LTrackRect.X,
      LC1.Y,
      LTrackRect.Width,
      System.Math.Max(0.0, (LTrackRect.Y + LTrackRect.Height) - LC1.Y)
    );
  end
  else
  begin
    LC1 := GetThumbCenter(FRangeMin, LTrackRect);
    LC2 := GetThumbCenter(FRangeMax, LTrackRect);
    LFillRect := MakeRect(
      LTrackRect.X,
      LC2.Y,
      LTrackRect.Width,
      System.Math.Max(0.0, LC1.Y - LC2.Y)
    );
  end;

  if LFillRect.Height > 0.5 then
  begin
    LFillPath := CreateRoundedRectPath(LFillRect, LRadius);
    try
      if FUseGradient then
      begin
        LFillGrad := TGPLinearGradientBrush.Create(
          LTrackRect,
          ColorToGDIP(FFillColorEnd, LAlpha),
          ColorToGDIP(FFillColor, LAlpha),
          90.0,
          False
        );
        try
          AGraphics.FillPath(LFillGrad, LFillPath);
        finally
          LFillGrad.Free;
        end;
      end
      else
      begin
        LFillSolid := TGPSolidBrush.Create(ColorToGDIP(FFillColor, LAlpha));
        try
          AGraphics.FillPath(LFillSolid, LFillPath);
        finally
          LFillSolid.Free;
        end;
      end;
    finally
      LFillPath.Free;
    end;
  end;

  // Ticks and labels
  DrawTicksAndLabels(AGraphics, LTrackRect, AOpacity);

  // Thumbs
  if FMode = slmSingle then
  begin
    DrawThumb(AGraphics, LC1, 0, AOpacity);
  end
  else
  begin
    if FActiveThumb = 0 then
    begin
      DrawThumb(AGraphics, LC2, 1, AOpacity);
      DrawThumb(AGraphics, LC1, 0, AOpacity);
    end
    else
    begin
      DrawThumb(AGraphics, LC1, 0, AOpacity);
      DrawThumb(AGraphics, LC2, 1, AOpacity);
    end;
  end;

  // Bottom title
  if FTitle <> '' then
    DrawTextGP(AGraphics, FTitle, Font,
      MakeRect(2.0, ClientHeight - 20.0, ClientWidth - 4.0, 18.0),
      StringAlignmentCenter, StringAlignmentCenter, clNone, False, AOpacity, 8.5);

  // Floating tooltips
  if FTooltipMode <> stmNever then
  begin
    if FMode = slmSingle then
    begin
      LShowTip0 := (FTooltipMode = stmAlways) or
                   (Enabled and ((FHoveredThumb = 0) or (FDraggingThumb = 0)));
      if LShowTip0 then
        DrawTooltip(AGraphics, LC1, FormatValue(FValue), 0.0, AOpacity);
    end
    else
    begin
      LShowTip0 := (FTooltipMode = stmAlways) or
                   (Enabled and ((FHoveredThumb = 0) or (FDraggingThumb = 0)));
      LShowTip1 := (FTooltipMode = stmAlways) or
                   (Enabled and ((FHoveredThumb = 1) or (FDraggingThumb = 1)));
      if LShowTip0 then
        DrawTooltip(AGraphics, LC1, FormatValue(FRangeMin), 0.0, AOpacity);
      if LShowTip1 then
        DrawTooltip(AGraphics, LC2, FormatValue(FRangeMax), 0.0, AOpacity);
    end;
  end;
end;

procedure TFluiSlider.Paint;
var
  LBuffer: TBitmap;
  LGraphics: TGPGraphics;
  LOpacity: Single;
begin
  if (ClientWidth <= 0) or (ClientHeight <= 0) then
    Exit;

  LBuffer := TBitmap.Create;
  try
    LBuffer.PixelFormat := pf32bit;
    LBuffer.SetSize(ClientWidth, ClientHeight);

    LBuffer.Canvas.Brush.Style := bsSolid;
    LBuffer.Canvas.Brush.Color := Color;
    LBuffer.Canvas.FillRect(ClientRect);

    LGraphics := TGPGraphics.Create(LBuffer.Canvas.Handle);
    try
      LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
      LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);
      LGraphics.SetTextRenderingHint(TextRenderingHintAntiAliasGridFit);

      if Enabled then
        LOpacity := 1.0
      else
        LOpacity := 0.46;

      if FOrientation = sloHorizontal then
        DrawHorizontal(LGraphics, LOpacity)
      else
        DrawVertical(LGraphics, LOpacity);
    finally
      LGraphics.Free;
    end;

    Canvas.Draw(0, 0, LBuffer);
  finally
    LBuffer.Free;
  end;
end;

procedure TFluiSlider.Resize;
begin
  inherited Resize;
  Invalidate;
end;

procedure TFluiSlider.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  LHit: Integer;
  LClickVal: Double;
  LDistMin, LDistMax: Double;
begin
  inherited MouseDown(Button, Shift, X, Y);
  if (Button <> mbLeft) or (not Enabled) then
    Exit;

  if CanFocus then
    SetFocus;

  LHit := HitTestThumb(X, Y);
  LClickVal := PointToValue(X, Y);

  if FMode = slmSingle then
  begin
    FActiveThumb := 0;
    FDraggingThumb := 0;
    MouseCapture := True;
    DoDragStart;
    if LHit < 0 then
      ApplyThumbValue(0, LClickVal, True)
    else
      Invalidate;
  end
  else
  begin
    if LHit >= 0 then
    begin
      FActiveThumb := LHit;
      FDraggingThumb := LHit;
      MouseCapture := True;
      DoDragStart;
      Invalidate;
    end
    else
    begin
      LDistMin := Abs(LClickVal - FRangeMin);
      LDistMax := Abs(LClickVal - FRangeMax);
      if LDistMin < LDistMax then
        FActiveThumb := 0
      else if LDistMax < LDistMin then
        FActiveThumb := 1
      else if LClickVal <= FRangeMin then
        FActiveThumb := 0
      else
        FActiveThumb := 1;

      FDraggingThumb := FActiveThumb;
      MouseCapture := True;
      DoDragStart;
      ApplyThumbValue(FDraggingThumb, LClickVal, True);
    end;
  end;
end;

procedure TFluiSlider.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  LHit: Integer;
  LTrackRect: TGPRectF;
  LOverTrack: Boolean;
begin
  inherited MouseMove(Shift, X, Y);
  if not Enabled then
    Exit;

  if FDraggingThumb >= 0 then
  begin
    ApplyThumbValue(FDraggingThumb, PointToValue(X, Y), True);
    Exit;
  end;

  LHit := HitTestThumb(X, Y);
  GetTrackRect(LTrackRect);
  LOverTrack := (X >= LTrackRect.X - 10.0) and (X <= LTrackRect.X + LTrackRect.Width + 10.0) and
                (Y >= LTrackRect.Y - 10.0) and (Y <= LTrackRect.Y + LTrackRect.Height + 10.0);

  if (LHit <> FHoveredThumb) or (LOverTrack <> FTrackHovered) then
  begin
    FHoveredThumb := LHit;
    FTrackHovered := LOverTrack;
    Invalidate;
  end;
end;

procedure TFluiSlider.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  LWasDragging: Boolean;
begin
  inherited MouseUp(Button, Shift, X, Y);
  if Button <> mbLeft then
    Exit;

  LWasDragging := FDraggingThumb >= 0;
  if LWasDragging then
  begin
    FDraggingThumb := -1;
    if MouseCapture then
      MouseCapture := False;
    FHoveredThumb := HitTestThumb(X, Y);
    Invalidate;
    DoDragEnd;
  end;
end;

function TFluiSlider.DoMouseWheel(Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint): Boolean;
begin
  Result := inherited DoMouseWheel(Shift, WheelDelta, MousePos);
  if Enabled and (WheelDelta <> 0) then
  begin
    if WheelDelta > 0 then
      AdjustActiveThumbBy(FStep)
    else
      AdjustActiveThumbBy(-FStep);
    Result := True;
  end;
end;

procedure TFluiSlider.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if not Enabled then
    Exit;

  case Key of
    VK_LEFT, VK_DOWN:
      begin
        AdjustActiveThumbBy(-FStep);
        Key := 0;
      end;
    VK_RIGHT, VK_UP:
      begin
        AdjustActiveThumbBy(FStep);
        Key := 0;
      end;
    VK_PRIOR:
      begin
        AdjustActiveThumbBy(FStep * 10.0);
        Key := 0;
      end;
    VK_NEXT:
      begin
        AdjustActiveThumbBy(-FStep * 10.0);
        Key := 0;
      end;
    VK_HOME:
      begin
        if (FMode = slmRange) and (FActiveThumb = 1) then
          ApplyThumbValue(1, FRangeMin, True)
        else
          ApplyThumbValue(0, FMin, True);
        Key := 0;
      end;
    VK_END:
      begin
        if (FMode = slmRange) and (FActiveThumb = 0) then
          ApplyThumbValue(0, FRangeMax, True)
        else
          ApplyThumbValue(FActiveThumb, FMax, True);
        Key := 0;
      end;
    VK_SPACE:
      begin
        if FMode = slmRange then
        begin
          FActiveThumb := 1 - FActiveThumb;
          Invalidate;
          Key := 0;
        end;
      end;
  end;
end;

procedure TFluiSlider.CMDialogKey(var Message: TCMDialogKey);
var
  LShiftDown: Boolean;
begin
  if Enabled and Focused and (FMode = slmRange) and (Message.CharCode = VK_TAB) then
  begin
    LShiftDown := (GetKeyState(VK_SHIFT) and $8000) <> 0;
    if (not LShiftDown) and (FActiveThumb = 0) then
    begin
      FActiveThumb := 1;
      Invalidate;
      Message.Result := 1;
      Exit;
    end
    else if LShiftDown and (FActiveThumb = 1) then
    begin
      FActiveThumb := 0;
      Invalidate;
      Message.Result := 1;
      Exit;
    end;
  end;
  inherited;
end;

procedure TFluiSlider.DoEnter;
begin
  inherited DoEnter;
  Invalidate;
end;

procedure TFluiSlider.DoExit;
begin
  inherited DoExit;
  Invalidate;
end;

procedure TFluiSlider.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  if (FHoveredThumb <> -1) or FTrackHovered then
  begin
    FHoveredThumb := -1;
    FTrackHovered := False;
    Invalidate;
  end;
end;

procedure TFluiSlider.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  if not Enabled then
  begin
    FHoveredThumb := -1;
    FDraggingThumb := -1;
    FTrackHovered := False;
  end;
  Invalidate;
end;

procedure TFluiSlider.CMFontChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TFluiSlider.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  Message.Result := DLGC_WANTARROWS;
end;

procedure TFluiSlider.WMSetCursor(var Message: TWMSetCursor);
begin
  if Enabled and ((FHoveredThumb >= 0) or FTrackHovered or (FDraggingThumb >= 0)) then
  begin
    Winapi.Windows.SetCursor(Winapi.Windows.LoadCursor(0, IDC_HAND));
    Message.Result := 1;
  end
  else
    inherited;
end;

procedure TFluiSlider.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiSlider.DoChange;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TFluiSlider.DoRangeChange;
begin
  if Assigned(FOnRangeChange) then
    FOnRangeChange(Self, FRangeMin, FRangeMax);
end;

procedure TFluiSlider.DoDragStart;
begin
  if Assigned(FOnDragStart) then
    FOnDragStart(Self);
end;

procedure TFluiSlider.DoDragEnd;
begin
  if Assigned(FOnDragEnd) then
    FOnDragEnd(Self);
end;

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiSlider]);
end;

end.
