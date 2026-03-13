unit Editor_LabelPreGenDiscoGraphy;

interface

uses
  Vcl.Imaging.jpeg, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls,
  Vcl.Forms,
  NameGenerator, Vcl.Clipbrd, JclFileUtils, JclShell, GameEngineConfig,
  DiscoGSApi, DiscoGSResponse,
  GDIPCheckItem, strutils_, System.DateUtils, OllamaLib, artistpool_predefined, GR32,
  DiscoGSApiLocal, GR32_Layers, GR32_RangeBars, GR32_LowLevel,
  Engine_FileSYstemFunctions, GR32_System, GR32_Containers, GR32_RepaintOpt,
  GR32_Resamplers, GR32_Image, Editor_GFXHElperfunctions,
  GameStructures, Vcl.Dialogs, RecordLabels, DynamicSkinForm, dsaadapter,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, GptApiLibrary, Vcl.ExtDlgs;

type
  TLabelDiscoGraphyEditor = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    warninglabel: TLabel;
    discoglist: TListBox;
    Button1: TButton;
    Button2: TButton;
    pregentitle: TEdit;
    pregenreclabel: TComboBox;
    pregenusealias: TCheckBox;
    genrelalias: TComboBox;
    pregengenre: TComboBox;
    Button3: TButton;
    pregenformat: TComboBox;
    Button6: TButton;
    Button8: TButton;
    Button9: TButton;
    isvarel: TCheckBox;
    chooselabel: TButton;
    pregenreldate: TJvDateEdit;
    PageControl1: TPageControl;
    tracklisttab: TTabSheet;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label79: TLabel;
    runtimelab: TLabel;
    maxlength: TLabel;
    Label13: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    gencdlist: TListBox;
    gentracklist: TListBox;
    Button4: TButton;
    Button5: TButton;
    gencurtitle: TEdit;
    gencurdur: TEdit;
    edittracks: TButton;
    remixer: TEdit;
    cdmixflag: TCheckBox;
    feat: TEdit;
    generatetracks: TButton;
    Button18: TButton;
    gentrkartist: TEdit;
    genartistjoin: TEdit;
    TabSheet2: TTabSheet;
    relnotes: TMemo;
    TabSheet3: TTabSheet;
    Bevel2: TBevel;
    Image1: TImage;
    Button11: TButton;
    Button13: TButton;
    TabSheet4: TTabSheet;
    Bevel1: TBevel;
    Image2: TImage;
    Button12: TButton;
    Button14: TButton;
    TabSheet5: TTabSheet;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label21: TLabel;
    relartistlist: TListBox;
    artistnamelist: TComboBox;
    Button16: TButton;
    Button17: TButton;
    artistjoin: TEdit;
    selaliaslist: TComboBox;
    ManufacturingPage: TTabSheet;
    Label19: TLabel;
    Label20: TLabel;
    numpasses: TEdit;
    numitems: TEdit;
    Button15: TButton;
    Button7: TButton;
    truecomp: TCheckBox;
    dsaSkinAdapter1: TdsaSkinAdapter;
    Label22: TLabel;
    genrelartist: TComboBox;
    genreartists: TCheckBox;
    Button19: TButton;
    Button20: TButton;
    ImageImportdlg: TOpenPictureDialog;
    Button21: TButton;
    Button22: TButton;
    Button23: TButton;
    mechanix: TTabSheet;
    Label25: TLabel;
    Label26: TLabel;
    reluid: TEdit;
    Button26: TButton;
    parentUID: TEdit;
    Button27: TButton;
    RandomRelease: TCheckBox;
    parentrelinfo: TLabel;
    Button24: TButton;
    Label23: TLabel;
    GenreOverride: TComboBox;
    btn1: TButton;
    chkcdrflag: TCheckBox;
    generatebutton: TButton;
    prompt: TMemo;
    Label24: TLabel;
    autoprompt: TButton;
    Button10: TButton;
    procedure Button6Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure discoglistClick(Sender: TObject);
    procedure pregentitleKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure pregenreclabelClick(Sender: TObject);
    procedure pregenusealiasClick(Sender: TObject);
    procedure pregengenreClick(Sender: TObject);
    procedure pregenformatClick(Sender: TObject);
    procedure gencdlistClick(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure isvarelClick(Sender: TObject);
    procedure gentracklistClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure edittracksClick(Sender: TObject);
    procedure chooselabelClick(Sender: TObject);
    procedure gencurdurKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure remixerKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure gencurtitleKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure genrelaliasClick(Sender: TObject);
    procedure pregenreldateAcceptDate(Sender: TObject; var ADate: TDateTime;
      var Action: boolean);
    procedure Button5Click(Sender: TObject);
    procedure relnotesKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure cdmixflagClick(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure discoglistMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure gencdlistMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure Button7Click(Sender: TObject);
    procedure generatetracksClick(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure relartistlistClick(Sender: TObject);
    procedure gentrkartistKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure genartistjoinKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure featKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure numitemsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure numpassesKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button16Click(Sender: TObject);
    procedure Button17Click(Sender: TObject);
    procedure artistnamelistClick(Sender: TObject);
    procedure artistjoinKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure T(Sender: TObject);
    procedure selaliaslistClick(Sender: TObject);
    procedure truecompClick(Sender: TObject);
    procedure genrelartistClick(Sender: TObject);
    procedure genreartistsClick(Sender: TObject);
    procedure Button19Click(Sender: TObject);
    procedure Button20Click(Sender: TObject);
    procedure Button21Click(Sender: TObject);
    procedure Button22Click(Sender: TObject);
    procedure Button23Click(Sender: TObject);
    procedure parentUIDChange(Sender: TObject);
    procedure Button26Click(Sender: TObject);
    procedure Button24Click(Sender: TObject);
    procedure parentUIDKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure GenreOverrideClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure chkcdrflagClick(Sender: TObject);
    procedure generatebuttonClick(Sender: TObject);
    procedure autopromptClick(Sender: TObject);
    procedure Button10Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  LabelDiscoGraphyEditor: TLabelDiscoGraphyEditor;
  l_theartist: RecordLabels.IXMLReleaseArtistEntryType;
  thelabeldiscog: RecordLabels.IXMLPredefDiscoGraphyType;
  l_thegenrelease: RecordLabels.IXMLGeneratedReleaseType;
  l_thegendisc: RecordLabels.IXMLGeneratedDiscType;
  l_thegentrack: RecordLabels.IXMLGeneratedTrackType;
  dgcurrenttotallength: integer;

procedure rldgupdatemaxdisclength;
procedure rldgUpdatediscruntime;
function RLGetPregenReleaseArtist(rel: RecordLabels.IXMLGeneratedReleaseType;
  Data: RecordLabels.IXMLReleaseArtistsType): string;
procedure RL_UpdateDiscoGMain;
procedure RL_UpdateDiscoGSel;
procedure UpdateAliases(fromListclick: boolean = False);
procedure LabelDiscoGListArtistAliases(band: IXMLBandType);
procedure UpdatePregenArtists;
procedure AutoGenerateArtist(artistname: string; genre: string);
function FindReleaseInfoByUID(uid: string): string;

implementation

uses MainFOrm, DataEditor, Editor_DiscoGSReleaseImporter,
  customtracks, VFSLoadImage, XMLIntf, Editor_DiscoGSArtistImport,
  Game_WaitScreen, DBXLoader, DiscoGSNewInporter;

function GetProportionalHeight(originalheight, originalwidth: integer;
  Width: integer): integer;

var
  scale: extended;
  newwidth: integer;
  newheight: integer;
begin
  newwidth := Width;
  scale := newwidth / originalwidth;
  debug('Image scale: ' + format('%0.3f', [scale]));
  newheight := round(originalheight * scale);
  debug('Image resize: ' + IntToStr(originalwidth) + 'x' +
    IntToStr(originalheight) + ' => ' + IntToStr(Width) + 'x' +
    IntToStr(newheight));
  Result := newheight;
end;

procedure ExecuteResample(const DestBmp: TBitmap32;
  const newwidth, newheight: integer; const Options: TResamplingOptions);
var
  R: TCustomResampler;
  KR: TKernelResampler;
  SrcBmp: TBitmap32;
begin
  SrcBmp := TBitmap32.Create;
  try
    SrcBmp.Assign(DestBmp);
    SrcBmp.DrawMode := dmBlend;
    SrcBmp.WrapMode := Options.WrapMode;

    DestBmp.Width := newwidth;
    DestBmp.Height := newheight;

    case Options.Resampler of
      rsNearest:
        R := TNearestResampler.Create(SrcBmp);
      rsLinear:
        R := TLinearResampler.Create(SrcBmp);
      rsDraft:
        R := TDraftResampler.Create(SrcBmp);

      rsKernel:
        begin
          R := TKernelResampler.Create(SrcBmp);
          KR := TKernelResampler(R);

          case Options.Kernel of
            ksBox:
              KR.Kernel := TBoxKernel.Create;
            ksLinear:
              KR.Kernel := TLinearKernel.Create;
            ksCosine:
              KR.Kernel := TCosineKernel.Create;
            ksSpline:
              KR.Kernel := TSplineKernel.Create;
            ksCubic:
              KR.Kernel := TCubicKernel.Create;
            ksMitchell:
              KR.Kernel := TMitchellKernel.Create;
            ksLanczos:
              KR.Kernel := TLanczosKernel.Create;
            ksGaussian:
              KR.Kernel := TGaussianKernel.Create;
            ksBlackman:
              KR.Kernel := TBlackmanKernel.Create;
            ksHann:
              KR.Kernel := THannKernel.Create;
            ksHamming:
              KR.Kernel := THammingKernel.Create;
            ksSinsh:
              KR.Kernel := TSinshKernel.Create;
            ksHermite:
              KR.Kernel := THermiteKernel.Create;
          end;

          KR.KernelMode := Options.KernelMode;
          KR.TableSize := Options.TableSize;
        end;
    end;

    TCustomResampler(SrcBmp.Resampler).PixelAccessMode :=
      Options.PixelAccessMode;
    DestBmp.Draw(DestBmp.Canvas.ClipRect, SrcBmp.Canvas.ClipRect, SrcBmp);
  finally
    SrcBmp.Free;
  end;
end; { ExecuteResampler }

procedure UpdateMediaTypesRestricted(thelabel: IXMLRecordLabelType);
var
  j, i: integer;
begin
  LabelDiscoGraphyEditor.pregenformat.Items.Clear;

  for i := 0 to releasetypes.Count - 1 do
  begin

    for j := 0 to releasetypes.ReleaseFormat[i].Subtypes.Count - 1 do
    begin
      if (releasetypes.ReleaseFormat[i].DisplayName = 'CD') and
        (thelabel.ReleaseSettings.Cd = True) then
      begin
        LabelDiscoGraphyEditor.pregenformat.Items.Add
          (releasetypes.ReleaseFormat[i].DisplayName + ' / ' +
          releasetypes.ReleaseFormat[i].Subtypes.Subtype[j].Text);
      end;
      if (releasetypes.ReleaseFormat[i].DisplayName = 'Digital') and
        (thelabel.ReleaseSettings.Digital = True) then
      begin
        LabelDiscoGraphyEditor.pregenformat.Items.Add
          (releasetypes.ReleaseFormat[i].DisplayName + ' / ' +
          releasetypes.ReleaseFormat[i].Subtypes.Subtype[j].Text);
      end;
      if (releasetypes.ReleaseFormat[i].DisplayName = 'Vinyl') and
        (thelabel.ReleaseSettings.Vinyl = True) then
      begin
        LabelDiscoGraphyEditor.pregenformat.Items.Add
          (releasetypes.ReleaseFormat[i].DisplayName + ' / ' +
          releasetypes.ReleaseFormat[i].Subtypes.Subtype[j].Text);
      end;

    end;

  end;

  /// for I:=0 to

end;

procedure UpdatePregenArtists;
var
  T: integer;
begin
  LabelDiscoGraphyEditor.genrelartist.Items.Clear;

  for T := 0 to predefartists.Count - 1 do
  begin
    if (LabelDiscoGraphyEditor.genreartists.Checked = True) then
    begin

      if (predefartists.band[T].BandMainGenre = therecordlabel.
        ReleasesMainGenre) and
        (predefartists.band[T].BandSubGenre = therecordlabel.ReleasesSubGenre)
      then
      begin
        LabelDiscoGraphyEditor.genrelartist.Items.Add
          (predefartists.band[T].Name);
      end;
    end
    else
      LabelDiscoGraphyEditor.genrelartist.Items.Add(predefartists.band[T].Name);

  end;

end;

procedure RL_UpdateDiscoGSel;
var
  T: integer;
  artist: string;
begin
  if LabelDiscoGraphyEditor.discoglist.ItemIndex = -1 then
    exit;
  artist := RLGetPregenReleaseArtist(l_thegenrelease,
    l_thegenrelease.ReleaseArtists);

  LabelDiscoGraphyEditor.discoglist.Items
    [LabelDiscoGraphyEditor.discoglist.ItemIndex] := artist + ' - ' +
    l_thegenrelease.Title + ' [' + l_thegenrelease.RecordLabel + '] (' +
    IntToStr(yearof(strtodatetime(l_thegenrelease.ReleaseTriggerDate))) + ')';

end;

procedure RL_UpdateDiscoGMain;
var
  T: integer;
  artist: string;
begin
  LabelDiscoGraphyEditor.discoglist.Items.Clear;
  for T := 0 to thelabeldiscog.Count - 1 do
  begin
    artist := RLGetPregenReleaseArtist(thelabeldiscog.GeneratedRelease[T],
      thelabeldiscog.GeneratedRelease[T].ReleaseArtists);

    LabelDiscoGraphyEditor.discoglist.Items.Add
      (artist + ' - ' + thelabeldiscog.GeneratedRelease[T].Title + ' [' +
      thelabeldiscog.GeneratedRelease[T].RecordLabel + '] (' +
      IntToStr(yearof(strtodatetime(thelabeldiscog.GeneratedRelease[T]
      .ReleaseTriggerDate))) + ')');
  end;

end;

{$R *.dfm}

procedure TLabelDiscoGraphyEditor.Button6Click(Sender: TObject);
var
  T: integer;
  discogstemp: IXMLResp;
  labelind: integer;
  labelwasnew: boolean;
  artistlist: TStrings;
begin

  discogsnewimporter.showmodal;
  if discogsnewimporter.modalresult = mrOk then
  begin
    debug('Importing!');
    artistlist := TStringlist.Create;
    labelind := frmdbx.lstlabels.ItemIndex;
    for T := 0 to frmdbx.chklstreleases.Items.Count - 1 do
    begin
      if frmdbx.chklstreleases.Checked[T] = True then
      begin
      //  debug('Fetching ' + frmdbx.chklstreleases.Items[T]);
      //  discogstemp := GenerateDiscoGSReleaseXML(labels[labelind].releases[T]);
      //  debug('importing to label');
     //   label_DiscoGSImportRelease(therecordlabel, discogstemp, labelwasnew,
     //     artistlist);
      //  debug('Done!');
        RL_UpdateDiscoGMain;
      end;
    end;
  end;

end;

procedure TLabelDiscoGraphyEditor.Button2Click(Sender: TObject);
begin
  thelabeldiscog.Delete(discoglist.ItemIndex);
  RL_UpdateDiscoGMain;
end;

function generatetracklist(therel: IXMLGeneratedReleaseType): string;
var
  thestrings: TStringlist;
  z, Y: integer;
  thedisc: IXMLGeneratedDiscType;
begin
  thestrings := TStringlist.Create;

  if therel.TracksContainer.Count > 0 then
  begin

    for z := 0 to therel.TracksContainer.Count  - 1 do
    begin
      thestrings.Add('CD ' + IntToStr(z + 1) + ':');
      thestrings.Add('');
      for Y := 0 to therel.TracksContainer.GeneratedDisc[z]
        .GeneratedTrack.Count - 1 do
      begin
        thestrings.Add(format('%0.2d. %s',
          [Y + 1, therel.TracksContainer.GeneratedDisc[z].GeneratedTrack
          [Y].Text]));
      end;
      thestrings.Add('');
    end;
  end;
  Result := thestrings.Text;
end;

procedure updatetracks(disc: integer);
var
  Y: integer;
begin
  LabelDiscoGraphyEditor.gentracklist.Clear;
  if l_thegenrelease.TracksContainer.Count > 0 then
  begin
    for Y := 0 to l_thegenrelease.TracksContainer.GeneratedDisc[disc]
      .GeneratedTrack.Count - 1 do
    begin
      LabelDiscoGraphyEditor.gentracklist.Items.Add
        (format('%0.2d. %s (%s)',
        [Y + 1, l_thegenrelease.TracksContainer.GeneratedDisc[disc]
        .GeneratedTrack[Y].Text,
        FormatDuration(l_thegenrelease.TracksContainer.GeneratedDisc[disc]
        .GeneratedTrack[Y].Len)]));
    end;
  end;

end;

procedure DiscoGListArtistAliases(theband: IXMLBandType);
var
  u: integer;
begin
  if theband.Alt_Aliases.Count > 0 then
    LabelDiscoGraphyEditor.genrelalias.Enabled := True
  else
    LabelDiscoGraphyEditor.genrelalias.Enabled := False;
  LabelDiscoGraphyEditor.genrelalias.Items.Clear;
  for u := 0 to theband.Alt_Aliases.Count - 1 do
  begin
    LabelDiscoGraphyEditor.genrelalias.Items.Add
      (theband.Alt_Aliases.Alias[u].Text);
  end;

end;

procedure updatereldiscs;
var
  Y: integer;
begin
  LabelDiscoGraphyEditor.gencdlist.Clear;
  for Y := 0 to l_thegenrelease.TracksContainer.Count - 1 do
  begin
    LabelDiscoGraphyEditor.gencdlist.Items.Add(IntToStr(Y + 1));
  end;

end;

function RLGetPregenReleaseArtistGlobal
  (rel: RecordLabels.IXMLGeneratedReleaseType;
  Data: RecordLabels.IXMLReleaseArtistsType; theband: IXMLBandType): string;
var
  Y: integer;
begin
  Result := '';
  if rel.IsTrueVA then
  begin
    Result := 'Various Artists';
    exit;
  end;

  if Data <> nil then
  begin
    if Data.Count > 0 then
    begin
      for Y := 0 to Data.Count - 1 do
      begin
        Result := Result + Data.ReleaseArtistData[Y].Text;
        if (Data.ReleaseArtistData[Y].Join = '') and (Y < Data.Count - 1) then
          Result := Result + ', '
        else if Data.ReleaseArtistData[Y].Join <> '' then
        begin
          Result := Result + ' ';
          Result := Result + Data.ReleaseArtistData[Y].Join;
        end;
        if (Data.ReleaseArtistData[Y].Join <> '') and (Y < Data.Count - 1) then
          Result := Result + ' ';

      end;
    end
    else
    begin
      if rel.UseAlias = True then
        Result := rel.ReleaseAlias
      else
        Result := theband.Name;
    end;

  end
  else
  begin
    debug('DATA = NIL!');

  end;

end;

procedure CheckImage(Name: string; image: TImage);
begin

  if Name <> '' then
  begin
    debug('CheckImage: ' + name);
    // Check for local copy first
    if vfs_mod_file_exists('GFX\CoverImages\' + Name) = False then
    begin
      debug('File is not in packfile, checking locally');
      if fileexists(gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages\' +
        Name) then
      begin
        debug('It exists! Assigning it');
        image.picture.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
          '\GFX\CoverImages\' + Name);
      end;

    end
    else
      LoadImageFromVFS('GFX\CoverImages\' + Name, image.picture);
  end
  else
    image.picture.Assign(nil);

end;

function RLGetPregenReleaseArtist(rel: RecordLabels.IXMLGeneratedReleaseType;
  Data: RecordLabels.IXMLReleaseArtistsType): string;
var
  Y: integer;
begin
  Result := '';
  if rel.IsTrueVA then
  begin
    Result := 'Various';
    exit;
  end;

  if Data <> nil then
  begin
    if Data.Count > 0 then
    begin
      for Y := 0 to Data.Count - 1 do
      begin
        Result := Result + Data.ReleaseArtistData[Y].Text;
        if (Data.ReleaseArtistData[Y].Join = '') and (Y < Data.Count - 1) then
          Result := Result + ', '
        else if Data.ReleaseArtistData[Y].Join <> '' then
        begin
          Result := Result + ' ';
          Result := Result + Data.ReleaseArtistData[Y].Join;
        end;
        if (Data.ReleaseArtistData[Y].Join <> '') and (Y < Data.Count - 1) then
          Result := Result + ' ';

      end;
    end
    else
    begin
      if rel.UseAlias = True then
        Result := rel.ReleaseAlias
      else
        Result := rel.artist;
    end;

  end
  else
  begin
    debug('DATA = NIL!');

  end;

end;

procedure RefreshReleaseArtistList;
var
  u: integer;
begin
  LabelDiscoGraphyEditor.relartistlist.Items.Clear;
  for u := 0 to l_thegenrelease.ReleaseArtists.Count - 1 do
  begin
    LabelDiscoGraphyEditor.relartistlist.Items.Add
      (l_thegenrelease.ReleaseArtists.ReleaseArtistData[u].Text);
  end;

end;

procedure TLabelDiscoGraphyEditor.discoglistClick(Sender: TObject);
var
  reclabelind: integer;
  artistind: integer;
  foundwithalias: boolean;
  aliasind: integer;
  bandtemp: IXMLBandType;
begin
  if discoglist.ItemIndex = -1 then
    exit;

  l_thegenrelease := thelabeldiscog.GeneratedRelease[discoglist.ItemIndex];
  pregentitle.Text := l_thegenrelease.Title;
  if l_thegenrelease.IsTrueVA = True then
  begin
    genrelartist.ItemIndex := -1;
    genrelartist.Text := '<< Various Artists >>';
  end;
  chkcdrflag.Checked := l_thegenrelease.CDrFlag;

  artistind := getartistindex(l_thegenrelease.artist, predefartists,
    foundwithalias, aliasind);
  if (artistind <> -1) and (l_thegenrelease.artist <> '') then
  begin
    bandtemp := predefartists.band[artistind];

    genrelartist.ItemIndex := genrelartist.Items.IndexOf(bandtemp.Name);
    DiscoGListArtistAliases(bandtemp);
    if foundwithalias = True then
      genrelalias.ItemIndex := genrelalias.Items.IndexOf
        (l_thegenrelease.artist);
  end
  else
  begin

    debug('Unable to find artist name "' + l_thegenrelease.artist + '"');
  end;

  RefreshReleaseArtistList;
  if getrecordlabelindex(l_thegenrelease.RecordLabel, PreDefRecordLabels) = -1
  then
  begin

    Button9.Enabled := False;
    warninglabel.Visible := True;
    pregenreclabel.Enabled := False;
    pregenreclabel.Text := '<Not found: ' + l_thegenrelease.RecordLabel + '>';
    chooselabel.Enabled := True;
  end
  else
  begin

    reclabelind := getrecordlabelindex(l_thegenrelease.RecordLabel,
      PreDefRecordLabels);

    UpdateMediaTypesRestricted(PreDefRecordLabels[reclabelind]);

    Button9.Enabled := True;
    pregenreclabel.Enabled := True;
    warninglabel.Visible := False;
    chooselabel.Enabled := False;

  end;

  CheckImage(l_thegenrelease.CoverFront, Image1);
  CheckImage(l_thegenrelease.Coverback, Image2);

  reluid.Text := l_thegenrelease.ReleaseUID;
  parentUID.Text := l_thegenrelease.ReleaseParentUID;

  numpasses.Text := IntToStr(l_thegenrelease.NumPressings);
  numitems.Text := IntToStr(l_thegenrelease.PressingLimit);

  relnotes.Text := l_thegenrelease.ReleaseNotes;
  relnotes.Text := stringreplace(relnotes.Text, #10, #13#10, [rfReplaceAll]);
  isvarel.Checked := l_thegenrelease.IsVA;
  truecomp.Checked := l_thegenrelease.IsTrueVA;

  pregenreclabel.ItemIndex := pregenreclabel.Items.IndexOf
    (l_thegenrelease.RecordLabel);
  pregenusealias.Checked := l_thegenrelease.UseAlias;
  if (l_thegenrelease.ReleaseAlias <> '') and (l_thegenrelease.UseAlias = False)
  then
  begin
    debug('USEALIAS FLAG IS NOT SET EVEN IF VITTU USING "' +
      l_thegenrelease.ReleaseAlias + '"');
  end;

  if l_thegenrelease.UseAlias = False then
    genrelalias.ItemIndex := -1
  else
  begin
    genrelalias.ItemIndex := genrelalias.Items.IndexOf
      (l_thegenrelease.ReleaseAlias);
  end;
  pregengenre.ItemIndex := pregengenre.Items.IndexOf
    (l_thegenrelease.ReleaseGenre);
  if pregengenre.ItemIndex = -1 then
  begin
    debug('HOMO VITTU GENRE ' + l_thegenrelease.ReleaseGenre);
  end;
  pregenreldate.Text := l_thegenrelease.ReleaseTriggerDate;

  if l_thegenrelease.ReleaseFormat = '' then
  begin
    debug('WARNING: Release format is null');
    pregenformat.ItemIndex := -1;
    pregenformat.Text := '<< null format >>';
  end;

  pregenformat.ItemIndex := pregenformat.Items.IndexOf
    (l_thegenrelease.ReleaseFormat);

  if ReturnFirstStringFromPath(l_thegenrelease.ReleaseFormat) <> 'Digital' then
    ManufacturingPage.TabVisible := True
  else
    ManufacturingPage.TabVisible := False;

  updatereldiscs;
  updatetracks(0);
  if l_thegenrelease.TracksContainer.Count > 0 then
  begin
    l_thegendisc := l_thegenrelease.TracksContainer.GeneratedDisc[0];
    if tracklisttab.Focused = True then
    begin
      gencdlist.ItemIndex := 0;
      gencdlist.SetFocus;
    end;
  end;

end;

procedure TLabelDiscoGraphyEditor.pregentitleKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  l_thegenrelease.Title := pregentitle.Text;
  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.pregenreclabelClick(Sender: TObject);
var
  reclabelind: integer;
begin
  l_thegenrelease.RecordLabel := pregenreclabel.Text;

  reclabelind := getrecordlabelindex(l_thegenrelease.RecordLabel,
    PreDefRecordLabels);
  if reclabelind <> -1 then
  begin
    if PreDefRecordLabels.RecordLabel[reclabelind].LabelDefunctDate <> '' then
    begin
      debug('Label defunct date ' + PreDefRecordLabels.RecordLabel[reclabelind]
        .LabelDefunctDate);
      pregenreldate.MaxDate :=
        StrToDate(PreDefRecordLabels.RecordLabel[reclabelind].LabelDefunctDate);

    end
    else
    begin
      debug('No maximum date!');
      pregenreldate.MaxDate := 0;
    end;

    pregenreldate.MinDate :=
      StrToDate(PreDefRecordLabels.RecordLabel[reclabelind].FoundedDate);

    UpdateMediaTypesRestricted(PreDefRecordLabels[reclabelind]);

  end;

  if getrecordlabelindex(l_thegenrelease.RecordLabel, PreDefRecordLabels) = -1
  then
  begin
    Button9.Enabled := False;
    warninglabel.Visible := True;
    pregenreclabel.Enabled := False;
    pregenreclabel.Text := '<Not found: ' + l_thegenrelease.RecordLabel + '>';
    chooselabel.Enabled := True;
  end
  else
  begin
    Button9.Enabled := True;
    pregenreclabel.Enabled := True;
    warninglabel.Visible := False;
    chooselabel.Enabled := False;
  end;

  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.pregenusealiasClick(Sender: TObject);
begin

  l_thegenrelease.UseAlias := pregenusealias.Checked;

  if l_thegenrelease.UseAlias = False then
    l_thegenrelease.ReleaseAlias := '';

  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.pregengenreClick(Sender: TObject);
begin
  l_thegenrelease.ReleaseGenre := pregengenre.Text;
end;

procedure rldgupdatemaxdisclength;
var
  mediaindex, subindex: integer;
  main, searchformat: string;
begin

  searchformat := l_thegenrelease.ReleaseFormat;
  main := copy(searchformat, 1, pos('/', searchformat) - 2);
  searchformat := copy(searchformat, pos('/', searchformat) + 2,
    length(searchformat));
  subindex := getmediatypeindex(main, searchformat, mediaindex);
  LabelDiscoGraphyEditor.maxlength.Caption := '/ [ ' + FormatDurationHourMinSec
    (releasetypes.ReleaseFormat[mediaindex].Subtypes.Subtype[subindex]
    .Maxdiscdurationsecs) + ' ]';
  if dgcurrenttotallength > releasetypes.ReleaseFormat[mediaindex]
    .Subtypes.Subtype[subindex].Maxdiscdurationsecs then
    LabelDiscoGraphyEditor.runtimelab.Font.Color := clRed
  else
    LabelDiscoGraphyEditor.runtimelab.Font.Color := clBlack;
end;

procedure TLabelDiscoGraphyEditor.pregenformatClick(Sender: TObject);
begin
  l_thegenrelease.ReleaseFormat := pregenformat.Text;
  if ReturnFirstStringFromPath(l_thegenrelease.ReleaseFormat) <> 'Digital' then
    ManufacturingPage.TabVisible := True
  else
    ManufacturingPage.TabVisible := False;
  rldgupdatemaxdisclength;
end;

procedure TLabelDiscoGraphyEditor.gencdlistClick(Sender: TObject);
begin
  if gencdlist.ItemIndex = -1 then
    exit;
  edittracks.Enabled := True;
  generatetracks.Enabled := True;
  l_thegendisc := l_thegenrelease.TracksContainer.GeneratedDisc
    [gencdlist.ItemIndex];

  updatetracks(gencdlist.ItemIndex);
  rldgUpdatediscruntime;
  rldgupdatemaxdisclength;
  cdmixflag.Checked := l_thegendisc.CDMixed;

end;

procedure TLabelDiscoGraphyEditor.Button9Click(Sender: TObject);
begin
  LabelGeneratePredefinedRelease(l_thegenrelease, predefreleases, predefartists,
    predefsongs, PreDefRecordLabels);
  UpdateReleaseCache(PreDefRecordLabels, predefreleases);
  updatepredefsongs;
  RefreshReleases;
end;

// Automatic generation of artist that was not found in the database
// easier to mass import releases from discogs and edit the info later
// by going through them one by one on DiscoGS

procedure AutoGenerateArtist(artistname: string; genre: string);
var
  newband: IXMLBandType;
  newartist: IXMLArtistType;
  cnt: integer;
  X, s: integer;
  yearlist: array of integer;
  yearlistcnt: integer;
  acountry: integer;
  filecount, z, ind, Y: integer;
  labelwasnew: boolean;
  discogstemp: IXMLResp;
  maingenre, subgenre: string;
begin

  maingenre := ReturnFirstStringFromPath(genre);
  subgenre := returnsecondstringfrompath(genre);
  if getartistindex(artistname) <> -1 then
  begin
    debug('Already exists: ' + artistname + ', exit!');
    exit;
  end
  else
    newband := predefartists.Add;

  newband.Name := artistname;
  newband.BandMainGenre := maingenre;
  newband.BandSubGenre := subgenre;
  newband.BandFixedSubGenre := True;
  newband.VocalistOnlyFlag := False;
  newband.SoloProject := 1;
  newband.IsPlayerBand := False;
  newband.PreferAliases := False;
  // newband.BandStartYear :=
  // StrToInt(inputbox('Start year', 'Enter which year the band "' +
  // newband.Name + '" was started:', ''));
  newband.BandStartYear := 2000;
  newband.Cash := 1500 + random(2500);
  newband.ExcludeMainAliasFromWebsite := False;
  newband.BandBiographyText := 'AUTO_GENERATED_ARTIST';
  newband.UseCustomNames := False;
  // set this for the predefined bands
  newband.BandFame := 0;
  // debug('Assuming solo project since 1 member is listed.');
  newband.SoloProject := 1;
  newartist := newband.Members.Add;
  newartist.gender := 'male';
  acountry := getcountryindex('United States');

  artistname := Generatefirstname(newartist.gender,
    country.country[acountry].Countryid) + ' ' +
    Generatelastname(newartist.gender, country.country[acountry].Lastnamesid);
  debug('Generated name as ' + artistname);
  newartist := xmlgenerateartist(newband.BandStartYear, 'United States', '');
  newartist.FirstName := extractword(1, artistname, [' ']);
  newartist.LastName := extractword(2, artistname, [' ']);
  newartist.gender := DetectGenderFromFirstName(newartist.FirstName);
  newartist.Handle := newartist.FirstName;
  newartist.Email := '';
  // City should be set manually
  newartist.City := '';
  newartist.country := '';

  UpdatePreDefBands;
  UpdateArtistCache(predefartists);

end;

procedure TLabelDiscoGraphyEditor.isvarelClick(Sender: TObject);
begin
  l_thegenrelease.IsVA := isvarel.Checked;
end;

procedure TLabelDiscoGraphyEditor.gentracklistClick(Sender: TObject);
begin
  l_thegentrack := l_thegendisc.GeneratedTrack[gentracklist.ItemIndex];
  gencurtitle.Text := l_thegentrack.Text;
  gencurdur.Text := IntToStr(l_thegentrack.Len);
  remixer.Text := l_thegentrack.remixer;
  feat.Text := l_thegentrack.Featuring;
  gentrkartist.Text := l_thegentrack.artist;
  genartistjoin.Text := l_thegentrack.artistjoin;
  if l_thegentrack.GenreOverride = '' then
    GenreOverride.ItemIndex := 0
  else
    GenreOverride.ItemIndex := GenreOverride.Items.IndexOf
      (l_thegentrack.GenreOverride);

end;

procedure TLabelDiscoGraphyEditor.Button1Click(Sender: TObject);
begin
  l_thegenrelease := thelabeldiscog.Add;
  l_thegenrelease.Title := '<New release>';
  l_thegenrelease.UseAlias := False;
  l_thegenrelease.IsVA := False;
  l_thegenrelease.IsTrueVA := False;
  l_thegenrelease.CDrFlag := False;
  l_thegenrelease.RecordLabel := therecordlabel.Name;
  l_thegenrelease.PressingLimit := -1;
  l_thegenrelease.NumPressings := -1;
  l_thegenrelease.ReleaseGenre := therecordlabel.ReleasesMainGenre + ' / ' +
    therecordlabel.ReleasesSubGenre;
  l_thegenrelease.ReleaseTriggerDate := '1.1.2000';
  RL_UpdateDiscoGMain;

end;

procedure TLabelDiscoGraphyEditor.Button4Click(Sender: TObject);
begin
  l_thegendisc := l_thegenrelease.TracksContainer.Add;
  l_thegendisc.CDMixed := False;
  updatereldiscs;
end;

procedure rldgUpdatediscruntime;
var
  Y: integer;
  total: integer;
begin
  total := 0;
  for Y := 0 to l_thegendisc.GeneratedTrack.Count - 1 do
  begin
    Inc(total, l_thegendisc.GeneratedTrack.Items[Y].Len);
  end;
  LabelDiscoGraphyEditor.runtimelab.Caption := '[ ' + FormatDurationHourMinSec
    (total) + ' ]';
  dgcurrenttotallength := total;
end;

procedure dgupdatemaxdisclength;
var
  mediaindex, subindex: integer;
  main, searchformat: string;
begin

  searchformat := l_thegenrelease.ReleaseFormat;
  main := copy(searchformat, 1, pos('/', searchformat) - 2);
  searchformat := copy(searchformat, pos('/', searchformat) + 2,
    length(searchformat));
  subindex := getmediatypeindex(main, searchformat, mediaindex);
  LabelDiscoGraphyEditor.maxlength.Caption := '/ [ ' + FormatDurationHourMinSec
    (releasetypes.ReleaseFormat[mediaindex].Subtypes.Subtype[subindex]
    .Maxdiscdurationsecs) + ' ]';
  if dgcurrenttotallength > releasetypes.ReleaseFormat[mediaindex]
    .Subtypes.Subtype[subindex].Maxdiscdurationsecs then
    LabelDiscoGraphyEditor.runtimelab.Font.Color := clRed
  else
    LabelDiscoGraphyEditor.runtimelab.Font.Color := clBlack;
end;

function BuildTrackEntry(trak: RecordLabels.IXMLGeneratedTrackType): string;
begin

  Result := '';

  Result := trak.Text + ' / ' + FormatDurationNoLeadingZero(trak.Len);

  if (trak.Featuring <> '') and (trak.remixer = '') then
    Result := Result + ' / ' + 'null';

  if trak.remixer <> '' then
    Result := Result + ' / ' + trak.remixer;

  if trak.Featuring <> '' then
    Result := Result + ' / ' + trak.Featuring;

end;

procedure TLabelDiscoGraphyEditor.edittracksClick(Sender: TObject);
var
  foundalias: boolean;
  aliasind, artistind, T: integer;
  length, bpm: integer;
begin
cust_genre := l_Thegenrelease.ReleaseGenre;
cust_artist := RLGetPregenReleaseArtist(l_thegenrelease, l_thegenrelease.ReleaseArtists);
cust_title := l_thegenrelease.Title;
  form17.memo1.Clear;
  for T := 0 to l_thegendisc.GeneratedTrack.Count - 1 do
  begin

    form17.memo1.Lines.Add(BuildTrackEntry(l_thegendisc.GeneratedTrack[T]));

  end;

  form17.showmodal;
  if form17.modalresult = mrOk then
  begin
    case MessageDlg('Clear existing tracklist?', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
        l_thegendisc.GeneratedTrack.Clear;
    end;
    for T := 0 to form17.memo1.Lines.Count - 1 do
    begin
      l_thegentrack := l_thegendisc.GeneratedTrack.Add;
      l_thegentrack.Text := ReturnFirstStringFromPath(form17.memo1.Lines[T]);
      if returnsecondstringfrompath(form17.memo1.Lines[T]) = '' then
      begin
        debug('No length! Generating one...');
        GenerateSongStatsFromGenreautofind(pregengenre.Text, length, bpm);
        l_thegentrack.Len := length;
      end
      else
      begin
     //   l_thegentrack.Len := TrackLengthFromStringToSecs
      //    (returnsecondstringfrompath(form17.memo1.Lines[T]));
        if l_thegentrack.Len = 0 then
        begin
          GenerateSongStatsFromGenreautofind(pregengenre.Text, length, bpm);
          l_thegentrack.Len := length;

        end;
      end;
      // null if not present
      if returnthirdstringfrompath(form17.memo1.Lines[T]) = 'null' then
        l_thegentrack.remixer := ''
      else
        l_thegentrack.remixer := returnthirdstringfrompath
          (form17.memo1.Lines[T]);

      l_thegentrack.Featuring := ReturnStringFromPath(form17.memo1.Lines[T], 4);
      if pos(' - ', form17.memo1.Lines[T]) <> 0 then
      begin
        debug('Checking artist name ' + SongExtractArtist(l_thegentrack.Text) +
          ' validity');
        artistind := getartistindex(SongExtractArtist(l_thegentrack.Text),
          predefartists, foundalias, aliasind);
        if artistind = -1 then
        begin
          MessageDlg(format('Error: Could not find artistname %s',
            [SongExtractArtist(l_thegentrack.Text)]), mtWarning, [mbOK], 0);
          debug('Failed!');
        end
        else
        begin
          debug('OK! artist_index=' + IntToStr(artistind));
          if foundalias = True then
            debug('This is an alias of ' + predefartists.band[artistind].Name);

        end;

      end;

      if l_thegentrack.remixer <> '' then
      begin
        debug('Artist validation -> ' + l_thegentrack.remixer);
        if getartistindex(l_thegentrack.remixer) = -1 then
        begin
          MessageDlg(format('Error: Could not find remixer %s',
            [l_thegentrack.remixer]), mtWarning, [mbOK], 0);
          debug('Failed!');
        end
        else
          debug('OK!');
      end;

    end;

    updatetracks(gencdlist.ItemIndex);
    rldgUpdatediscruntime;
    rldgupdatemaxdisclength;
  end;

end;

procedure TLabelDiscoGraphyEditor.chooselabelClick(Sender: TObject);
begin
  pregenreclabel.Enabled := True;
end;

procedure TLabelDiscoGraphyEditor.gencurdurKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if gencurdur.Text <> '' then
    l_thegentrack.Len := StrToInt(gencurdur.Text);

  LabelDiscoGraphyEditor.gentracklist.Items
    [LabelDiscoGraphyEditor.gentracklist.ItemIndex] :=
    format('%0.2d. %s (%s)', [LabelDiscoGraphyEditor.gentracklist.ItemIndex + 1,
    l_thegentrack.Text, FormatDuration(l_thegentrack.Len)]);
  rldgUpdatediscruntime;

end;

procedure TLabelDiscoGraphyEditor.remixerKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  l_thegentrack.remixer := remixer.Text;
end;

procedure TLabelDiscoGraphyEditor.gencurtitleKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  l_thegentrack.Text := gencurtitle.Text;
  LabelDiscoGraphyEditor.gentracklist.Items
    [LabelDiscoGraphyEditor.gentracklist.ItemIndex] :=
    format('%0.2d. %s (%s)', [LabelDiscoGraphyEditor.gentracklist.ItemIndex + 1,
    l_thegentrack.Text, FormatDuration(l_thegentrack.Len)]);

end;

procedure TLabelDiscoGraphyEditor.genrelaliasClick(Sender: TObject);
var
  aliasind: integer;
  thealias: IXMLAliasType;
  artind: integer;
  theband: IXMLBandType;
begin
  artind := getartistindex(l_thegenrelease.artist);
  if artind = -1 then
  begin
    debug('Homo vittu paska saatana CANNOT HOMO PERSE FIND VITTU PERKELE ' +
      l_thegenrelease.artist);
  end;
  theband := predefartists.band[artind];
  l_thegenrelease.ReleaseAlias := genrelalias.Text;
  aliasind := GetArtistAliasIndex(l_thegenrelease.ReleaseAlias, theband);
  if aliasind <> -1 then
  begin
    thealias := theband.Alt_Aliases.Alias[aliasind];
    if thealias.Diff_genre = True then
    begin
      pregengenre.ItemIndex := pregengenre.Items.IndexOf
        (thealias.GenreOverride);
      pregengenreClick(nil);
    end
    else
      pregengenre.ItemIndex := pregengenre.Items.IndexOf(theband.BandMainGenre +
        ' / ' + theband.BandSubGenre);

  end;

  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.pregenreldateAcceptDate(Sender: TObject;
  var ADate: TDateTime; var Action: boolean);
begin
  l_thegenrelease.ReleaseTriggerDate := datetostr(ADate);
  RL_UpdateDiscoGSel;

  Action := True;
end;

procedure TLabelDiscoGraphyEditor.Button5Click(Sender: TObject);
begin
  l_thegenrelease.TracksContainer.Delete(gencdlist.ItemIndex);
  updatereldiscs;
end;

procedure TLabelDiscoGraphyEditor.relnotesKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  l_thegenrelease.ReleaseNotes := relnotes.Text;
end;

procedure TLabelDiscoGraphyEditor.cdmixflagClick(Sender: TObject);
begin
  l_thegendisc.CDMixed := cdmixflag.Checked;
end;

procedure TLabelDiscoGraphyEditor.autopromptClick(Sender: TObject);
var
  Lines: TStrings;
begin
  Lines := TStringlist.Create;
  Lines.Add('Generate a description for a release with the following notes:');
  Lines.Add('');

  Lines.Add('Artist: ' + RLGetPregenReleaseArtist(l_thegenrelease,
    l_thegenrelease.ReleaseArtists));
  Lines.Add('Title: ' + l_thegenrelease.Title);
  Lines.Add('Genre: ' + l_thegenrelease.ReleaseGenre);
  Lines.Add('Record label: ' + l_thegenrelease.RecordLabel);
  Lines.Add('Media type: ' + l_thegenrelease.ReleaseFormat);
  Lines.Add('');
  Lines.Add('');
  Lines.Add('Tracklist:');
  Lines.Add('');
  Lines.Add(generatetracklist(l_thegenrelease));
  Lines.Add('');
  Lines.Add('Description:');
  prompt.Text := Lines.Text;

end;

procedure TLabelDiscoGraphyEditor.Button10Click(Sender: TObject);
var
  i: integer;
var
  list: string;
begin
  list := '';
  for i := 0 to l_thegendisc.GeneratedTrack.Count - 1 do
  begin
    list := list + l_thegendisc.GeneratedTrack[i].Text;
    if i < l_thegendisc.GeneratedTrack.Count - 2 then
      list := list + ', ';
    if i = l_thegendisc.GeneratedTrack.Count - 2 then
      list := list + ' and ';

  end;
  Clipboard.AsText := list;
end;

procedure TLabelDiscoGraphyEditor.Button11Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages\');
  GFXLoader_RefreshVFSFolderList;
  GFXLoader_SetCurrentSelection(l_thegenrelease.CoverFront);
  form4.showmodal;
  if form4.modalresult = mrOk then
  begin
    // image1.picture.loadfromfile(globalphoto);
    LoadImageFromVFS(selectedfullname, Image1.picture);
    l_thegenrelease.CoverFront := selectedfilename;
  end;
end;

procedure TLabelDiscoGraphyEditor.Button12Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages\');
  GFXLoader_RefreshVFSFolderList;
  GFXLoader_SetCurrentSelection(l_thegenrelease.Coverback);
  form4.showmodal;
  if form4.modalresult = mrOk then
  begin
    // image1.picture.loadfromfile(globalphoto);
    LoadImageFromVFS(selectedfullname, Image2.picture);
    l_thegenrelease.Coverback := selectedfilename;
  end;
end;

procedure TLabelDiscoGraphyEditor.Button15Click(Sender: TObject);
begin
  thelabeldiscog.Clear;
  RL_UpdateDiscoGMain;
end;

procedure TLabelDiscoGraphyEditor.Button8Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to thelabeldiscog.Count - 1 do
  begin
    l_thegenrelease := thelabeldiscog.GeneratedRelease[u];
    LabelGeneratePredefinedRelease(l_thegenrelease, predefreleases,
      predefartists, predefsongs, PreDefRecordLabels);

    UpdateReleaseCache(PreDefRecordLabels, predefreleases);

  end;
  updatepredefsongs;
  RefreshReleases;
end;

procedure TLabelDiscoGraphyEditor.discoglistMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: integer);
begin
  if discoglist.ItemAtPos(Point(X, Y), True) = -1 then
  begin

    Image1.picture.Assign(nil);
    Image2.picture.Assign(nil);
    relnotes.Text := '';
    isvarel.Checked := False;
    pregenreclabel.ItemIndex := -1;
    pregenusealias.Checked := False;
    genrelalias.ItemIndex := -1;
    pregengenre.ItemIndex := -1;
    pregenreldate.Text := '';
    pregenformat.ItemIndex := -1;
    discoglist.ItemIndex := -1;
    gencdlist.Clear;
    gentracklist.Clear;
    pregentitle.Text := '';
    discoglist.ItemIndex := -1;
  end;
end;

procedure TLabelDiscoGraphyEditor.gencdlistMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: integer);
begin
  if gencdlist.ItemAtPos(Point(X, Y), True) = -1 then
  begin
    edittracks.Enabled := False;
    generatetracks.Enabled := False;

    gentracklist.Clear;
  end;

end;

procedure TLabelDiscoGraphyEditor.Button7Click(Sender: TObject);
var
  str: string;
begin
  if pregengenre.ItemIndex = -1 then
    exit;

  str := editorgeneratetrackname(l_thegenrelease.UseAlias,
    l_thegenrelease.ReleaseAlias, ReturnFirstStringFromPath(pregengenre.Text),
    l_thegenrelease.artist, predefartists, predefsongs);

  l_thegenrelease.Title := str;
  pregentitle.Text := str;
  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.generatebuttonClick(Sender: TObject);
var
  perfstarttime64, perffreq64: int64;
begin
 startoperationtimemeasurement(perfstarttime64, perffreq64);

  relnotes.Text := OllamaResponse.GenerateText(ollamamodel, prompt.text);
  l_thegenrelease.ReleaseNotes := relnotes.Text;
    endoperationtimemeasurement(perfstarttime64, perffreq64,
    'Text generation time: ');
end;

procedure TLabelDiscoGraphyEditor.generatetracksClick(Sender: TObject);
var
  length, bpm, Y: integer;
  numtocreate: integer;
  gentrk: RecordLabels.IXMLGeneratedTrackType;
begin
  numtocreate := StrToInt(inputbox('Request', 'Enter number of tracks', '0'));

  for Y := 0 to numtocreate - 1 do
  begin
    gentrk := l_thegendisc.GeneratedTrack.Add;
    gentrk.Text := editorgeneratetrackname(l_thegenrelease.UseAlias,
      l_thegenrelease.ReleaseAlias, ReturnFirstStringFromPath(pregengenre.Text),
      l_thegenrelease.artist, predefartists, predefsongs);

    // GenerateTrackNameEX(returnfirststringfrompath(pregengenre.Text));
    GenerateSongStatsFromGenreautofind(pregengenre.Text, length, bpm);
    gentrk.Len := length;
  end;
  updatetracks(gencdlist.ItemIndex);
end;

procedure SaveBitmap32ToJPEG(Src: TBitmap32; const Filename: string);
var
  JPEGImage: TJPEGImage;
  Bitmap: TBitmap;
begin
  JPEGImage := TJPEGImage.Create;
  try
    Bitmap := TBitmap.Create;
    try
      Bitmap.Assign(Src);
      JPEGImage.Assign(Bitmap);
    finally
      Bitmap.Free;
    end;

    // do additional operations on JPEGImage here...
    // e.g. JPEGImage.CompressionQuality
    JPEGImage.CompressionQuality := 90;

    JPEGImage.SaveToFile(Filename);
  finally
    JPEGImage.Free;
  end;
end;

procedure TLabelDiscoGraphyEditor.Button13Click(Sender: TObject);
var
  numfiles, T: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  SourceImage: TBitmap32;
  DestImage: TBitmap32;
  theitemindex, newheight: integer;
  newfilename: string;
  labelwasnew: boolean;
  newname, ext: string;
  Options: TResamplingOptions;
  smallimage, imagepath: string;
begin

  Options.Resampler := rsKernel;
  Options.Kernel := ksLanczos;
  Options.KernelMode := kmDynamic;

  dataloaded := False;
  numfiles := 0;
  if l_thegenrelease.ReleaseAlias <> '' then

    discogsreleaseimporter.Edit1.Text := l_thegenrelease.ReleaseAlias + ' - ' +
      l_thegenrelease.Title
  else
    discogsreleaseimporter.Edit1.Text := RLGetPregenReleaseArtist
      (l_thegenrelease, l_thegenrelease.ReleaseArtists) + ' - ' +
      l_thegenrelease.Title;
  discogsreleaseimporter.showmodal;
  if discogsreleaseimporter.modalresult = mrOk then
  begin

    theitemindex := discoglist.ItemIndex;
    newname := format('%s - %0.3d %s - %s',
      [therecordlabel.Name, theitemindex + 1,
      RLGetPregenReleaseArtist(l_thegenrelease, l_thegenrelease.ReleaseArtists),
      l_thegenrelease.Title]);
    newname := stringreplace(newname, ' ', '_', [rfReplaceAll]);
    newname := stringreplace(newname, '/', '_', [rfReplaceAll]);
    newname := stringreplace(newname, '&', 'and', [rfReplaceAll]);
    newname := stringreplace(newname, ':', '', [rfReplaceAll]);
    newname := stringreplace(newname, '\', '', [rfReplaceAll]);

    imagepath := gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages';
    debug('Images will be saved to ' + imagepath +
      ', using generated filename');
    for T := 0 to discogsreleaseimporter.CheckListBox1.Items.Count - 1 do
    begin
      if discogsreleaseimporter.CheckListBox1.Checked[T] = True then
      begin

        debug('grabbing larger image ' + ExtractUrlFileName
          (releaseinfo.Release.Images.image[T].Uri));
        HTMLGetImageToDir(releaseinfo.Release.Images.image[T].Uri,
          basedir + '\Data\Temp\DiscoGSImageTemp',
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri),
          'http://www.discogs.com/release/' + IntToStr(releaseinfo.Release.Id));
        FileCopy(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri),
          imagepath + '\' + ExtractUrlFileName(releaseinfo.Release.Images.image
          [T].Uri));
        debug('Performing resize...');
        SourceImage := TBitmap32.Create;
        SourceImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));
        DestImage := TBitmap32.Create;
        DestImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));

        ext := extractfileext(releaseinfo.Release.Images.image[T].Uri);
        newfilename := newname + ext;
        debug('Target filename: ' + newfilename);
        newheight := GetProportionalHeight(SourceImage.Height,
          SourceImage.Width, 256);
        debug('New height: 256x' + IntToStr(newheight));
        ExecuteResample(DestImage, 256, newheight, Options);
        SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
        smallimage := newfilename;
        SourceImage.Free;
        DestImage.Free;

        debug('Performing resize for large image...');
        SourceImage := TBitmap32.Create;
        SourceImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));
        DestImage := TBitmap32.Create;
        DestImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));
        ext := extractfileext(releaseinfo.Release.Images.image[T].Uri);
        newfilename := newname + '_Large' + ext;

        debug('Target filename: ' + newfilename);
        newheight := GetProportionalHeight(SourceImage.Height,
          SourceImage.Width, 512);
        debug('New height: 512x' + IntToStr(newheight));
        ExecuteResample(DestImage, 512, newheight, Options);
        SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
        SourceImage.Free;
        DestImage.Free;

        if deletefile(imagepath + '\' + ExtractUrlFileName
          (releaseinfo.Release.Images.image[T].Uri)) = True then
        begin
          debug('Source image successfully deleted');
        end
        else
          debug('Error deleting ' + imagepath + '\' +
            ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));

        Inc(numfiles);
      end;

    end;

    if numfiles > 0 then
    begin
      // debugnoln('Updating graphics database ... ');
      // updatemodgfx_silent;
      // debug('OK');

      if numfiles = 1 then
      begin
        debug('Single file chosen...');
        debug('Last filename: ' + smallimage);
        debug('Auto-assigning image and updating it');
        l_thegenrelease.CoverFront := smallimage;
        CheckImage(l_thegenrelease.CoverFront, Image1);
      end;

    end;

  end;

