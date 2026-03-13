unit Collaborators;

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
  artistpool_predefined,
  Dialogs,
  GameStructures,
  StdCtrls;

type
  TForm12 = class(TForm)
    Label1:      TLabel;
    ListBox1:    TListBox;
    Button1:     TButton;
    Button2:     TButton;
    Button3:     TButton;
    Label2:      TLabel;
    ComboBox1:   TComboBox;
    GroupBox1:   TGroupBox;
    artistgenre: TLabel;
    membercnt:   TLabel;
    memberlist:  TMemo;
    procedure ListBox1Click(Sender: TObject);
    procedure ComboBox1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form12: TForm12;

implementation

uses
  mainform,
  dataeditor;

{$R *.dfm}

procedure TForm12.ListBox1Click(Sender: TObject);
var
  i, artindex: integer;
  theartist: IXMLBandType;
  aliasind: integer;
  foundwithalias:boolean;
begin
  if listbox1.ItemIndex = -1 then
    exit;
  ComboBox1.ItemIndex := combobox1.Items.indexof(listbox1.Items[listbox1.ItemIndex]);
  artindex := GetArtistIndex(combobox1.Text, predefartists, foundwithalias, aliasind);
  if artindex = -1 then
    exit;

  theartist := predefartists.band[artindex];
  if theartist.SoloProject = 1 then
  begin
    membercnt.Caption := 'Solo project';
  end
  else

  begin
    membercnt.Caption := IntToStr(theartist.Members.Count) + ' members';
  end;
  artistgenre.Caption := theartist.BandMainGenre;
  if theartist.BandFixedSubGenre = True then
  begin
    artistgenre.Caption := theartist.BandMainGenre + ' / ' + theartist.BandSubGenre;
  end;
  memberlist.Clear;
  for i := 0 to theartist.Members.Count - 1 do
  begin
    memberlist.Lines.add(theartist.Members.Artist[i].Handle +
      ' (' + theartist.Members.Artist[i].FirstName + ' ' +
      theartist.Members.Artist[i].LastName + ')');
  end;

end;

procedure updatecollabs;
var
  t: integer;
begin
  form12.ListBox1.Clear;
  for t := 0 to thesong.CoProducers.Count - 1 do
  begin
    form12.ListBox1.Items.add(thesong.CoProducers.Producer[t]);
  end;
end;

procedure TForm12.ComboBox1Click(Sender: TObject);
var
  i, artindex: integer;
  theartist: IXMLBandType;
  ind: integer;
begin
  artindex := GetArtistIndex(combobox1.Text);
  ind := listbox1.ItemIndex;
  //    thesong.CoProducers.Producer[ind] := combobox1.text;
  thesong.CoProducers.Delete(ind);

  thesong.CoProducers.Insert(ind, combobox1.Text);
  theartist := predefartists.band[artindex];
  if theartist.SoloProject = 1 then
  begin
    membercnt.Caption := 'Solo project';
  end
  else

  begin
    membercnt.Caption := IntToStr(theartist.Members.Count) + ' members';
  end;
  artistgenre.Caption := theartist.BandMainGenre;
  if theartist.BandFixedSubGenre = True then
  begin
    artistgenre.Caption := theartist.BandMainGenre + ' / ' + theartist.BandSubGenre;
  end;
  memberlist.Clear;
  for i := 0 to theartist.Members.Count - 1 do
  begin
    memberlist.Lines.add(theartist.Members.Artist[i].Handle +
      ' (' + theartist.Members.Artist[i].FirstName + ' ' +
      theartist.Members.Artist[i].LastName + ')');
  end;
  updatecollabs;
end;


procedure TForm12.Button2Click(Sender: TObject);
begin
  thesong.CoProducers.Delete(listbox1.ItemIndex);
  updatecollabs;
end;

procedure TForm12.Button1Click(Sender: TObject);
begin
  thesong.CoProducers.Add('<New producer>');
  updatecollabs;
end;

end.

