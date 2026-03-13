unit Game_CPUOverclock;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, SkinCtrls;

type
  TOCInterface = class(TForm)
    spSkinSlider1: TspSkinSlider;
    overclockexec: TspSkinButton;
    spSkinButton1: TspSkinButton;
    spSkinStdLabel1: TspSkinStdLabel;
    OCSpeed: TspSkinLabel;
    lbl1: TspSkinStdLabel;
    procedure spSkinSlider1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  OCInterface: TOCInterface;

implementation
     uses mainform;
     
{$R *.dfm}

procedure TOCInterface.spSkinSlider1Change(Sender: TObject);
begin
   ocspeed.Caption := inttostr(spSkinSlider1.Value) + ' mhz';
end;

end.