end;

procedure TLabelDiscoGraphyEditor.relartistlistClick(Sender: TObject);
begin

  l_theartist := l_thegenrelease.ReleaseArtists.ReleaseArtistData
    [relartistlist.ItemIndex];
  if l_theartist.Text = 'new artist' then
    exit;
  artistnamelist.ItemIndex := artistnamelist.Items.IndexOf(l_theartist.Text);
  artistjoin.Text := l_theartist.Join;

  UpdateAliases(True);

end;

procedure TLabelDiscoGraphyEditor.gentrkartistKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  l_thegentrack.artist := gentrkartist.Text;
end;

procedure TLabelDiscoGraphyEditor.genartistjoinKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  l_thegentrack.artistjoin := genartistjoin.Text;
end;

procedure TLabelDiscoGraphyEditor.featKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  l_thegentrack.Featuring := feat.Text;
end;

procedure TLabelDiscoGraphyEditor.numitemsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if numitems.Text <> '' then
    l_thegenrelease.PressingLimit := StrToInt(numitems.Text);
end;

procedure TLabelDiscoGraphyEditor.numpassesKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if numpasses.Text <> '' then
    l_thegenrelease.NumPressings := StrToInt(numpasses.Text);
end;

procedure TLabelDiscoGraphyEditor.Button16Click(Sender: TObject);
begin
  l_theartist := l_thegenrelease.ReleaseArtists.Add;
  l_theartist.Text := 'new artist';
  l_theartist.Join := '';
  RefreshReleaseArtistList;
  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.Button17Click(Sender: TObject);
