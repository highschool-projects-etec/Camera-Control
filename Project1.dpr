program Project1;

uses
  System.StartUpCopy,
  FMX.Forms,
  Unit1 in 'Unit1.pas' {AppCamera};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TAppCamera, AppCamera);
  Application.Run;
end.
