unit DiscoGSXMLLoader;

interface

uses
  GameStructures,GameEngineConfig, Windows, XMLExportData, Messages, SysUtils, Variants,
  Classes, Graphics, Controls, Forms,
  JclFileUtils, JclStrings, Dialogs, DynamicSkinForm, dsaadapter, StdCtrls;

type
  TEditorXMLLoader = class(TForm)
    dsaSkinAdapter1: TdsaSkinAdapter;
    Label1:      TLabel;
    xmllist:     TListBox;
    Label2:      TLabel;
    discography: TListBox;
    Button1:     TButton;
    Button2:     TButton;
    procedure FormCreate(Sender: TObject);
    procedure xmllistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  discographyTemp: IXMLDataRoot;
  filelist:        TStrings;
  EditorXMLLoader: TEditorXMLLoader;
  selected_XML: string;
procedure InitList;

implementation

uses MainForm;

{$R *.dfm}

procedure InitList;
var
  y: integer;
begin
  filelist.Clear;
  AdvBuildFileList(gamepath + '\DiscoGSData\*.xml', faanyfile, filelist, amany, []);
  EditorXMLLoader.xmllist.Clear;
  for y := 0 to filelist.Count - 1 do
  begin
    discographytemp := LoadDataRoot(gamepath + '\DiscoGSData\' + filelist[y]);
    EditorXMLLoader.xmllist.Items.Add(discographytemp.Label_.Name + ' (' +
      IntToStr(discographytemp.Release.Count) + ' releases)');
  end;

end;

procedure TEditorXMLLoader.FormCreate(Sender: TObject);
begin
  filelist := TStringList.Create;
end;

procedure TEditorXMLLoader.xmllistClick(Sender: TObject);
begin
if xmllist.itemindex=-1 then
 exiT;

selected_XML := filelist[xmllist.itemindex];
debug('Selected xml = '+selected_xml);

end;

end.