begin
  l_thegenrelease.ReleaseArtists.Delete(relartistlist.ItemIndex);
  RefreshReleaseArtistList;
  RL_UpdateDiscoGSel;
end;

procedure UpdateAliases(fromListclick: boolean = False);
var
  aliasind, bandind, h: integer;
  foundwithalias: boolean;
  tempband: IXMLBandType;
begin

  bandind := getartistindex(l_theartist.Text, predefartists, foundwithalias,
    aliasind);
  tempband := predefartists.band[bandind];

  LabelDiscoGraphyEditor.selaliaslist.Clear;
  for h := 0 to tempband.Alt_Aliases.Count - 1 do
  begin
    LabelDiscoGraphyEditor.selaliaslist.Items.Add
      (tempband.Alt_Aliases.Alias[h].Text);
  end;
  if fromListclick = True then
  begin
    if foundwithalias = True then
    begin
      LabelDiscoGraphyEditor.artistnamelist.ItemIndex :=
        LabelDiscoGraphyEditor.artistnamelist.Items.IndexOf(tempband.Name);
      LabelDiscoGraphyEditor.selaliaslist.ItemIndex :=
        LabelDiscoGraphyEditor.selaliaslist.Items.IndexOf
        (LabelDiscoGraphyEditor.relartistlist.Items
        [LabelDiscoGraphyEditor.relartistlist.ItemIndex]);
    end
    else
      LabelDiscoGraphyEditor.selaliaslist.ItemIndex := -1;

  end;

