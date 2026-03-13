unit ArtistNameImportWindow;

interface

uses
    Windows,
    Messages,
    SysUtils,
    Variants,
    Classes,
    Graphics,
    Controls,
    Forms,
    SongGeneratorDatabase,
    Dialogs,
    StdCtrls;

type
    TForm6 = class(TForm)
        Label1: TLabel;
        ComboBox1: TComboBox;
        Memo1: TMemo;
        Label2: TLabel;
        Button1: TButton;
        Button2: TButton;
        GroupBox1: TGroupBox;
        Label3: TLabel;
        Label4: TLabel;
        Label5: TLabel;
        gender: TComboBox;
        subgenrerestr: TComboBox;
        countryrestr: TComboBox;
        procedure ComboBox1Click(Sender: TObject);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form6: TForm6;

procedure importer_update_subgenres;
procedure importer_update_countrylist;

implementation

uses
    MainForm,
    DataEditor;

procedure importer_update_subgenres;
var
    t: integer;
begin
    Form6.subgenrerestr.Clear;
    form6.subgenrerestr.items.add('None');
    for t := 0 to thegenre.Count - 1 do
        begin
        form6.subgenrerestr.Items.Add(thegenre.Subgenre[t].Name);
        end;
    form6.subgenrerestr.ItemIndex := 0;
end;

procedure importer_update_countrylist;
var
    t: integer;
begin
    form6.countryrestr.Clear;
    form6.countryrestr.items.add('None');

    for t := 0 to country.Count - 1 do
        begin
        form6.countryrestr.items.Add(country.Country[t].Name);
        end;
    form6.countryrestr.ItemIndex := 0;
end;

{$R *.dfm}

procedure TForm6.ComboBox1Click(Sender: TObject);
var
    t: integer;
    thegenre: SongGeneratorDatabase.IXMLGenreType;
begin
    thegenre := dabase.Genre.Items[combobox1.itemindex];
    form6.Memo1.Clear;
    for t := 0 to thegenre.ArtistNames.Count - 1 do
        begin
        Form6.Memo1.Lines.add(thegenre.ArtistNames.Name[t]);
        end;

end;

end.

