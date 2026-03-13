unit SongNameImport;

interface

uses
    Windows,
    SongGeneratorDatabase,
    Messages,
    SysUtils,
    Variants,
    Classes,
    Graphics,
    Controls,
    Forms,
    Dialogs,
    StdCtrls;

type
    TForm7 = class(TForm)
        Label1: TLabel;
        ComboBox1: TComboBox;
        Memo1: TMemo;
        Label2: TLabel;
        Button1: TButton;
        Button2: TButton;
    linecounter: TLabel;
        procedure ComboBox1Click(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form7: TForm7;
    thegenre: songgeneratordatabase.IXMLGenreType;

procedure songnameimporter_update_genrelist;

implementation

uses
    MainForm;

{$R *.dfm}

procedure songnameimporter_update_genrelist;
var
    t: integer;
begin
    Form7.ComboBox1.Clear;
    for t := 0 to dabase.Genre.Count - 1 do
        begin
        form7.ComboBox1.items.Add(dabase.Genre.Items[t].Displayname);
        end;

end;

procedure TForm7.ComboBox1Click(Sender: TObject);
var
    t: integer;
begin
    thegenre := dabase.genre.Items[combobox1.itemindex];
    Memo1.Clear;
    for t := 0 to thegenre.SongNames.Count - 1 do
        begin
        memo1.Lines.add(thegenre.SongNames.Name[t]);
        end;

end;

procedure TForm7.Memo1Change(Sender: TObject);
begin
linecounter.Caption := 'Number of names to be added: '+inttostr(memo1.Lines.count);
end;

end.