end;

procedure LabelDiscoGListArtistAliases(band: IXMLBandType);
var
  u: integer;
begin
  if band.Alt_Aliases.Count > 0 then
    LabelDiscoGraphyEditor.genrelalias.Enabled := True
  else
    LabelDiscoGraphyEditor.genrelalias.Enabled := False;
  LabelDiscoGraphyEditor.genrelalias.Items.Clear;
  for u := 0 to band.Alt_Aliases.Count - 1 do
  begin
    LabelDiscoGraphyEditor.genrelalias.Items.Add
      (band.Alt_Aliases.Alias[u].Text);
  end;

end;

procedure TLabelDiscoGraphyEditor.artistnamelistClick(Sender: TObject);

begin
  l_theartist.Text := artistnamelist.Text;
  UpdateAliases;
  if relartistlist.ItemIndex <> -1 then
  begin
    relartistlist.Items[relartistlist.ItemIndex] := l_theartist.Text;
  end;
  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.artistjoinKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  l_theartist.Join := artistjoin.Text;
  RL_UpdateDiscoGSel;

end;

procedure TLabelDiscoGraphyEditor.T(Sender: TObject);
var
  numfiles, T: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  SourceImage: TBitmap32;
  DestImage: TBitmap32;
  newheight: integer;
  newfilename: string;
  labelwasnew: boolean;
  Options: TResamplingOptions;
  smallimage, imagepath: string;
