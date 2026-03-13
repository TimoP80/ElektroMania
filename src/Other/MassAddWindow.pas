unit MassAddWindow;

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
    Dialogs,
    StdCtrls;

type
    TForm5 = class(TForm)
        Memo1: TMemo;
        Button1: TButton;
        GroupBox1: TGroupBox;
        Label1: TLabel;
        gender: TComboBox;
        Label2: TLabel;
        Label3: TLabel;
        countryrestr: TComboBox;
        Button2: TButton;
        subgenrerestr: TComboBox;
    linecounter: TLabel;
    procedure Memo1Change(Sender: TObject);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form5: TForm5;

procedure mass_add_update_countrylist;
procedure mass_add_update_subgenres;

implementation

uses
    DataEditor,
    MainForm;

procedure mass_add_update_subgenres;
var
    t: integer;
begin
    Form5.subgenrerestr.Clear;
    form5.subgenrerestr.items.add('None');
    for t := 0 to thegenre.Count - 1 do
        begin
        form5.subgenrerestr.Items.Add(thegenre.Subgenre[t].Name);
        end;
    form5.subgenrerestr.ItemIndex := 0;
end;

procedure mass_add_update_countrylist;
var
    t: integer;
begin
    form5.countryrestr.Clear;
    form5.countryrestr.items.add('None');

    for t := 0 to country.Count - 1 do
        begin
        form5.countryrestr.items.Add(country.Country[t].Name);
        end;
    form5.countryrestr.ItemIndex := 0;
end;


{$R *.dfm}

procedure TForm5.Memo1Change(Sender: TObject);
begin
linecounter.Caption := 'Number of names to be added: '+inttostr(memo1.lines.count);

end;

end.

