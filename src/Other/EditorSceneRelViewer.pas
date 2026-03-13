unit EditorSceneRelViewer;

interface

uses
  Engine_Filesystemfunctions, Engine_Scenerator, MusicSceneDB,
Recordlabels, predefinedreleases,  Scenegroups, Windows, Messages,
  SysUtils, Variants, Classes, Graphics, Controls, Forms,
  gamestructures, Dialogs, StdCtrls, ComCtrls, ExtCtrls, DynamicSkinForm,
  dsaadapter;

type
  TForm46 = class(TForm)
    Label1:      TLabel;
    relname:     TLabel;
    Label2:      TLabel;
    relgrp:      TLabel;
    Label4:      TLabel;
    nfoviewer:   TMemo;
    Label5:      TLabel;
    filelist:    TListView;
    Button1:     TButton;
    Label6:      TLabel;
    relsrc:      TLabel;
    Image1:      TImage;
    GroupBox1:   TGroupBox;
    Label3:      TLabel;
    Label7:      TLabel;
    title:       TEdit;
    artist:      TEdit;
    Label8:      TLabel;
    len:         TEdit;
    Label9:      TLabel;
    bpm:         TEdit;
    Label10:     TLabel;
    publisher:   TEdit;
    Label11:     TLabel;
    comment:     TMemo;
    Label12:     TLabel;
    genre:       TEdit;
    Label13:     TLabel;
    album:       TEdit;
    Label14:     TLabel;
    tracknum:    TEdit;
    Label15:     TLabel;
    discnum:     TEdit;
    Label16:     TLabel;
    year:        TEdit;
    Label17:     TLabel;
    bitrate:     TEdit;
    Label18:     TLabel;
    encoder:     TEdit;
    dsaSkinAdapter1: TdsaSkinAdapter;
    Label19:     TLabel;
    scenerelfmt: TLabel;
    Label20:     TLabel;
    isproper:    TLabel;
    procedure filelistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form46:         TForm46;
  currentrelease: IXMLSceneReleaseType;
  thefile:        IXMLFSFileType;

procedure ShowReleaseInfo(rel: IXMLSceneReleaseType; releasepool: IXMLreleasedbtype; recordlabelpool: IXMLPredefRecordLabelsType);

implementation

uses mainform;

procedure ListFilesFromRelease(rel: IXMLSceneReleaseType);
var
  temp: double;
  t: integer;
var
  item: TListItem;
begin
  form46.filelist.Clear;
  for t := 0 to rel.FileSystem.Count - 1 do
  begin
    temp := rel.filesystem.FSFile[t].Size;
    item := form46.filelist.Items.Add;
    item.Caption := rel.filesystem.FSFile[t].Name;
    item.SubItems.Add(format('%0.0n', [temp]));
    item.SubItems.Add(rel.filesystem.FSFile[t].Contenttype);
  end;

end;

procedure ShowReleaseInfo(rel: IXMLSceneReleaseType; releasepool: IXMLreleasedbtype; recordlabelpool: IXMLPredefRecordLabelsType);
var
  proper: string;
  reasoncode: integer;
  isitproper: boolean;
  nfo: IXMLFSFileType;
begin
  nfo := getfsfile(rel, '*.nfo');
  if nfo <> nil then
  begin
    form46.nfoviewer.ScrollBars := ssBoth;
    Form46.nfoviewer.Text := nfo.Contents;
    Form46.nfoviewer.Text := stringreplace(Form46.nfoviewer.Text,
      #10, #13#10, [rfReplaceAll]);
  end;
  Form46.relname.Caption := rel.Name;
  Form46.relgrp.Caption := rel.ReleaseGroup;
  form46.relsrc.Caption := rel.Source;
  form46.scenerelfmt.Caption := rel.format;
  currentrelease := rel;

  ListFilesFromRelease(rel);

  isitproper := IsReleaseProper(rel, releasepool, recordlabelpool, reasoncode);
  if isitproper=false then
  begin
  proper:=GetReasonCodeAsString(reasoncode);
  proper := 'Not proper: '+proper;
  end else
    proper := '100% correct';
  Form46.isproper.Caption := proper;

end;

{$R *.dfm}

procedure TForm46.filelistClick(Sender: TObject);
begin
  thefile := currentrelease.FileSystem.FSFile[filelist.ItemIndex];

  if thefile.ImageSrc <> '' then
  begin
    GroupBox1.Visible := False;
    Image1.Visible := True;
    getimagefromdatabase(thefile.ImageSrc, Image1.Picture);
    //image1.Picture.LoadFromFile(thefile.ImageSrc);
    nfoviewer.Visible := False;
    nfoviewer.scrollbars := ssNone;
  end else
  begin
    Image1.Visible := False;
    if (thefile.Contenttype = 'binary') and (thefile.ID3Tag <> nil) then
    begin
      GroupBox1.Visible := True;
      nfoviewer.Visible := False;

      artist.Text := thefile.ID3Tag.Artist;
      title.Text := thefile.ID3Tag.Title;
      album.Text := thefile.ID3Tag.Album;
      len.Text  := formatduration(thefile.ID3Tag.length);
      bpm.Text  := thefile.id3tag.bpm;
      publisher.Text := thefile.ID3Tag.Publisher;
      comment.Text := thefile.ID3Tag.Comment;
      year.Text := IntToStr(thefile.ID3Tag.year);
      tracknum.Text := IntToStr(thefile.ID3Tag.Tracknum + 1);
      discnum.Text := IntToStr(thefile.ID3Tag.Discnum + 1);
      encoder.Text := thefile.ID3Tag.Encoder;
      bitrate.Text := IntToStr(thefile.ID3Tag.bitrate) + ' kbps';
      genre.Text := thefile.ID3Tag.Genre;
    end else
    begin
      GroupBox1.Visible := False;
      Image1.Visible := False;
    end;


    if thefile.Contenttype = 'ascii' then
    begin
      nfoviewer.scrollbars := ssBoth;

      nfoviewer.Text := thefile.Contents;
      Form46.nfoviewer.Text :=
        stringreplace(Form46.nfoviewer.Text, #10, #13#10, [rfReplaceAll]);
    end;
    Image1.Visible := False;
    image1.picture.Assign(nil);
    nfoviewer.Visible := True;
  end;

end;

end.
