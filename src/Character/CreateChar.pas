unit CreateChar;

interface

uses
    Winapi.Windows,
    Winapi.Messages,
    System.SysUtils,
    Gamestructures,
    NameGenerator,
    countries,
    System.Variants,
    System.Classes,
    Vcl.Graphics,
    Vcl.Controls,
    Vcl.Forms,
    Vcl.Dialogs,
    Vcl.StdCtrls,
    Vcl.ComCtrls;

type
    TForm2 = class(TForm)
        Label1: TLabel;
        Label2: TLabel;
        Edit1: TEdit;
        Edit2: TEdit;
        Label3: TLabel;
        Edit3: TEdit;
        Label4: TLabel;
        Edit4: TEdit;
        Label5: TLabel;
        ComboBox1: TComboBox;
        ComboBox2: TComboBox;
        Label6: TLabel;
        Edit5: TEdit;
        Label7: TLabel;
        ComboBox3: TComboBox;
        Label8: TLabel;
        ComboBox4: TComboBox;
        Label9: TLabel;
        ComboBox5: TComboBox;
        GroupBox1: TGroupBox;
        Button1: TButton;
        Button2: TButton;
        Label10: TLabel;
        Label11: TLabel;
        Label12: TLabel;
        turntables: TTrackBar;
    turntableval: TLabel;
        Label14: TLabel;
        playing: TTrackBar;
    playingval: TLabel;
        Label16: TLabel;
    stagepresval: TLabel;
        stagepres: TTrackBar;
        Label18: TLabel;
    mixingval: TLabel;
        mixing: TTrackBar;
        Label20: TLabel;
    composingval: TLabel;
        composing: TTrackBar;
        Label22: TLabel;
    hardwareval: TLabel;
        hardware: TTrackBar;
        Label24: TLabel;
    softwareval: TLabel;
        software: TTrackBar;
        Label26: TLabel;
        ComboBox6: TComboBox;
        Label27: TLabel;
    businessval: TLabel;
        business: TTrackBar;
        Label29: TLabel;
        Edit6: TEdit;
        Button3: TButton;
        procedure ComboBox1Click(Sender: TObject);
        procedure ComboBox5Click(Sender: TObject);
        procedure Button3Click(Sender: TObject);
        procedure ComboBox6Click(Sender: TObject);
        procedure Button1Click(Sender: TObject);
        procedure Button2Click(Sender: TObject);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form2: TForm2;
    gender: string;

implementation

uses
    {mainform,} Game.GlobalData;

{$R *.dfm}

procedure TForm2.ComboBox1Click(Sender: TObject);
var
    t: integer;
begin
    combobox2.Clear;
    for t := 0 to country.country[combobox1.itemindex].Count - 1 do
        begin
        if country.country[combobox1.itemindex].Has_states = 1 then
            begin
            form2.combobox2.Items.add(country.Country[combobox1.itemindex].City[t].text + ', ' + country.Country[combobox1.itemindex].City[t].State)
            end
        else
            begin
            form2.combobox2.Items.add(country.Country[combobox1.itemindex].City[t].text)
            end;
        end;
    Button3.Enabled := true;

end;

procedure TForm2.ComboBox5Click(Sender: TObject);
var
    genreindex, subindex: integer;
    searchgenre: string;
begin
    searchgenre := combobox5.Text;
    searchgenre := copy(searchgenre, pos('/', searchgenre) + 2, length(searchgenre));

    subindex := getsubgenreindex(searchgenre, genreindex);
    showmessage('search: ' + searchgenre + ': index: ' + inttostr(subindex) + ' maingenre: ' + inttostr(genreindex));

end;

procedure TForm2.Button3Click(Sender: TObject);
var
    thecountry: IXMLCountryType;
var
    lastid: string;
    nat_id: string;
begin
    thecountry := country.Country[form2.combobox1.itemindex];
    nat_id := thecountry.Countryid;
    lastid := thecountry.Lastnamesid;

    edit1.text := Generatefirstname(gender, nat_id);
    edit2.text := generatelastname('', lastid);

end;

procedure TForm2.ComboBox6Click(Sender: TObject);
begin
    case combobox6.ItemIndex of
        0:
            begin
            gender := 'male';
            end;
        1:
            begin
            gender := 'female';
            end
        end;

end;

procedure TForm2.Button1Click(Sender: TObject);
begin
    form2.modalresult := mrOk;
end;

procedure TForm2.Button2Click(Sender: TObject);
begin
    form2.ModalResult := mrCancel;
end;

end.

