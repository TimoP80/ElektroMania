unit Editor_ImportPortraits;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, GameEngineConfig, Vcl.Dialogs, Vcl.ExtDlgs, Vcl.StdCtrls,
  DynamicSkinForm, dsaadapter, JvExForms, JvBaseThumbnail, JvThumbViews;

type
  TImportPortraitsForm = class(TForm)
    Label1: TLabel;
    ListBox1: TListBox;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Label2: TLabel;
    ComboBox1: TComboBox;
    OpenPictureDialog1: TOpenPictureDialog;
    dsaSkinAdapter1: TdsaSkinAdapter;
    Label3: TLabel;
    start: TEdit;

    Label4: TLabel;
    targetwidth: TEdit;
    Label5: TLabel;
    JvThumbView1: TJvThumbView;

    procedure Button1Click(Sender: TObject);
    procedure ComboBox1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ImportPortraitsForm: TImportPortraitsForm;

implementation
  uses MainForm;
{$R *.dfm}

procedure TImportPortraitsForm.Button1Click(Sender: TObject);
var j: integer;
begin
if  OpenPictureDialog1.Execute then
begin
Listbox1.Clear;
JvThumbView1.EmptyList;
  for j := 0 to OpenPictureDialog1.Files.Count-1 do
    begin
      ListBox1.Items.Add(openpicturedialog1.Files[j]);
     jvthumbview1.AddFromFile(openpicturedialog1.Files[j]);
    end;

end;
end;

procedure TImportPortraitsForm.ComboBox1Click(Sender: TObject);
begin
if combobox1.ItemIndex=0 then start.Text := inttostr(editor_last_male_count) else
if combobox1.ItemIndex=1 then start.Text := inttostr(editor_last_female_count);


end;

end.
