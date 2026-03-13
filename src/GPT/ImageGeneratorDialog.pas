unit ImageGeneratorDialog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TImageGeneratorDialogForm = class(TForm)
    PromptMemo: TMemo;
    GenerateButton: TButton;
    Image1: TImage;
    procedure GenerateButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ImageGeneratorDialogForm: TImageGeneratorDialogForm;

implementation

uses ImageGeneratorApi, IdHTTP;

{$R *.dfm}

procedure TImageGeneratorDialogForm.GenerateButtonClick(Sender: TObject);
var
  ImageUrl: string;
  IdHTTP: TIdHTTP;
  ImageStream: TMemoryStream;
begin
  ImageUrl := GenerateImage(PromptMemo.Text);

  IdHTTP := TIdHTTP.Create(nil);
  ImageStream := TMemoryStream.Create;
  try
    IdHTTP.Get(ImageUrl, ImageStream);
    ImageStream.Position := 0;
    Image1.Picture.LoadFromStream(ImageStream);
  finally
    IdHTTP.Free;
    ImageStream.Free;
  end;
end;

end.
