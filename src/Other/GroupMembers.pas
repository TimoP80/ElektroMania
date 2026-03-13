unit GroupMembers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  artistpool_predefined, gamestructures, Dialogs, strutils_, StdCtrls;

type
  TGroupMembersEditor = class(TForm)
    Label1:         TLabel;
    Label2:         TLabel;
    ListBox1:       TListBox;
    Button1:        TButton;
    Button2:        TButton;
    Button3:        TButton;
    ComboBox1:      TComboBox;
    GroupBox1:      TGroupBox;
    artistgenre:    TLabel;
    membercnt:      TLabel;
    memberlist:     TMemo;
    Label3:         TLabel;
    grpstring:      TLabel;
    Label4:         TLabel;
    artistswitcher: TComboBox;
    Button4:        TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure ListBox1Click(Sender: TObject);
    procedure ComboBox1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GroupMembersEditor: TGroupMembersEditor;
  thegroup:           string;

procedure GRPM_UpdateArtistList;
procedure UpdateItemsFromTheGroup;

implementation

uses mainform, dataeditor, XMLIntf;

{$R *.dfm}

procedure GRPM_UpdateArtistList;
var
  t: integer;
begin
  groupmemberseditor.ComboBox1.Items.Clear;

  for t := 0 to predefartists.Count - 1 do
  begin
    groupmemberseditor.ComboBox1.Items.Add(predefartists.Band[t].Name);
  end;

end;

procedure UpdateItemsToTheGroup;
var
  cnt, t: integer;
begin
  thegroup := '';
  for t := 0 to groupmemberseditor.ListBox1.Items.Count - 1 do
  begin
    thegroup := thegroup + groupmemberseditor.ListBox1.Items[t];
    if t < groupmemberseditor.ListBox1.Items.Count - 1 then
      thegroup := thegroup + ',';
  end;
  groupmemberseditor.grpstring.Caption := thegroup;
end;


procedure UpdateItemsFromTheGroup;
var
  cnt, t: integer;
var
  temp: string;
begin
  groupmemberseditor.ListBox1.Clear;
  cnt := wordcount(thegroup, [',']);
  for t := 1 to cnt do
  begin
    temp := extractword(t, thegroup, [',']);
    temp := trim(temp);
    groupmemberseditor.ListBox1.Items.Add(temp);
  end;
  groupmemberseditor.grpstring.Caption := thegroup;

end;

procedure TGroupMembersEditor.Button1Click(Sender: TObject);
begin
  listbox1.Items.Add('<New Artist>');
end;

procedure TGroupMembersEditor.Button2Click(Sender: TObject);
begin
  if listbox1.ItemIndex <> -1 then
  begin
    listbox1.Items.Delete(listbox1.ItemIndex);
    UpdateItemsToTheGroup;
  end;

end;

procedure TGroupMembersEditor.ListBox1Click(Sender: TObject);
begin
  if listbox1.ItemIndex <> -1 then

    combobox1.ItemIndex := combobox1.Items.IndexOf(listbox1.items[listbox1.ItemIndex]);

end;

procedure TGroupMembersEditor.ComboBox1Click(Sender: TObject);
var
  i, artindex: integer;
  theartist: IXMLBandType;
  ind: integer;
begin
  artindex  := GetArtistIndex(combobox1.Text);
  //    thesong.CoProducers.Producer[ind] := combobox1.text;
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
    memberlist.Lines.add(theartist.Members.Artist[i].Handle + ' (' +
      theartist.Members.Artist[i].FirstName + ' ' +
      theartist.Members.Artist[i].LastName + ')');
  end;
  listbox1.items[listbox1.ItemIndex] := combobox1.Text;
  updateitemstothegroup;

end;

procedure TGroupMembersEditor.Button4Click(Sender: TObject);
var
  tempartist: IXMLBandType;
  tempalias: IXMLAliasType;
  artistind: integer;
  t: integer;
begin
  for t := 0 to listbox1.Items.Count - 1 do
  begin
    debug('Creating loopback for ' + listbox1.Items[t]);
    artistind := GetArtistIndex(listbox1.Items[t]);
    debug('Artist index == '+inttostr(artistind));
    tempartist := predefartists.Band[artistind];
    tempalias := tempartist.Alt_Aliases.Add;
    tempalias.Diff_genre:= thisalias.Diff_genre;
    tempalias.Text:= thisalias.Text;
    tempalias.Genreoverride := thisalias.Genreoverride;
    tempalias.AliasIsGroup := thisalias.AliasIsGroup;
    tempalias.HideMembersInTitle := thisalias.HideMembersInTitle;
    tempalias.GroupMemberLoopback := theband.Name;
    tempalias.GroupMembers := thisalias.GroupMembers;
    tempalias.GroupMembers := Stringreplace(tempalias.groupmembers, tempartist.Name, theband.Name, [rfReplaceAll]);
    debug('Lookback = '+tempartist.Name);

  end;

end;

end.
