unit ContractEditor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, JvGIF, ExtCtrls, DynamicSkinForm, dsaadapter;

type
  TForm20 = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    contractstart: TEdit;
    Label2: TLabel;
    contractend: TEdit;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    artistpercentage: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    labelpercentage: TEdit;
    Label6: TLabel;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    artistperclive: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    labelperclive: TEdit;
    Label10: TLabel;
    GroupBox3: TGroupBox;
    Label11: TLabel;
    minassistance: TEdit;
    Label12: TLabel;
    maxassistance: TEdit;
    Label13: TLabel;
    Button1: TButton;
    Button2: TButton;
    GroupBox4: TGroupBox;
    Label14: TLabel;
    singlereq: TEdit;
    Label15: TLabel;
    albumreq: TEdit;
    Label16: TLabel;
    Label17: TLabel;
    dsaSkinAdapter1: TdsaSkinAdapter;
    procedure artistpercentageKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure labelpercentageKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form20: TForm20;

implementation
         uses MainForm;
{$R *.dfm}

procedure TForm20.artistpercentageKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if artistpercentage.text<>'' then
begin
   labelpercentage.Text := floattostr((100 - strtofloat(artistpercentage.text)));
end;
end;

procedure TForm20.labelpercentageKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if labelpercentage.text<>'' then
begin
   artistpercentage.Text := floattostr((100 - strtofloat(labelpercentage.text)));
end;
end;

end.
