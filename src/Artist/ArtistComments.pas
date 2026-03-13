unit ArtistComments;

interface

uses
    Windows,
    Messages,
    SysUtils,
    artistpool_predefined,
    Variants,
    Classes,
    Graphics,
    Controls,
    predefined_songs,
    Forms,
    Dialogs,
    StdCtrls;

type
    TForm18 = class(TForm)
        Label1: TLabel;
        ListBox1: TListBox;
        Label2: TLabel;
        memberlist: TComboBox;
        Label3: TLabel;
        Memo1: TMemo;
        Button1: TButton;
        Button2: TButton;
        Button3: TButton;
        procedure Button1Click(Sender: TObject);
        procedure Memo1KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
        procedure ListBox1Click(Sender: TObject);
        procedure Button2Click(Sender: TObject);
        procedure memberlistClick(Sender: TObject);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form18: TForm18;

    thecomment: IXMLCommentType;

procedure RefreshCommentList;

implementation

uses
    mainform,
    dataeditor,
    gamestructures;

{$R *.dfm}

procedure RefreshCommentList;
var
    thebandind: integer;
    thisband: IXMLBandType;
    T: integer;
begin
    form18.ListBox1.Clear;
    form18.memberlist.clear;

    thebandind := getartistindex(thesong.Artist);
    if thebandind <> -1 then
        begin

        thisband := predefartists.Band[thebandind];

        for t := 0 to thisband.Members.Count - 1 do
            begin
            form18.memberlist.Items.Add(thisband.Members.Artist[t].FirstName);
            end;

        for t := 0 to thesong.AuthorComments.Count - 1 do
            begin
            form18.ListBox1.Items.Add(thisband.members[thesong.AuthorComments.Comment[t].speaker].FirstName);
            end;
        end;

end;

procedure TForm18.Button1Click(Sender: TObject);

begin
    thecomment := thesong.authorcomments.add;
    thecomment.Text := '';
    thecomment.Speaker := 0;
    RefreshCommentList;
end;

procedure TForm18.Memo1KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
    thecomment.text := memo1.Text;

end;

procedure TForm18.ListBox1Click(Sender: TObject);
begin
    thecomment := thesong.AuthorComments.Comment[listbox1.itemindex];
    memberlist.ItemIndex := thecomment.speaker;
    Memo1.Text := thecomment.Text;
end;

procedure TForm18.Button2Click(Sender: TObject);
begin
    thesong.AuthorComments.Delete(ListBox1.itemindex);
    RefreshCommentList;
end;

procedure TForm18.memberlistClick(Sender: TObject);
begin

    thecomment.speaker := memberlist.ItemIndex;
    ListBox1.Items[listbox1.itemindex] := memberlist.text;
end;

end.

