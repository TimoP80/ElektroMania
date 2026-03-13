unit ProgressWindow;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, JvExComCtrls, JvProgressBar, StdCtrls;

type
  TProgFRM = class(TForm)
    Label1: TLabel;
    JvProgressBar1: TJvProgressBar;
    Label2: TLabel;
    StatusLabel: TLabel;
    Label3: TLabel;
    JvProgressBar2: TJvProgressBar;
    Label4: TLabel;
    url: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ProgFRM: TProgFRM;

implementation
   uses MainForm;
{$R *.dfm}

end.
