program DemoSlider;

uses
  Vcl.Forms,
  UFormDemo in 'UFormDemo.pas' {FormDemo};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FluiSlider4D - Demonstração Interativa';
  Application.CreateForm(TFormDemo, FormDemo);
  Application.Run;
end.