begin

  Options.Resampler := rsKernel;
  Options.Kernel := ksLanczos;
  Options.KernelMode := kmDynamic;

  dataloaded := False;
  numfiles := 0;
  if l_thegenrelease.ReleaseAlias <> '' then

    discogsreleaseimporter.Edit1.Text := l_thegenrelease.ReleaseAlias + ' - ' +
      l_thegenrelease.Title
  else
    discogsreleaseimporter.Edit1.Text := RLGetPregenReleaseArtist
      (l_thegenrelease, l_thegenrelease.ReleaseArtists) + ' - ' +
      l_thegenrelease.Title;
  discogsreleaseimporter.showmodal;
  if discogsreleaseimporter.modalresult = mrOk then
  begin
    imagepath := gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages';
    debug('Images will be saved to ' + imagepath +
      ', using default DiscoGS filename');
    for T := 0 to discogsreleaseimporter.CheckListBox1.Items.Count - 1 do
    begin
      if discogsreleaseimporter.CheckListBox1.Checked[T] = True then
      begin

        debug('grabbing larger image ' + ExtractUrlFileName
          (releaseinfo.Release.Images.image[T].Uri));
        HTMLGetImageToDir(releaseinfo.Release.Images.image[T].Uri,
          basedir + '\Data\Temp\DiscoGSImageTemp',
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri),
          'http://www.discogs.com/release/' + IntToStr(releaseinfo.Release.Id));
        FileCopy(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri),
          imagepath + '\' + ExtractUrlFileName(releaseinfo.Release.Images.image
          [T].Uri));
        debug('Performing resize...');
        SourceImage := TBitmap32.Create;
        SourceImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));
        DestImage := TBitmap32.Create;
        DestImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));
        newfilename := ExtractUrlFileName
          (releaseinfo.Release.Images.image[T].Uri);
        newfilename := changefileext(newfilename, '');
        newfilename := newfilename + '_256.jpg';
        debug('Target filename: ' + newfilename);
        newheight := GetProportionalHeight(SourceImage.Height,
          SourceImage.Width, 256);
        debug('New height: 256x' + IntToStr(newheight));
        ExecuteResample(DestImage, 512, newheight, Options);
        SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
        smallimage := newfilename;
        SourceImage.Free;
        DestImage.Free;

        debug('Performing resize for large image...');
        SourceImage := TBitmap32.Create;
        SourceImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));
        DestImage := TBitmap32.Create;
        DestImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));
        newfilename := ExtractUrlFileName
          (releaseinfo.Release.Images.image[T].Uri);
        newfilename := changefileext(newfilename, '');
        newfilename := newfilename + '_256_Large.jpg';
        debug('Target filename: ' + newfilename);
        newheight := GetProportionalHeight(SourceImage.Height,
          SourceImage.Width, 512);
        debug('New height: 512x' + IntToStr(newheight));
        ExecuteResample(DestImage, 512, newheight, Options);
        SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
        SourceImage.Free;
        DestImage.Free;

        if deletefile(imagepath + '\' + ExtractUrlFileName
          (releaseinfo.Release.Images.image[T].Uri)) = True then
        begin
          debug('Source image successfully deleted');
        end
        else
          debug('Error deleting ' + imagepath + '\' +
            ExtractUrlFileName(releaseinfo.Release.Images.image[T].Uri));

        Inc(numfiles);
      end;

    end;

    if numfiles > 0 then
    begin
      debugnoln('Updating graphics database ... ');
      updatemodgfx_silent;
      debug('OK');
      if numfiles = 1 then
      begin
        debug('Single file chosen...');
        debug('Last filename: ' + smallimage);
        debug('Auto-assigning image and updating it');
        l_thegenrelease.Coverback := smallimage;
        LoadImageFromVFS('GFX\CoverImages\' + smallimage, Image1.picture);
      end;

    end;

  end;

end;

procedure TLabelDiscoGraphyEditor.selaliaslistClick(Sender: TObject);
begin
  l_theartist.Text := selaliaslist.Text;
  if relartistlist.ItemIndex <> -1 then
  begin
    relartistlist.Items[relartistlist.ItemIndex] := l_theartist.Text;
  end;

  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.truecompClick(Sender: TObject);
begin
  l_thegenrelease.IsTrueVA := truecomp.Checked;
  RL_UpdateDiscoGSel;
end;

procedure TLabelDiscoGraphyEditor.genrelartistClick(Sender: TObject);

var
  artistind: integer;
  bandtemp: IXMLBandType;
begin
  l_thegenrelease.artist := genrelartist.Text;
  artistind := getartistindex(l_thegenrelease.artist);
  bandtemp := predefartists.band[artistind];
  LabelDiscoGListArtistAliases(bandtemp);
end;

procedure TLabelDiscoGraphyEditor.genreartistsClick(Sender: TObject);
begin
  UpdatePregenArtists;

end;

(*

  debugnoln('Updating graphics database ... ');
  updatemodgfx_silent;
  debug('OK');

*)

procedure TLabelDiscoGraphyEditor.Button19Click(Sender: TObject);
var
  T: integer;
  loc, ext, ext_back, newname, newname_back: string;
  lst: TStrings;
begin
  for T := 0 to thelabeldiscog.Count - 1 do
  begin
    if (thelabeldiscog.GeneratedRelease[T].CoverFront <> '') then
    begin
      debug('Renaming ' + thelabeldiscog.GeneratedRelease[T].CoverFront);
      ext := extractfileext(thelabeldiscog.GeneratedRelease[T].CoverFront);
      newname := format('%s - %0.3d %s - %s', [therecordlabel.Name, T + 1,
        RLGetPregenReleaseArtist(thelabeldiscog.GeneratedRelease[T],
        thelabeldiscog.GeneratedRelease[T].ReleaseArtists),
        thelabeldiscog.GeneratedRelease[T].Title]);
      newname := stringreplace(newname, ' ', '_', [rfReplaceAll]);
      newname := stringreplace(newname, '/', '_', [rfReplaceAll]);
      newname := stringreplace(newname, ':', '', [rfReplaceAll]);
      newname := stringreplace(newname, '\', '', [rfReplaceAll]);
      newname := stringreplace(newname, '&', 'and', [rfReplaceAll]);
      newname_back := format('%s - %0.3d %s - %s BackCover',
        [therecordlabel.Name, T + 1,
        RLGetPregenReleaseArtist(thelabeldiscog.GeneratedRelease[T],
        thelabeldiscog.GeneratedRelease[T].ReleaseArtists),
        thelabeldiscog.GeneratedRelease[T].Title]);
      newname_back := stringreplace(newname_back, ' ', '_', [rfReplaceAll]);
      newname_back := stringreplace(newname_back, '/', '_', [rfReplaceAll]);
      newname_back := stringreplace(newname_back, '&', 'and', [rfReplaceAll]);
      newname_back := stringreplace(newname_back, ':', '', [rfReplaceAll]);
      newname_back := stringreplace(newname_back, '\', '', [rfReplaceAll]);
      lst := TStringlist.Create;
      AdvBuildFileList(gamepath + '\Data\Mods\' + modpath + '\' +
        thelabeldiscog.GeneratedRelease[T].CoverFront, faAnyFile, lst, amAny,
        [flFullNames, flRecursive]);
      if lst.Count = 1 then
      begin
        loc := lst[0];
        debug('Target = ' + newname + ext);
        if extractfilename(loc) <> newname + ext then
        begin
          RenameFile(loc, extractfiledir(loc) + '\' + newname + ext);
        end
        else
          debug('No need to rename this file');
      end
      else
        debug('File "' + '\Data\Mods\' + modpath + '\' +
          thelabeldiscog.GeneratedRelease[T].CoverFront + '" not found!?');
      lst := TStringlist.Create;
      AdvBuildFileList(gamepath + '\Data\Mods\' + modpath + '\' +
        changefileext(thelabeldiscog.GeneratedRelease[T].CoverFront, '') +
        '_Large' + ext, faAnyFile, lst, amAny, [flFullNames, flRecursive]);
      if lst.Count = 1 then
      begin
        loc := lst[0];
        debug('Target = ' + newname + '_Large' + ext);
        if extractfilename(loc) <> newname + '_Large' + ext then
        begin
          RenameFile(loc, extractfiledir(loc) + '\' + newname + '_Large' + ext);
        end
        else
          debug('No need to rename this file');
      end
      else
        debug('File "' + '\Data\Mods\' + modpath + '\' +
          changefileext(thelabeldiscog.GeneratedRelease[T].CoverFront, '') +
          '_Large' + ext + '" not found!?');

      if thelabeldiscog.GeneratedRelease[T].Coverback <> '' then
      begin

        AdvBuildFileList(gamepath + '\Data\Mods\' + modpath + '\' +
          thelabeldiscog.GeneratedRelease[T].Coverback, faAnyFile, lst, amAny,
          [flFullNames, flRecursive]);
        if lst.Count = 1 then
        begin
          loc := lst[0];
          debug('Target = ' + newname_back + ext);
          if extractfilename(loc) <> newname_back + ext then
          begin
            RenameFile(loc, extractfiledir(loc) + '\' + newname_back + ext);
          end
          else
            debug('No need to rename this file');
        end
        else
          debug('File "' + '\Data\Mods\' + modpath + '\' +
            thelabeldiscog.GeneratedRelease[T].Coverback + '" not found!?');
        lst := TStringlist.Create;
        AdvBuildFileList(gamepath + '\Data\Mods\' + modpath + '\' +
          changefileext(thelabeldiscog.GeneratedRelease[T].Coverback, '') +
          '_Large' + ext, faAnyFile, lst, amAny, [flFullNames, flRecursive]);
        if lst.Count = 1 then
        begin
          loc := lst[0];
          debug('Target = ' + newname_back + '_Large' + ext);
          if extractfilename(loc) <> newname_back + '_Large' + ext then
          begin
            RenameFile(loc, extractfiledir(loc) + '\' + newname_back +
              '_Large' + ext);
          end
          else
            debug('No need to rename this file');
        end
        else
          debug('File "' + '\Data\Mods\' + modpath + '\' +
            changefileext(thelabeldiscog.GeneratedRelease[T].Coverback, '') +
            '_Large' + ext + '" not found!?');

      end;

      thelabeldiscog.GeneratedRelease[T].CoverFront := newname + ext;
      if thelabeldiscog.GeneratedRelease[T].Coverback <> '' then
      begin
        thelabeldiscog.GeneratedRelease[T].Coverback := newname_back + ext;
      end;

      lst.Free;

    end;

  end;

  debug('Updating graphics database ... ');
  updatemodgfx_silent;
  debug('OK');
end;

procedure TLabelDiscoGraphyEditor.Button20Click(Sender: TObject);
var
  numfiles, T: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  SourceImage: TBitmap32;
  DestImage: TBitmap32;
  newheight: integer;
  newfilename: string;
  smallimage: string;
  labelwasnew: boolean;
  Options: TResamplingOptions;
  newname, ext: string;
  imagepath: string;
  inputname: string;
  index: integer;
begin

  Options.Resampler := rsKernel;
  Options.Kernel := ksLanczos;
  Options.KernelMode := kmDynamic;

  dataloaded := False;
  numfiles := 0;
  index := discoglist.ItemIndex;
  newname := format('%s - %0.3d %s - %s', [therecordlabel.Name, index + 1,
    RLGetPregenReleaseArtist(l_thegenrelease, l_thegenrelease.ReleaseArtists),
    l_thegenrelease.Title]);

  newname := stringreplace(newname, ' ', '_', [rfReplaceAll]);
  newname := stringreplace(newname, '/', '_', [rfReplaceAll]);
  newname := stringreplace(newname, ':', '', [rfReplaceAll]);
  newname := stringreplace(newname, '\', '', [rfReplaceAll]);
  newname := stringreplace(newname, '&', 'and', [rfReplaceAll]);
  ImageImportdlg.InitialDir := gamepath + '\Data\GFX';
  imagepath := gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages';
  if ImageImportdlg.Execute then
  begin
    debug('Performing resize for small image...');
    SourceImage := TBitmap32.Create;
    inputname := ImageImportdlg.Filename;

    SourceImage.LoadFromFile(inputname);
    DestImage := TBitmap32.Create;
    DestImage.LoadFromFile(inputname);
    ext := '.jpg';
    newfilename := newname + ext;

    debug('Target filename: ' + newfilename);
    newheight := GetProportionalHeight(SourceImage.Height,
      SourceImage.Width, 256);
    debug('New height: 256x' + IntToStr(newheight));
    ExecuteResample(DestImage, 256, newheight, Options);
    SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
    smallimage := newfilename;
    SourceImage.Free;
    DestImage.Free;

    debug('Performing resize for large image...');
    SourceImage := TBitmap32.Create;
    SourceImage.LoadFromFile(inputname);
    DestImage := TBitmap32.Create;
    DestImage.LoadFromFile(inputname);
    newfilename := ExtractUrlFileName(inputname);
    newfilename := changefileext(newfilename, '');
    newfilename := newname + '_Large' + ext;
    debug('Target filename: ' + newfilename);
    newheight := GetProportionalHeight(SourceImage.Height,
      SourceImage.Width, 512);
    debug('New height: 512x' + IntToStr(newheight));
    ExecuteResample(DestImage, 512, newheight, Options);
    SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
    SourceImage.Free;
    DestImage.Free;
    Inc(numfiles);

    debug('Auto-assigning image and updating it');
    l_thegenrelease.CoverFront := smallimage;
    CheckImage(l_thegenrelease.CoverFront, Image1);

  end;

end;

procedure TLabelDiscoGraphyEditor.Button21Click(Sender: TObject);
begin
  (*

    procedure TForm24.DisplayWaitScreen(infotext: string; showprogressbar: boolean = False;
    detailbutton: boolean = False; initiallyshow: boolean = True);

  *)

  form24.DisplayWaitScreen('Updating mod graphics database', False,
    False, False);

  application.ProcessMessages;
  updatemodgfx_silent;
  form24.HideWaitScreen;

end;

procedure TLabelDiscoGraphyEditor.Button22Click(Sender: TObject);
var
  bpm, length: integer;
  z, Y, T: integer;
begin
  for T := 0 to thelabeldiscog.Count - 1 do
  begin

    if (thelabeldiscog.GeneratedRelease[T].artist = '') and
      (thelabeldiscog.GeneratedRelease[T].IsVA = True) and
      (thelabeldiscog.GeneratedRelease[T].IsTrueVA = False) and
      (pos('Single', thelabeldiscog.GeneratedRelease[T].ReleaseFormat, 1) <> 0)
    then

    begin
      debug('Fixing compilation ' + thelabeldiscog.GeneratedRelease[T].Title);
      thelabeldiscog.GeneratedRelease[T].IsTrueVA := True;
      thelabeldiscog.GeneratedRelease[T].ReleaseFormat :=
        ReturnFirstStringFromPath(thelabeldiscog.GeneratedRelease[T]
        .ReleaseFormat) + ' / Compilation';
    end;

    if (thelabeldiscog.GeneratedRelease[T].ReleaseGenre = ' / ') then

    begin
      debug('Null genre for : ' + thelabeldiscog.GeneratedRelease[T].Title);
      thelabeldiscog.GeneratedRelease[T].ReleaseGenre :=
        therecordlabel.ReleasesMainGenre + ' / ' +
        therecordlabel.ReleasesSubGenre;
      debug('Set to : ' + thelabeldiscog.GeneratedRelease[T].ReleaseGenre);
    end;

    if (thelabeldiscog.GeneratedRelease[T].UseAlias = False) and
      (thelabeldiscog.GeneratedRelease[T].ReleaseAlias <> '') then
    begin
      // debug('Fixing alias flag for vittu this vitun paska: '+thelabeldiscog.GeneratedRelease[t].ReleaseAlias);
      thelabeldiscog.GeneratedRelease[T].UseAlias := True;
    end;

    if (thelabeldiscog.GeneratedRelease[T].ReleaseFormat = '') then
    begin
      debug('Format is null: ' + RLGetPregenReleaseArtist
        (thelabeldiscog.GeneratedRelease[T], thelabeldiscog.GeneratedRelease[T]
        .ReleaseArtists) + ' - ' + thelabeldiscog.GeneratedRelease[T].Title);
      if thelabeldiscog.GeneratedRelease[T].CDrFlag = True then
        thelabeldiscog.GeneratedRelease[T].ReleaseFormat := 'CD / Single'
      else
        thelabeldiscog.GeneratedRelease[T].ReleaseFormat :=
          LabelDiscoGraphyEditor.pregenformat.Items[0];
      debug('Set to: ' + thelabeldiscog.GeneratedRelease[T].ReleaseFormat);
    end;

    for z := 0 to thelabeldiscog.GeneratedRelease[T]
      .TracksContainer.Count - 1 do
    begin
      for Y := 0 to thelabeldiscog.GeneratedRelease[T]
        .TracksContainer.GeneratedDisc[z].GeneratedTrack.Count - 1 do
      begin
        if thelabeldiscog.GeneratedRelease[T].TracksContainer.GeneratedDisc[z]
          .GeneratedTrack.Items[Y].Len = 0 then
        begin
          debug('Track "' + thelabeldiscog.GeneratedRelease[T]
            .TracksContainer.GeneratedDisc[z].GeneratedTrack.Items[Y].Text +
            '" has zero length.');
          GenerateSongStatsFromGenreautofind(pregengenre.Text, length, bpm);
          thelabeldiscog.GeneratedRelease[T].TracksContainer.GeneratedDisc[z]
            .GeneratedTrack.Items[Y].Len := length;
        end;
      end;
    end;
  end;
  RL_UpdateDiscoGMain;
end;

procedure TLabelDiscoGraphyEditor.Button23Click(Sender: TObject);
begin
  Clipboard.AsText := gentracklist.Items.Text;
end;

function FindReleaseInfoByUID(uid: string): string;
var
  artistname: string;
  X, Y: integer;
begin
  Result := '';
  for X := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[X].PredefDiscoGraphy.Count > 0 then
    begin
      for Y := 0 to predefartists.band[X].PredefDiscoGraphy.Count - 1 do
      begin
        if (uid <> '') and
          (uid = predefartists.band[X].PredefDiscoGraphy.GeneratedRelease[Y]
          .ReleaseUID) then
        begin
          if predefartists.band[X].PredefDiscoGraphy.GeneratedRelease[Y]
            .UseAlias = True then
            artistname := predefartists.band[X]
              .PredefDiscoGraphy.GeneratedRelease[Y].ReleaseAlias
          else
            artistname := predefartists.band[X].Name;

          Result := artistname + ' - ' + predefartists.band[X]
            .PredefDiscoGraphy.GeneratedRelease[Y].Title + ' (' +
            predefartists.band[X].PredefDiscoGraphy.GeneratedRelease[Y]
            .RecordLabel + ')';
          exit;
        end;
      end;
    end;
  end;

  for X := 0 to PreDefRecordLabels.Count - 1 do
  begin
    if PreDefRecordLabels.RecordLabel[X].PredefDiscoGraphy.Count > 0 then
    begin
      for Y := 0 to PreDefRecordLabels.RecordLabel[X]
        .PredefDiscoGraphy.Count - 1 do
      begin
        if (uid <> '') and
          (uid = PreDefRecordLabels.RecordLabel[X]
          .PredefDiscoGraphy.GeneratedRelease[Y].ReleaseUID) then
        begin
          // /if predefartists.Band[x].PredefDiscoGraphy.GeneratedRelease[y].UseAlias = true
          // then artistname := predefartists.Band[x].PredefDiscoGraphy.GeneratedRelease[y].releasealias else
          // artistname:=       predefartists.Band[x].PredefDiscoGraphy.GeneratedRelease[y].Name;
          artistname := RLGetPregenReleaseArtist
            (PreDefRecordLabels.RecordLabel[X]
            .PredefDiscoGraphy.GeneratedRelease[Y],
            PreDefRecordLabels.RecordLabel[X].PredefDiscoGraphy.GeneratedRelease
            [Y].ReleaseArtists);
          Result := artistname + ' - ' + PreDefRecordLabels.RecordLabel[X]
            .PredefDiscoGraphy.GeneratedRelease[Y].Title + ' (' +
            PreDefRecordLabels.RecordLabel[X].PredefDiscoGraphy.GeneratedRelease
            [Y].RecordLabel + ')';
          exit;
        end;
      end;
    end;
  end;

end;

procedure TLabelDiscoGraphyEditor.parentUIDChange(Sender: TObject);
begin
  parentrelinfo.Caption := FindReleaseInfoByUID(parentUID.Text);
end;

procedure TLabelDiscoGraphyEditor.Button26Click(Sender: TObject);
begin
  l_thegenrelease.ReleaseUID := generateuniqueid;
  reluid.Text := l_thegenrelease.ReleaseUID;
end;

procedure TLabelDiscoGraphyEditor.Button24Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to thelabeldiscog.Count - 1 do
  begin
    thelabeldiscog.GeneratedRelease[u].ReleaseUID := generateuniqueid;
  end;

  if l_thegenrelease <> nil then
    reluid.Text := l_thegenrelease.ReleaseUID;

end;

procedure TLabelDiscoGraphyEditor.parentUIDKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  l_thegenrelease.ReleaseParentUID := parentUID.Text;
end;

procedure TLabelDiscoGraphyEditor.GenreOverrideClick(Sender: TObject);
begin
  if GenreOverride.ItemIndex = 0 then
    l_thegentrack.GenreOverride := ''
  else
    l_thegentrack.GenreOverride := GenreOverride.Text;
end;

procedure TLabelDiscoGraphyEditor.btn1Click(Sender: TObject);
var
  artistind: integer;
  foundwithalias: boolean;
  aliasind: integer;
  warnings: integer;
  splitter: string;
  X, Y, u, z: integer;
begin
  warnings := 0;
  for u := 0 to thelabeldiscog.Count - 1 do
  begin
    if thelabeldiscog.GeneratedRelease[u].ReleaseArtists.Count > 0 then
    begin
      artistind := getartistindex(thelabeldiscog.GeneratedRelease[u].artist,
        predefartists, foundwithalias, aliasind);
      for X := 0 to thelabeldiscog.GeneratedRelease[u]
        .TracksContainer.Count - 1 do
      begin
        for Y := 0 to thelabeldiscog.GeneratedRelease[u]
          .TracksContainer.GeneratedDisc[X].GeneratedTrack.Count - 1 do
        begin
          if thelabeldiscog.GeneratedRelease[u].TracksContainer.GeneratedDisc[X]
            .GeneratedTrack.Items[Y].remixer <> '' then
          begin
            artistind := getartistindex(thelabeldiscog.GeneratedRelease[u]
              .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y].remixer,
              predefartists, foundwithalias, aliasind);
            if artistind = -1 then
            begin
              debug('Warning: Remixer ' + thelabeldiscog.GeneratedRelease[u]
                .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y]
                .remixer + ' not found!');
              Inc(warnings);
            end;
          end;

          if thelabeldiscog.GeneratedRelease[u].TracksContainer.GeneratedDisc[X]
            .GeneratedTrack.Items[Y].Featuring <> '' then
          begin
            if pos(',', thelabeldiscog.GeneratedRelease[u]
              .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y]
              .Featuring) = 0 then
            begin
              splitter := thelabeldiscog.GeneratedRelease[u]
                .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y]
                .Featuring;

              debug('Checking: ' + splitter);
              artistind := getartistindex(splitter, predefartists,
                foundwithalias, aliasind);
              if artistind = -1 then
              begin
                debug('Warning: Featured artist ' + splitter + ' not found.');
                Inc(warnings);
              end;

            end;
          end;

          if pos(',', thelabeldiscog.GeneratedRelease[u]
            .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y].Featuring)
            <> 0 then
          begin
            for z := 1 to WordCount(thelabeldiscog.GeneratedRelease[u]
              .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y]
              .Featuring, [',']) do
            begin
              splitter := extractword(z, thelabeldiscog.GeneratedRelease[u]
                .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y]
                .Featuring, [',']);
              if splitter <> '' then
              begin
                debug('Checking: ' + splitter);
                artistind := getartistindex(splitter, predefartists,
                  foundwithalias, aliasind);
                if artistind = -1 then
                begin
                  debug('Warning: Featured artist ' + splitter + ' not found.');
                  Inc(warnings);
                end;
              end;

            end;
          end;
          if thelabeldiscog.GeneratedRelease[u].TracksContainer.GeneratedDisc[X]
            .GeneratedTrack.Items[Y].artist <> '' then
          begin
            artistind := getartistindex(thelabeldiscog.GeneratedRelease[u]
              .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y].artist,
              predefartists, foundwithalias, aliasind);
            if artistind = -1 then
            begin
              debug('Warning: Artist ' + thelabeldiscog.GeneratedRelease[u]
                .TracksContainer.GeneratedDisc[X].GeneratedTrack.Items[Y].artist
                + ' not found!');
              Inc(warnings);
            end;
          end;

        end;
      end;
      for X := 0 to thelabeldiscog.GeneratedRelease[u]
        .ReleaseArtists.Count - 1 do
      begin
        artistind := getartistindex(thelabeldiscog.GeneratedRelease[u]
          .ReleaseArtists.ReleaseArtistData[X].Text, predefartists,
          foundwithalias, aliasind);
        if artistind = -1 then
        begin
          debug('Warning: Release artist ' + thelabeldiscog.GeneratedRelease[u]
            .ReleaseArtists.ReleaseArtistData[X].Text + ' not found!');
          Inc(warnings);
        end;
      end;
    end;

  end;
  if warnings = 0 then
    debug('Validation finished, Data seems to be OK.')
  else

    debug('Validation finished, ' + IntToStr(warnings) + ' warning(s).');
end;

procedure TLabelDiscoGraphyEditor.chkcdrflagClick(Sender: TObject);
begin
  l_thegenrelease.CDrFlag := chkcdrflag.Checked;
end;

end.
