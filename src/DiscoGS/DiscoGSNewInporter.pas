unit DiscoGSNewInporter;

interface

uses
  Winapi.Windows, Winapi.Messages,DiscoGSApi, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, DynamicSkinForm,
  dsaadapter;

type
  TDiscoGSNewImporter = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    dgreleaselist: TListBox;
    OpenDialog1: TOpenDialog;
    dsaSkinAdapter1: TdsaSkinAdapter;
    Button2: TButton;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DiscoGSNewImporter: TDiscoGSNewImporter;
  releaselist: TReleaseList;
implementation
  uses MainForm;
{$R *.dfm}
procedure UpdateReleases;
var
  i: Integer;
begin
discogsnewimporter.dgreleaselist.Clear;
  for i := 0 to releaselist.Count-1 do
    begin
   discogsnewimporter.dgreleaselist.Items.Add(inttostr(releaselist[i].ID)+': '+releaselist[i].artists_sort+' - '+releaselist[i].title);
    end;
end;

procedure TDiscoGSNewImporter.Button1Click(Sender: TObject);
begin
if opendialog1.Execute then
begin
//releaselist := treleaselist.Create;
LoadReleasesFromFile(opendialog1.filename);
  UpdateReleases;
end;
end;

end.
