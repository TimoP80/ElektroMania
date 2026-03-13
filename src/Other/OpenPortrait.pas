unit OpenPortrait;

interface

uses
    Windows,
    Messages,
    artistpool_predefined,
    SysUtils,
    Variants,
    Classes,
    VCL.Graphics,
    VCL.Controls,
    VCL.Forms,
    VCL.Dialogs,
    VCL.StdCtrls,
    JvExStdCtrls,
    JvListBox,
    JvComboListBox,
    VCL.ExtCtrls,
    JvExExtCtrls,
    JvBaseThumbnail,
    JvThumbnails;

type
    TForm21 = class(TForm)
        JvThumbnail1: TJvThumbnail;
        Button1: TButton;
        Button2: TButton;
        Label1: TLabel;
        JvListBox1: TJvListBox;
        procedure JvListBox1Click(Sender: TObject);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form21: TForm21;
    globalphoto: string;

function PhotoInUse(name: string; var usedby: IXMLArtistType): boolean;

implementation

uses
    mainform,
    dataeditor,
    editchar;

{$R *.dfm}

//This function checks that a specified photo is not already being used by a character
function PhotoInUse(name: string; var usedby: IXMLArtistType): boolean;
var
    d, t: integer;
begin
    result := false;
    usedby := nil;
    for t := 0 to predefartists.count - 1 do
        begin
        for D := 0 to predefartists.Band[t].Members.count - 1 do
            begin
            if (name = predefartists.Band[t].Members.Artist[d].MemberPhoto) and (name <> '') and (predefartists.Band[t].Members.Artist[d].MemberPhoto <> '') then
                begin
                result := true;
                usedby := predefartists.Band[t].Members.Artist[d];
                exit;
                end;

            end;

        end;

end;

procedure TForm21.JvListBox1Click(Sender: TObject);
begin
    globalphoto := '.\data\gfx\photos\' + theartist.gender + '\' + jvlistbox1.Items[jvlistbox1.Itemindex];
    JvThumbnail1.filename := globalphoto;
    JvThumbnail1.Photo.LoadFromFile(globalphoto);
    JvThumbnail1.Refresh;

end;

end.

