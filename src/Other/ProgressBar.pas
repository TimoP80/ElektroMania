unit ProgressBar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm11 = class(TForm)
    descr: TLabel;
    ProgressBar1: TProgressBar;
    Timer1: TTimer;
    subdescr: TLabel;
    ProgressBar2: TProgressBar;
    subsubdesc: TLabel;
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form11: TForm11;

implementation
{$R *.dfm}

procedure TForm11.Timer1Timer(Sender: TObject);
begin
application.processmessages;
end;

end.
