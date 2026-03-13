unit Editor_CatalogExamples;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls;

type
  Tcatalogselector = class(TForm)
    lbl1: TLabel;
    lst1: TListBox;
    btn1: TButton;
    procedure lst1Click(Sender: TObject);
    procedure lst1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  catalogselector: Tcatalogselector;
  selecteddata: string;
  
implementation

{$R *.dfm}

procedure Tcatalogselector.lst1Click(Sender: TObject);
begin
selecteddata := lst1.Items[lst1.itemindex];

end;

procedure Tcatalogselector.lst1DblClick(Sender: TObject);
begin
ModalResult:=mrOk;
end;

end.
