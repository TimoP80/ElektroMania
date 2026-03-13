unit infoprev;

interface

uses
    WInapi.Windows,
    System.SysUtils,
    System.Variants,
    System.Classes,
    VCL.Graphics,
    VCL.Controls,
    predefined_songs,
    VCL.Forms,
    VCL.Dialogs,
    VCL.StdCtrls;

type
    TForm8 = class(TForm)
        Memo1: TMemo;
        Button1: TButton;
        procedure Button1Click(Sender: TObject);
    private
    { Private declarations }
    public
    { Public declarations }
    end;


var
    currentsong: IXMLSongType;
    Form8: TForm8;

implementation

uses
    MainForm;



{$R *.dfm}

procedure TForm8.Button1Click(Sender: TObject);
begin
form8.caption:='';
    form8.hide;
end;

end.

