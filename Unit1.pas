unit Unit1;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Media,
  FMX.Objects, FMX.StdCtrls, FMX.Controls.Presentation;

type
  TAppCamera = class(TForm)
    pnControle: TPanel;
    pnImagem: TPanel;
    btnLigar: TButton;
    btnTraseira: TButton;
    btnFrontal: TButton;
    btnDesligar: TButton;
    imgCamera: TImage;
    ccCamera: TCameraComponent;
    procedure ccCameraSampleBufferReady(Sender: TObject;
      const ATime: TMediaTime);
    procedure btnLigarClick(Sender: TObject);
    procedure btnDesligarClick(Sender: TObject);
    procedure btnFrontalClick(Sender: TObject);
    procedure btnTraseiraClick(Sender: TObject);
  private
  procedure pegaImagem;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AppCamera: TAppCamera;

implementation

{$R *.fmx}

procedure TAppCamera.btnDesligarClick(Sender: TObject);
begin
ccCamera.Active := False;
end;

procedure TAppCamera.btnFrontalClick(Sender: TObject);
begin
ccCamera.Active := false;
// muda a câmera para a frontal
ccCamera.Kind := FMX.Media.TCameraKind.FrontCamera;
ccCamera.Active := True;
end;

procedure TAppCamera.btnLigarClick(Sender: TObject);
begin
// ativa a câmera
ccCamera.Active := true;
end;

procedure TAppCamera.btnTraseiraClick(Sender: TObject);
begin
ccCamera.Active := false;
// muda a câmera para a traseira
ccCamera.Kind := FMX.Media.TCameraKind.BackCamera;
ccCamera.Active := true;
end;

procedure TAppCamera.ccCameraSampleBufferReady(Sender: TObject;
  const ATime: TMediaTime);
begin
//Faz o sincronismo da Thread para evitar o travamento da aplicação
// (botões, formulário, etc)
// exibir a imagem no fomulário (componente, imgCamera)
TThread.Synchronize(TThread.CurrentThread, PegaImagem);

end;

procedure TAppCamera.pegaImagem;
begin
// SampleBufferToBitmap - converte a imagem armazenada no buffer interno
// de ccCamera (TCameraComponent) para um TBitmap (imagem bmp) válido.
// imgCamera.bitmap = Timagem.Imagem_a_ser_Exibida
ccCamera.SampleBufferToBitmap(imgCamera.Bitmap, True);
end;

end.
