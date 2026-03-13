unit ChooseRecordLabelWindow;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, DynamicSkinForm, dsaadapter;

type
  TForm45 = class(TForm)
    Label1:          TLabel;
    labelselector:   TComboBox;
    dsaSkinAdapter1: TdsaSkinAdapter;
    procedure labelselectorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form45: TForm45;

implementation

uses mainform;

{$R *.dfm}

procedure TForm45.labelselectorClick(Sender: TObject);
begin
  form45.ModalResult := mrOk;
end;

end.
