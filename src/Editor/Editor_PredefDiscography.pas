unit Editor_PredefDiscography;

interface

uses
  Editor_GFXHelperFunctions, Winapi.Windows, artistpool_predefined, Winapi.Messages, System.SysUtils,
  System.Variants, System.Classes,
  RecordLabels, GameEngineCOnfig, JclShell, Editor_DiscoGSArtistimport,
  strutils_,    OllamaLib,
  JclFileUtils, MusicReleaseTypes, JclStrings, GameStructures,
  Engine_Filesystemfunctions, System.DateUtils, Vcl.Graphics,
  vfsengine, GR32, GR32_Layers, GR32_RangeBars, GR32_LowLevel,
  GR32_System, GR32_Containers, GR32_RepaintOpt, GR32_Resamplers, Vcl.Clipbrd,
  GR32_Image,
  Vcl.Imaging.jpeg,
  Vcl.Controls, Vcl.Forms,
  GDIPCHecKitem, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, Vcl.ComCtrls,
  Vcl.ExtCtrls,
  GptApiLibrary, Vcl.ExtDlgs;

type
  TPredefDiscographyEditor = class(TForm)
    Label1: TLabel;
    discoglist: TListBox;
    Button1: TButton;
    Button2: TButton;
    Label2: TLabel;
    pregentitle: TEdit;
    Label3: TLabel;
    pregenreclabel: TComboBox;
    pregenusealias: TCheckBox;
    Label4: TLabel;
    genrelalias: TComboBox;
    Label5: TLabel;
    pregengenre: TComboBox;
    Label6: TLabel;
    Button3: TButton;
    Label7: TLabel;
    pregenformat: TComboBox;
    Button6: TButton;
    Button8: TButton;
    Button9: TButton;
    warninglabel: TLabel;
    Button10: TButton;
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
    gencdlist: TListBox;
    gentracklist: TListBox;
    Button4: TButton;
    Button5: TButton;
    gencurtitle: TEdit;
    gencurdur: TEdit;
    edittracks: TButton;
    remixer: TEdit;
    TabSheet2: TTabSheet;
    relnotes: TMemo;
    cdmixflag: TCheckBox;
    Label79: TLabel;
    runtimelab: TLabel;
    maxlength: TLabel;
    TabSheet3: TTabSheet;
    Image1: TImage;
    Button11: TButton;
    TabSheet4: TTabSheet;
    Image2: TImage;
    Button12: TButton;
    Bevel2: TBevel;
    Bevel1: TBevel;
    Button13: TButton;
    Button14: TButton;
    Label13: TLabel;
    feat: TEdit;
    Button15: TButton;
    TabSheet5: TTabSheet;
    Label14: TLabel;
    relartistlist: TListBox;
    Label15: TLabel;
    Label16: TLabel;
    artistnamelist: TComboBox;
    Button16: TButton;
    Button17: TButton;
    artistjoin: TEdit;
    Button7: TButton;
    generatetracks: TButton;
    Button18: TButton;
    Label17: TLabel;
    gentrkartist: TEdit;
    Label18: TLabel;
    genartistjoin: TEdit;
    ManufacturingPage: TTabSheet;
    Label19: TLabel;
    numpasses: TEdit;
    Label20: TLabel;
    numitems: TEdit;
    Label21: TLabel;
    selaliaslist: TComboBox;
    truecomp: TCheckBox;
    ListGenreLabels: TCheckBox;
    Button19: TButton;
    Button20: TButton;
    Button21: TButton;
    Button22: TButton;
    Button23: TButton;
    ImageImportdlg: TOpenPictureDialog;
    Button24: TButton;
    Button25: TButton;
    TabSheet1: TTabSheet;
    Label22: TLabel;
    Label23: TLabel;
    reluid: TEdit;
    Button26: TButton;
    relparentuid: TEdit;
    Button27: TButton;
    CheckBox1: TCheckBox;
    parentrelinfo: TLabel;
    Button29: TButton;
    lbl1: TLabel;
    cbbGenreOverride: TComboBox;
    Label24: TLabel;
    prompt: TMemo;
    generatebutton: TButton;
    Button28: TButton;
    Button30: TButton;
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
    procedure Button10Click(Sender: TObject);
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
    procedure Button14Click(Sender: TObject);
    procedure selaliaslistClick(Sender: TObject);
    procedure truecompClick(Sender: TObject);
    procedure Button19Click(Sender: TObject);
    procedure Button20Click(Sender: TObject);
    procedure Button21Click(Sender: TObject);
    procedure Button22Click(Sender: TObject);
    procedure Button23Click(Sender: TObject);
    procedure Button24Click(Sender: TObject);
    procedure ResizeAndAssignImage(srcimage: string; var storevalue: WideString;
      backcover: boolean = False);
    procedure Button25Click(Sender: TObject);
    procedure Button26Click(Sender: TObject);
    procedure relparentuidKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure relparentuidChange(Sender: TObject);
    procedure ListGenreLabelsClick(Sender: TObject);
    procedure Button29Click(Sender: TObject);
    procedure Button18Click(Sender: TObject);
    procedure cbbGenreOverrideClick(Sender: TObject);
    procedure generatebuttonClick(Sender: TObject);
    procedure Button28Click(Sender: TObject);
    procedure Button30Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PredefDiscographyEditor: TPredefDiscographyEditor;
  dgcurrenttotallength: integer;
  theDiscoG: artistpool_predefined.IXMLPredefDiscoGraphyType;
  thegenrelease: artistpool_predefined.IXMLGeneratedReleaseType;
  thegendisc: artistpool_predefined.IXMLGeneratedDiscType;
  thegentrack: artistpool_predefined.IXMLGeneratedTrackType;

var

  theartist: artistpool_predefined.IXMLReleaseArtistEntryType;

procedure UpdateAliases(fromListclick: boolean = False);
procedure UpdateDiscoGMain;
procedure DiscoGListArtistAliases;
procedure dgupdatemaxdisclength;
procedure dgUpdatediscruntime;
function GetPregenReleaseArtist
  (rel: artistpool_predefined.IXMLGeneratedReleaseType;
  Data: artistpool_predefined.IXMLReleaseArtistsType): string;
procedure UpdateMediaTypesRestricted(thelabel: IXMLRecordLabelType);
function GetPregenReleaseArtistGlobal
  (rel: artistpool_predefined.IXMLGeneratedReleaseType;
  Data: artistpool_predefined.IXMLReleaseArtistsType;
  theband: IXMLBandType): string;

implementation

uses MainFOrm, DataEditor, Editor_DiscoGSReleaseImporter, DiscoGSResponse,
  editor_labelpregendiscography, customtracks, VFSLoadImage, XMLIntf,
  Game_WaitScreen;

procedure ListRecordLabels;
var
  u: integer;
begin
  PredefDiscographyEditor.pregenreclabel.Clear;
  for u := 0 to PreDefRecordLabels.Count - 1 do
  begin
    if PredefDiscographyEditor.ListGenreLabels.Checked then
    begin
      if (PreDefRecordLabels.RecordLabel[u].ReleasesMainGenre = theband.
        BandMainGenre) and
        (PreDefRecordLabels.RecordLabel[u].ReleasesSubGenre = theband.
        BandSubGenre) then
      begin
        PredefDiscographyEditor.pregenreclabel.Items.add
          (PreDefRecordLabels.RecordLabel[u].Name);

      end;

    end
    else
      PredefDiscographyEditor.pregenreclabel.Items.add
        (PreDefRecordLabels.RecordLabel[u].Name);
  end;

end;

procedure ExecuteResample(const DestBmp: TBitmap32;
  const NewWidth, NewHeight: integer; const Options: TResamplingOptions);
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

    DestBmp.Width := NewWidth;
    DestBmp.Height := NewHeight;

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
  PredefDiscographyEditor.pregenformat.Items.Clear;

  for i := 0 to releasetypes.Count - 1 do
  begin

    for j := 0 to releasetypes.ReleaseFormat[i].Subtypes.Count - 1 do
    begin
      if (releasetypes.ReleaseFormat[i].DisplayName = 'CD') and
        (thelabel.ReleaseSettings.Cd = True) then
      begin
        PredefDiscographyEditor.pregenformat.Items.add
          (releasetypes.ReleaseFormat[i].DisplayName + ' / ' +
          releasetypes.ReleaseFormat[i].Subtypes.Subtype[j].Text);
      end;
      if (releasetypes.ReleaseFormat[i].DisplayName = 'Digital') and
        (thelabel.ReleaseSettings.Digital = True) then
      begin
        PredefDiscographyEditor.pregenformat.Items.add
          (releasetypes.ReleaseFormat[i].DisplayName + ' / ' +
          releasetypes.ReleaseFormat[i].Subtypes.Subtype[j].Text);
      end;
      if (releasetypes.ReleaseFormat[i].DisplayName = 'Vinyl') and
        (thelabel.ReleaseSettings.Vinyl = True) then
      begin
        PredefDiscographyEditor.pregenformat.Items.add
          (releasetypes.ReleaseFormat[i].DisplayName + ' / ' +
          releasetypes.ReleaseFormat[i].Subtypes.Subtype[j].Text);
      end;

    end;

  end;

  /// for I:=0 to

end;

procedure UpdateDiscoGSel;
var
  t: integer;
  artist: string;
begin
  if PredefDiscographyEditor.discoglist.ItemIndex = -1 then
    exit;
  artist := GetPregenReleaseArtist(thegenrelease, thegenrelease.ReleaseArtists);

  PredefDiscographyEditor.discoglist.Items
    [PredefDiscographyEditor.discoglist.ItemIndex] := artist + ' - ' +
    thegenrelease.Title + ' [' + thegenrelease.RecordLabel + '] (' +
    IntToStr(yearof(strtodatetime(thegenrelease.ReleaseTriggerDate))) + ')';

end;

procedure UpdateDiscoGMain;
var
  t: integer;
  artist: string;
begin
  PredefDiscographyEditor.discoglist.Items.Clear;
  for t := 0 to theDiscoG.Count - 1 do
  begin
    artist := GetPregenReleaseArtist(theDiscoG.GeneratedRelease[t],
      theDiscoG.GeneratedRelease[t].ReleaseArtists);

    PredefDiscographyEditor.discoglist.Items.add
      (artist + ' - ' + theDiscoG.GeneratedRelease[t].Title + ' [' +
      theDiscoG.GeneratedRelease[t].RecordLabel + '] (' +
      IntToStr(yearof(strtodatetime(theDiscoG.GeneratedRelease[t]
      .ReleaseTriggerDate))) + ')');
  end;

end;

{$R *.dfm}

procedure TPredefDiscographyEditor.Button6Click(Sender: TObject);
var
  t: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  labelwasnew: boolean;
begin
  dataloaded := False;
  discogsreleaseimporter.showmodal;
  if discogsreleaseimporter.modalresult = mrOk then
  begin
    DiscoGSImportRelease(theband, releaseinfo, labelwasnew);
  end;

  UpdateDiscoGMain;
end;

procedure TPredefDiscographyEditor.Button2Click(Sender: TObject);
begin
  theDiscoG.Delete(discoglist.ItemIndex);
  UpdateDiscoGMain;
end;

procedure TPredefDiscographyEditor.Button30Click(Sender: TObject);
var
  i: integer;
var
  list: string;
begin
  list := '';
  for i := 0 to thegendisc.GeneratedTrack.Count - 1 do
  begin
    list := list + thegendisc.GeneratedTrack[i].Text;
    if i < thegendisc.GeneratedTrack.Count - 2 then
      list := list + ', ';
    if i = thegendisc.GeneratedTrack.Count - 2 then
      list := list + ' and ';

  end;
  Clipboard.AsText := list;
end;

procedure updatetracks(disc: integer);
var
  Y: integer;
begin
  PredefDiscographyEditor.gentracklist.Clear;
  if thegenrelease.TracksContainer.Count > 0 then
  begin
    for Y := 0 to thegenrelease.TracksContainer.GeneratedDisc[disc]
      .GeneratedTrack.Count - 1 do
    begin
      PredefDiscographyEditor.gentracklist.Items.add
        (format('%0.2d. %s (%s)',
        [Y + 1, thegenrelease.TracksContainer.GeneratedDisc[disc].GeneratedTrack
        [Y].Text, FormatDuration(thegenrelease.TracksContainer.GeneratedDisc
        [disc].GeneratedTrack[Y].Len)]));
    end;
  end;

end;

procedure DiscoGListArtistAliases;
var
  u: integer;
begin
  if theband.Alt_Aliases.Count > 0 then
    PredefDiscographyEditor.genrelalias.Enabled := True
  else
    PredefDiscographyEditor.genrelalias.Enabled := False;
  PredefDiscographyEditor.genrelalias.Items.Clear;
  for u := 0 to theband.Alt_Aliases.Count - 1 do
  begin
    PredefDiscographyEditor.genrelalias.Items.add
      (theband.Alt_Aliases.Alias[u].Text);
  end;

end;

procedure updatereldiscs;
var
  Y: integer;
begin
  PredefDiscographyEditor.gencdlist.Clear;
  for Y := 0 to thegenrelease.TracksContainer.Count - 1 do
  begin
    PredefDiscographyEditor.gencdlist.Items.add(IntToStr(Y + 1));
  end;

end;

function GetPregenReleaseArtistGlobal
  (rel: artistpool_predefined.IXMLGeneratedReleaseType;
  Data: artistpool_predefined.IXMLReleaseArtistsType;
  theband: IXMLBandType): string;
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
        else

          if Data.ReleaseArtistData[Y].Join <> '' then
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

function GetPregenReleaseArtist
  (rel: artistpool_predefined.IXMLGeneratedReleaseType;
  Data: artistpool_predefined.IXMLReleaseArtistsType): string;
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
        else

          if Data.ReleaseArtistData[Y].Join <> '' then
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

procedure RefreshReleaseArtistList;
var
  u: integer;
begin
  PredefDiscographyEditor.relartistlist.Items.Clear;
  for u := 0 to thegenrelease.ReleaseArtists.Count - 1 do
  begin
    PredefDiscographyEditor.relartistlist.Items.add
      (thegenrelease.ReleaseArtists.ReleaseArtistData[u].Text);
  end;

end;

procedure TPredefDiscographyEditor.discoglistClick(Sender: TObject);
var
  reclabelind: integer;
begin
  if discoglist.ItemIndex = -1 then
    exit;

  thegenrelease := theDiscoG.GeneratedRelease[discoglist.ItemIndex];
  pregentitle.Text := thegenrelease.Title;

  RefreshReleaseArtistList;
  if getrecordlabelindex(thegenrelease.RecordLabel, PreDefRecordLabels) = -1
  then
  begin

    Button9.Enabled := False;
    warninglabel.Visible := True;
    pregenreclabel.Enabled := False;
    pregenreclabel.Text := '<Not found: ' + thegenrelease.RecordLabel + '>';
    chooselabel.Enabled := True;
  end
  else
  begin

    reclabelind := getrecordlabelindex(thegenrelease.RecordLabel,
      PreDefRecordLabels);

    UpdateMediaTypesRestricted(PreDefRecordLabels[reclabelind]);

    Button9.Enabled := True;
    pregenreclabel.Enabled := True;
    warninglabel.Visible := False;
    chooselabel.Enabled := False;

  end;
  Checkimage(thegenrelease.CoverFront, Image1);
  Checkimage(thegenrelease.CoverBack, Image2);
  (* if thegenrelease.CoverFront <> '' then
    begin
    LoadImageFromVFS('GFX\CoverImages\' + thegenrelease.coverfront, Image1.Picture);
    end else
    image1.picture.Assign(nil);


    if thegenrelease.CoverBack <> '' then
    begin
    LoadImageFromVFS('GFX\CoverImages\' + thegenrelease.CoverBack, Image2.Picture);
    end else
    image2.picture.Assign(nil); *)

  numpasses.Text := IntToStr(thegenrelease.NumPressings);
  numitems.Text := IntToStr(thegenrelease.PressingLimit);
  reluid.Text := thegenrelease.ReleaseUID;
  relparentuid.Text := thegenrelease.ReleaseParentUID;
  relnotes.Text := thegenrelease.ReleaseNotes;
  relnotes.Text := stringreplace(relnotes.Text, #10, #13#10, [rfReplaceAll]);
  isvarel.Checked := thegenrelease.IsVA;
  truecomp.Checked := thegenrelease.IsTrueVA;

  pregenreclabel.ItemIndex := pregenreclabel.Items.IndexOf
    (thegenrelease.RecordLabel);
  pregenusealias.Checked := thegenrelease.UseAlias;
  genrelalias.ItemIndex := genrelalias.Items.IndexOf
    (thegenrelease.ReleaseAlias);
  pregengenre.ItemIndex := pregengenre.Items.IndexOf
    (thegenrelease.ReleaseGenre);
  pregenreldate.Text := thegenrelease.ReleaseTriggerDate;

  pregenformat.ItemIndex := pregenformat.Items.IndexOf
    (thegenrelease.ReleaseFormat);

  if ReturnFirstStringFromPath(thegenrelease.ReleaseFormat) <> 'Digital' then
    ManufacturingPage.TabVisible := True
  else
    ManufacturingPage.TabVisible := False;

  updatereldiscs;
  updatetracks(0);
  if thegenrelease.TracksContainer.Count > 0 then
  begin
    thegendisc := thegenrelease.TracksContainer.GeneratedDisc[0];
    if tracklisttab.Focused = True then
    begin
      gencdlist.ItemIndex := 0;
      gencdlist.SetFocus;
    end;
  end;

end;

procedure TPredefDiscographyEditor.pregentitleKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  thegenrelease.Title := pregentitle.Text;
  UpdateDiscoGSel;
end;

procedure TPredefDiscographyEditor.pregenreclabelClick(Sender: TObject);
var
  reclabelind: integer;
begin
  thegenrelease.RecordLabel := pregenreclabel.Text;

  reclabelind := getrecordlabelindex(thegenrelease.RecordLabel,
    PreDefRecordLabels);
  if reclabelind <> -1 then
  begin
    if PreDefRecordLabels.RecordLabel[reclabelind].LabelDefunctDate <> '' then
    begin
      debug('LAbel vittu ends operation on vittu ' +
        PreDefRecordLabels.RecordLabel[reclabelind].LabelDefunctDate);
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

  if getrecordlabelindex(thegenrelease.RecordLabel, PreDefRecordLabels) = -1
  then
  begin
    Button9.Enabled := False;
    warninglabel.Visible := True;
    pregenreclabel.Enabled := False;
    pregenreclabel.Text := '<Not found: ' + thegenrelease.RecordLabel + '>';
    chooselabel.Enabled := True;
  end
  else
  begin
    Button9.Enabled := True;
    pregenreclabel.Enabled := True;
    warninglabel.Visible := False;
    chooselabel.Enabled := False;
  end;

  UpdateDiscoGSel;
end;

procedure TPredefDiscographyEditor.pregenusealiasClick(Sender: TObject);
begin

  thegenrelease.UseAlias := pregenusealias.Checked;

  if thegenrelease.UseAlias = False then
    thegenrelease.ReleaseAlias := '';
  UpdateDiscoGSel;
end;

procedure TPredefDiscographyEditor.pregengenreClick(Sender: TObject);
begin
  thegenrelease.ReleaseGenre := pregengenre.Text;
end;

procedure TPredefDiscographyEditor.pregenformatClick(Sender: TObject);
begin
  thegenrelease.ReleaseFormat := pregenformat.Text;
  if ReturnFirstStringFromPath(thegenrelease.ReleaseFormat) <> 'Digital' then
    ManufacturingPage.TabVisible := True
  else
    ManufacturingPage.TabVisible := False;
  dgupdatemaxdisclength;
end;

procedure TPredefDiscographyEditor.gencdlistClick(Sender: TObject);
begin
  if gencdlist.ItemIndex = -1 then
    exit;
  edittracks.Enabled := True;
  generatetracks.Enabled := True;
  thegendisc := thegenrelease.TracksContainer.GeneratedDisc
    [gencdlist.ItemIndex];

  updatetracks(gencdlist.ItemIndex);
  dgUpdatediscruntime;
  dgupdatemaxdisclength;
  cdmixflag.Checked := thegendisc.CDMixed;

end;

procedure TPredefDiscographyEditor.Button9Click(Sender: TObject);
begin
  GeneratePredefinedRelease(theband, thegenrelease, predefreleases,
    predefartists, predefsongs, PreDefRecordLabels);

  UpdateReleaseCache(PreDefRecordLabels, predefreleases);
  updatepredefsongs;
  RefreshReleases;
end;

procedure TPredefDiscographyEditor.Button10Click(Sender: TObject);
var
  s: integer;
  discogstemp: IXMLResp;
  labelwasnew: boolean;
  labellist: TStrings;
  artistlist: TStrings;
  dependencies: TStrings;
begin
  dependencies := TStringList.Create;
  artistlist := TStringList.Create;
  labellist := TStringList.Create;
  DiscoGSImportForm.ImportOptions.Visible := False;
  DiscoGSImportForm.Edit1.Text := theband.Name;
  DiscoGSImportForm.searchmode.ItemIndex :=
    DiscoGSImportForm.searchmode.Items.IndexOf('artists');
  DiscoGSImportForm.showmodal;

  if DiscoGSImportForm.modalresult = mrOk then
  begin
    for s := 0 to releaseidlist.Count - 1 do
    begin
      if TCheckItem(DiscoGSImportForm.fancyrellist.Items[s]).Checked = True then
      begin
        debug('Fetching ' + releaseidlist[s]);
        //discogstemp := DiscoGSGetRelease('http://api.discogs.com/release/' +
        //  releaseidlist[s]);
        debug('importing to artist');
        DiscoGSImportRelease(theband, discogstemp, labelwasnew, artistlist);
        if labelwasnew = True then
          labellist.add(discogstemp.Release.Labels.Label_[0].Name);
        debug('Done!');
      end;
    end;

    if labellist.Count > 0 then
    begin
      dependencies.add('Missing Record Labels:');
      dependencies.add('');
      dependencies.add(labellist.Text);

      MessageDlg(format('The following record labels ' + #13 + #10 +
        'were automatically created:' + #13 + #10 + #13 + #10 + '%s' + #13 +
        #10, [labellist.Text]) + 'You should go edit them to have the correct' +
        #13 + #10 + 'information since this cannot be done automatically.',
        mtInformation, [mbOK], 0);
      updaterecordlabellists;
      updaterecordlabels;
    end;

    if artistlist.Count > 0 then
    begin
      MessageDlg(format('The following artists' + #13 + #10 +
        'are missing from the database:' + #13 + #10 + #13 + #10 + '%s' + #13 +
        #10, [artistlist.Text]) + 'These need to be imported manually.',
        mtInformation, [mbOK], 0);
      dependencies.add('Missing artists:');
      dependencies.add('');
      dependencies.add(artistlist.Text);
    end;

    dependencies.savetofile(gamepath + '\Dependencies.txt');
    ShellExecEx(gamepath + '\Dependencies.txt', '', '', SW_SHOW);
    UpdateDiscoGMain;
  end;
end;

procedure TPredefDiscographyEditor.isvarelClick(Sender: TObject);
begin
  thegenrelease.IsVA := isvarel.Checked;
end;

procedure TPredefDiscographyEditor.gentracklistClick(Sender: TObject);
begin
  thegentrack := thegendisc.GeneratedTrack[gentracklist.ItemIndex];
  gencurtitle.Text := thegentrack.Text;
  gencurdur.Text := IntToStr(thegentrack.Len);
  remixer.Text := thegentrack.remixer;
  feat.Text := thegentrack.Featuring;
  gentrkartist.Text := thegentrack.artist;
  genartistjoin.Text := thegentrack.artistjoin;
  cbbGenreOverride.ItemIndex := cbbGenreOverride.Items.IndexOf
    (thegentrack.GenreOverride);

end;

procedure TPredefDiscographyEditor.Button1Click(Sender: TObject);
begin
  thegenrelease := theDiscoG.add;
  thegenrelease.Title := '<New release>';
  thegenrelease.UseAlias := False;
  thegenrelease.IsVA := False;
  thegenrelease.IsTrueVA := False;
  thegenrelease.CDrFlag := False;
  thegenrelease.PressingLimit := -1;
  thegenrelease.NumPressings := -1;
  thegenrelease.ReleaseGenre := theband.BandMainGenre + ' / ' +
    theband.BandSubGenre;
  thegenrelease.ReleaseTriggerDate := '1.1.2000';
  UpdateDiscoGMain;

end;

procedure TPredefDiscographyEditor.Button4Click(Sender: TObject);
begin
  thegendisc := thegenrelease.TracksContainer.add;
  thegendisc.CDMixed := False;
  updatereldiscs;
end;

procedure dgUpdatediscruntime;
var
  Y: integer;
  total: integer;
begin
  total := 0;
  for Y := 0 to thegendisc.GeneratedTrack.Count - 1 do
  begin
    Inc(total, thegendisc.GeneratedTrack.Items[Y].Len);
  end;
  PredefDiscographyEditor.runtimelab.Caption := '[ ' + FormatDurationHourMinSec
    (total) + ' ]';
  dgcurrenttotallength := total;
end;

procedure dgupdatemaxdisclength;
var
  mediaindex, subindex: integer;
  main, searchformat: string;
begin

  searchformat := thegenrelease.ReleaseFormat;
  main := copy(searchformat, 1, pos('/', searchformat) - 2);
  searchformat := copy(searchformat, pos('/', searchformat) + 2,
    length(searchformat));
  subindex := getmediatypeindex(main, searchformat, mediaindex);
  PredefDiscographyEditor.maxlength.Caption := '/ [ ' + FormatDurationHourMinSec
    (releasetypes.ReleaseFormat[mediaindex].Subtypes.Subtype[subindex]
    .Maxdiscdurationsecs) + ' ]';
  if dgcurrenttotallength > releasetypes.ReleaseFormat[mediaindex]
    .Subtypes.Subtype[subindex].Maxdiscdurationsecs then
    PredefDiscographyEditor.runtimelab.Font.Color := clRed
  else
    PredefDiscographyEditor.runtimelab.Font.Color := clBlack;
end;

function BuildTrackEntry
  (trak: artistpool_predefined.IXMLGeneratedTrackType): string;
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

procedure TPredefDiscographyEditor.edittracksClick(Sender: TObject);
var
  foundalias: boolean;
  numartists: integer;
  tempartist, artistpart: string;
  z, aliasind, artistind, t: integer;
  length, bpm: integer;
begin
cust_artist:=GetPregenReleaseArtist(thegenrelease, thegenrelease.ReleaseArtists);
cust_title:=thegenrelease.Title;
cust_genre := thegenrelease.ReleaseGenre;
for t := 0 to thegendisc.GeneratedTrack.Count - 1 do
  begin

    form17.memo1.Lines.add(BuildTrackEntry(thegendisc.GeneratedTrack[t]));

  end;

  form17.showmodal;
  if form17.modalresult = mrOk then
  begin
    case MessageDlg('Clear existing tracklist?', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
        thegendisc.GeneratedTrack.Clear;
    end;
    for t := 0 to form17.memo1.Lines.Count - 1 do
    begin
      thegentrack := thegendisc.GeneratedTrack.add;
      thegentrack.Text := ReturnFirstStringFromPath(form17.memo1.Lines[t]);
      if (returnsecondstringfrompath(form17.memo1.Lines[t]) = '') or
        (returnsecondstringfrompath(form17.memo1.Lines[t]) = '0') then
      begin
        // debug('No length or autogenerqate specified! Generating one...');
        GenerateSongStatsFromGenreautofind(pregengenre.Text, length, bpm);
        thegentrack.Len := length;
      end
      else
      begin
        thegentrack.Len := TrackLengthFromStringToSecs
          (returnsecondstringfrompath(form17.memo1.Lines[t]));
      end;
      // null if not present
      if returnthirdstringfrompath(form17.memo1.Lines[t]) = 'null' then
        thegentrack.remixer := ''
      else
        thegentrack.remixer := returnthirdstringfrompath(form17.memo1.Lines[t]);

      thegentrack.Featuring := ReturnStringFromPath(form17.memo1.Lines[t], 4);
      if pos(' - ', thegentrack.Text) <> 0 then
      begin
        debug('Checking artist name ' + SongExtractArtist(thegentrack.Text) +
          ' validity');
        if (pos('&', thegentrack.Text) <> 0) or
          (pos(' vs ', thegentrack.Text) <> 0) or
          (pos(',', thegentrack.Text) <> 0) then
        begin
          debug('Multiple artists found! Commencing snippety snappety..');
          artistpart := SongExtractArtist(thegentrack.Text);
          debug('Artist name part: ' + artistpart);
          artistpart := stringreplace(artistpart, ' vs ', ' * ',
            [rfReplaceAll]);
          numartists := wordcount(artistpart, [',', '&', '*']);
          debug('Artist count: ' + IntToStr(numartists));
          thegentrack.Featuring := '';
          for z := 1 to numartists do
          begin
            tempartist := ExtractWord(z, artistpart, [',', '&', '*']);
            tempartist := Trim(tempartist);
            if z = 1 then
              thegentrack.artist := tempartist
            else
            begin

              if z = 2 then
                thegentrack.Featuring := thegentrack.Featuring + tempartist
              else if z > 2 then
                thegentrack.Featuring := thegentrack.Featuring + ',' +
                  tempartist;

            end;
            debug('Artist #' + IntToStr(z) + ' = ' + Trim(tempartist));
            tempartist := Trim(tempartist);
            artistind := getartistindex(tempartist, predefartists, foundalias,
              aliasind);
            if artistind = -1 then
            begin
              debug('Error: Could not find artistname "' + tempartist + '"');
            end
            else
            begin
              debug('OK! artist_index=' + IntToStr(artistind));
              if foundalias = True then
                debug('This is an alias of ' + predefartists.Band
                  [artistind].Name);

            end;

          end;

        end
        else
        begin

          artistind := getartistindex(SongExtractArtist(thegentrack.Text),
            predefartists, foundalias, aliasind);
          if artistind = -1 then
          begin
            MessageDlg(format('Error: Could not find artistname %s',
              [SongExtractArtist(thegentrack.Text)]), mtWarning, [mbOK], 0);
            debug('Failed!');
          end
          else
          begin
            debug('OK! artist_index=' + IntToStr(artistind));
            if foundalias = True then
              debug('This is an alias of ' + predefartists.Band
                [artistind].Name);

          end;
        end;

      end;

      if thegentrack.remixer <> '' then
      begin
        debug('Artist validation -> ' + thegentrack.remixer);
        if getartistindex(thegentrack.remixer) = -1 then
        begin
          MessageDlg(format('Error: Could not find remixer %s',
            [thegentrack.remixer]), mtWarning, [mbOK], 0);
          debug('Failed!');
        end
        else
          debug('OK!');
      end;

    end;

    updatetracks(gencdlist.ItemIndex);
    dgUpdatediscruntime;
    dgupdatemaxdisclength;
  end;

end;

procedure TPredefDiscographyEditor.chooselabelClick(Sender: TObject);
begin
  pregenreclabel.Enabled := True;
end;

procedure TPredefDiscographyEditor.gencurdurKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  if gencurdur.Text <> '' then
    thegentrack.Len := StrToInt(gencurdur.Text);

  PredefDiscographyEditor.gentracklist.Items
    [PredefDiscographyEditor.gentracklist.ItemIndex] :=
    format('%0.2d. %s (%s)', [PredefDiscographyEditor.gentracklist.ItemIndex +
    1, thegentrack.Text, FormatDuration(thegentrack.Len)]);
  dgUpdatediscruntime;

end;

procedure TPredefDiscographyEditor.remixerKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thegentrack.remixer := remixer.Text;
end;

procedure TPredefDiscographyEditor.gencurtitleKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  thegentrack.Text := gencurtitle.Text;
  PredefDiscographyEditor.gentracklist.Items
    [PredefDiscographyEditor.gentracklist.ItemIndex] :=
    format('%0.2d. %s (%s)', [PredefDiscographyEditor.gentracklist.ItemIndex +
    1, thegentrack.Text, FormatDuration(thegentrack.Len)]);

end;

procedure TPredefDiscographyEditor.genrelaliasClick(Sender: TObject);
var
  aliasind: integer;
  thealias: IXMLAliasType;
begin
  thegenrelease.ReleaseAlias := genrelalias.Text;
  aliasind := GetArtistAliasIndex(thegenrelease.ReleaseAlias, theband);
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

  UpdateDiscoGSel;
end;

procedure TPredefDiscographyEditor.pregenreldateAcceptDate(Sender: TObject;
  var ADate: TDateTime; var Action: boolean);
begin
  thegenrelease.ReleaseTriggerDate := datetostr(ADate);
  UpdateDiscoGSel;

  Action := True;
end;

procedure TPredefDiscographyEditor.Button5Click(Sender: TObject);
begin
  thegenrelease.TracksContainer.Delete(gencdlist.ItemIndex);
  updatereldiscs;
end;

procedure TPredefDiscographyEditor.relnotesKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thegenrelease.ReleaseNotes := relnotes.Text;
end;

procedure TPredefDiscographyEditor.cdmixflagClick(Sender: TObject);
begin
  thegendisc.CDMixed := cdmixflag.Checked;
end;

procedure TPredefDiscographyEditor.Button11Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages\');
  GFXLoader_RefreshVFSFolderList;
  GFXLoader_SetCurrentSelection(thegenrelease.CoverFront);
  form4.showmodal;
  if form4.modalresult = mrOk then
  begin
    // image1.picture.loadfromfile(globalphoto);
    getimagefromdatabase(selectedfullname, Image1.Picture);
    thegenrelease.CoverFront := selectedfilename;
  end;
end;

procedure TPredefDiscographyEditor.Button12Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages\');
  GFXLoader_RefreshVFSFolderList;
  GFXLoader_SetCurrentSelection(thegenrelease.CoverBack);
  form4.showmodal;
  if form4.modalresult = mrOk then
  begin
    // image1.picture.loadfromfile(globalphoto);
    getimagefromdatabase(selectedfullname, Image2.Picture);
    thegenrelease.CoverBack := selectedfilename;
  end;
end;

procedure TPredefDiscographyEditor.Button15Click(Sender: TObject);
begin
  theDiscoG.Clear;
  UpdateDiscoGMain;
end;

procedure TPredefDiscographyEditor.Button8Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to theDiscoG.Count - 1 do
  begin
    thegenrelease := theDiscoG.GeneratedRelease[u];
    GeneratePredefinedRelease(theband, thegenrelease, predefreleases,
      predefartists, predefsongs, PreDefRecordLabels);
    UpdateReleaseCache(PreDefRecordLabels, predefreleases);

  end;
  updatepredefsongs;
  RefreshReleases;
end;

procedure TPredefDiscographyEditor.discoglistMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: integer);
begin
  if discoglist.ItemAtPos(Point(X, Y), True) = -1 then
  begin

    Image1.Picture.Assign(nil);
    Image2.Picture.Assign(nil);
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

procedure TPredefDiscographyEditor.gencdlistMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: integer);
begin
  if gencdlist.ItemAtPos(Point(X, Y), True) = -1 then
  begin
    edittracks.Enabled := False;
    generatetracks.Enabled := False;

    gentracklist.Clear;
  end;

end;

procedure TPredefDiscographyEditor.Button7Click(Sender: TObject);
var
  str: string;
begin
  if pregengenre.ItemIndex = -1 then
    exit;

  str := editorgeneratetrackname(thegenrelease.UseAlias,
    thegenrelease.ReleaseAlias, ReturnFirstStringFromPath(pregengenre.Text),
    theband.Name, predefartists, predefsongs);
  thegenrelease.Title := str;
  pregentitle.Text := str;
  UpdateDiscoGSel;
end;

procedure TPredefDiscographyEditor.generatebuttonClick(Sender: TObject);
var
  perfstarttime64, perffreq64: int64;
begin
 startoperationtimemeasurement(perfstarttime64, perffreq64);

  relnotes.Text := OllamaResponse.GenerateText(ollamamodel, prompt.text);

  thegenrelease.ReleaseNotes := relnotes.Text;
     endoperationtimemeasurement(perfstarttime64, perffreq64,
    'Text generation time: ');
end;

procedure TPredefDiscographyEditor.generatetracksClick(Sender: TObject);
var
  length, bpm, Y: integer;
  numtocreate: integer;
  gentrk: artistpool_predefined.IXMLGeneratedTrackType;
begin
  numtocreate := StrToInt(inputbox('Request', 'Enter number of tracks', '0'));

  for Y := 0 to numtocreate - 1 do
  begin
    gentrk := thegendisc.GeneratedTrack.add;

    gentrk.Text := editorgeneratetrackname(thegenrelease.UseAlias,
      thegenrelease.ReleaseAlias, ReturnFirstStringFromPath(pregengenre.Text),
      theband.Name, predefartists, predefsongs);

    GenerateSongStatsFromGenreautofind(pregengenre.Text, length, bpm);
    gentrk.Len := length;
  end;
  updatetracks(gencdlist.ItemIndex);
end;

procedure TPredefDiscographyEditor.Button13Click(Sender: TObject);
var
  numfiles, t: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  SourceImage: TBitmap32;
  DestImage: TBitmap32;
  index, NewHeight: integer;
  newfilename: string;
  smallimage: string;
  labelwasnew: boolean;
  Options: TResamplingOptions;
  newname, ext: string;
  imagepath: string;
begin

  Options.Resampler := rsKernel;
  Options.Kernel := ksLanczos;
  Options.KernelMode := kmDynamic;

  dataloaded := False;
  numfiles := 0;
  if thegenrelease.ReleaseAlias <> '' then

    discogsreleaseimporter.Edit1.Text := thegenrelease.ReleaseAlias + ' - ' +
      thegenrelease.Title
  else
    discogsreleaseimporter.Edit1.Text := GetPregenReleaseArtist(thegenrelease,
      thegenrelease.ReleaseArtists) + ' - ' + thegenrelease.Title;
  discogsreleaseimporter.showmodal;
  if discogsreleaseimporter.modalresult = mrOk then
  begin
    index := discoglist.ItemIndex;
    newname := format(theband.Name + ' DiscoGraphy %0.3d %s - %s',
      [index + 1, GetPregenReleaseArtist(thegenrelease,
      thegenrelease.ReleaseArtists), thegenrelease.Title]);

    newname := stringreplace(newname, ' ', '_', [rfReplaceAll]);
    newname := stringreplace(newname, '/', '_', [rfReplaceAll]);
    newname := stringreplace(newname, '&', 'and', [rfReplaceAll]);

    imagepath := gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages';
    debug('Images will be saved to ' + imagepath +
      ', using default DiscoGS filename');
    for t := 0 to discogsreleaseimporter.CheckListBox1.Items.Count - 1 do
    begin
      if discogsreleaseimporter.CheckListBox1.Checked[t] = True then
      begin

        debug('grabbing larger image ' + ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri));
        HTMLGetImageToDir(releaseinfo.Release.Images.Image[t].Uri,
          basedir + '\Data\Temp\DiscoGSImageTemp',
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        FileCopy(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri),
          imagepath + '\' + ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri));
        debug('Performing resize for small image...');
        SourceImage := TBitmap32.Create;
        SourceImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        DestImage := TBitmap32.Create;
        DestImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        ext := '.jpg';
        newfilename := newname + ext;

        debug('Target filename: ' + newfilename);
        NewHeight := GetProportionalHeight(SourceImage.Height,
          SourceImage.Width, 256);
        debug('New height: 256x' + IntToStr(NewHeight));
        ExecuteResample(DestImage, 256, NewHeight, Options);
        SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
        smallimage := newfilename;
        SourceImage.Free;
        DestImage.Free;

        debug('Performing resize for large image...');
        SourceImage := TBitmap32.Create;
        SourceImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        DestImage := TBitmap32.Create;
        DestImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        newfilename := ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri);
        newfilename := changefileext(newfilename, '');
        newfilename := newname + '_Large' + ext;
        debug('Target filename: ' + newfilename);
        NewHeight := GetProportionalHeight(SourceImage.Height,
          SourceImage.Width, 512);
        debug('New height: 512x' + IntToStr(NewHeight));
        ExecuteResample(DestImage, 512, NewHeight, Options);
        SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
        SourceImage.Free;
        DestImage.Free;

        if deletefile(imagepath + '\' + ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri)) = True then
        begin
          debug('Source image successfully deleted');
        end
        else
          debug('Error deleting ' + imagepath + '\' +
            ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));

        Inc(numfiles);
      end;

    end;

    if numfiles > 0 then
    begin

      if numfiles = 1 then
      begin
        debug('Single file chosen...');
        debug('Last filename: ' + smallimage);
        debug('Auto-assigning image and updating it');
        thegenrelease.CoverFront := smallimage;
        Checkimage(smallimage, Image1);
      end;

    end;

  end;

end;

procedure TPredefDiscographyEditor.relartistlistClick(Sender: TObject);
begin

  theartist := thegenrelease.ReleaseArtists.ReleaseArtistData
    [relartistlist.ItemIndex];
  if theartist.Text = 'new artist' then
    exit;
  artistnamelist.ItemIndex := artistnamelist.Items.IndexOf(theartist.Text);
  artistjoin.Text := theartist.Join;

  UpdateAliases(True);

end;

procedure TPredefDiscographyEditor.gentrkartistKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  thegentrack.artist := gentrkartist.Text;
end;

procedure TPredefDiscographyEditor.genartistjoinKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  thegentrack.artistjoin := genartistjoin.Text;
end;

procedure TPredefDiscographyEditor.featKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thegentrack.Featuring := feat.Text;
end;

procedure TPredefDiscographyEditor.numitemsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if numitems.Text <> '' then
    thegenrelease.PressingLimit := StrToInt(numitems.Text);
end;

procedure TPredefDiscographyEditor.numpassesKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  if numpasses.Text <> '' then
    thegenrelease.NumPressings := StrToInt(numpasses.Text);
end;

procedure TPredefDiscographyEditor.Button16Click(Sender: TObject);
begin
  theartist := thegenrelease.ReleaseArtists.add;
  theartist.Text := 'new artist';
  theartist.Join := '';
  RefreshReleaseArtistList;
  UpdateDiscoGSel;
end;

procedure TPredefDiscographyEditor.Button17Click(Sender: TObject);
begin
  thegenrelease.ReleaseArtists.Delete(relartistlist.ItemIndex);
  RefreshReleaseArtistList;
  UpdateDiscoGSel;
end;

procedure UpdateAliases(fromListclick: boolean = False);
var
  aliasind, bandind, h: integer;
  foundwithalias: boolean;
  tempband: IXMLBandType;
begin

  bandind := getartistindex(theartist.Text, predefartists, foundwithalias,
    aliasind);
  tempband := predefartists.Band[bandind];

  PredefDiscographyEditor.selaliaslist.Clear;
  for h := 0 to tempband.Alt_Aliases.Count - 1 do
  begin
    PredefDiscographyEditor.selaliaslist.Items.add
      (tempband.Alt_Aliases.Alias[h].Text);
  end;
  if fromListclick = True then
  begin
    if foundwithalias = True then
    begin
      PredefDiscographyEditor.artistnamelist.ItemIndex :=
        PredefDiscographyEditor.artistnamelist.Items.IndexOf(tempband.Name);
      PredefDiscographyEditor.selaliaslist.ItemIndex :=
        PredefDiscographyEditor.selaliaslist.Items.IndexOf
        (PredefDiscographyEditor.relartistlist.Items
        [PredefDiscographyEditor.relartistlist.ItemIndex]);
    end
    else
      PredefDiscographyEditor.selaliaslist.ItemIndex := -1;

  end;

end;

procedure TPredefDiscographyEditor.artistnamelistClick(Sender: TObject);

begin
  theartist.Text := artistnamelist.Text;
  UpdateAliases;
  if relartistlist.ItemIndex <> -1 then
  begin
    relartistlist.Items[relartistlist.ItemIndex] := theartist.Text;
  end;
  UpdateDiscoGSel;
end;

procedure TPredefDiscographyEditor.artistjoinKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  theartist.Join := artistjoin.Text;
  UpdateDiscoGSel;

end;

procedure TPredefDiscographyEditor.Button14Click(Sender: TObject);
var
  numfiles, t: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  SourceImage: TBitmap32;
  DestImage: TBitmap32;
  NewHeight: integer;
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
  if thegenrelease.ReleaseAlias <> '' then

    discogsreleaseimporter.Edit1.Text := thegenrelease.ReleaseAlias + ' - ' +
      thegenrelease.Title
  else
    discogsreleaseimporter.Edit1.Text := GetPregenReleaseArtist(thegenrelease,
      thegenrelease.ReleaseArtists) + ' - ' + thegenrelease.Title;
  discogsreleaseimporter.showmodal;
  if discogsreleaseimporter.modalresult = mrOk then
  begin
    imagepath := gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages';
    debug('Images will be saved to ' + imagepath +
      ', using default DiscoGS filename');
    for t := 0 to discogsreleaseimporter.CheckListBox1.Items.Count - 1 do
    begin
      if discogsreleaseimporter.CheckListBox1.Checked[t] = True then
      begin

        debug('grabbing larger image ' + ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri));
        HTMLGetImageToDir(releaseinfo.Release.Images.Image[t].Uri,
          basedir + '\Data\Temp\DiscoGSImageTemp',
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        FileCopy(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri),
          imagepath + '\' + ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri));
        debug('Performing resize for small image...');
        SourceImage := TBitmap32.Create;
        SourceImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        DestImage := TBitmap32.Create;
        DestImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        newfilename := ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri);
        newfilename := changefileext(newfilename, '');
        newfilename := newfilename + '_256.jpg';
        debug('Target filename: ' + newfilename);
        NewHeight := GetProportionalHeight(SourceImage.Height,
          SourceImage.Width, 256);
        debug('New height: 256x' + IntToStr(NewHeight));
        ExecuteResample(DestImage, 256, NewHeight, Options);
        SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
        smallimage := newfilename;
        SourceImage.Free;
        DestImage.Free;

        debug('Performing resize for large image...');
        SourceImage := TBitmap32.Create;
        SourceImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        DestImage := TBitmap32.Create;
        DestImage.LoadFromFile(imagepath + '\' +
          ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));
        newfilename := ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri);
        newfilename := changefileext(newfilename, '');
        newfilename := newfilename + '_256_Large.jpg';
        debug('Target filename: ' + newfilename);
        NewHeight := GetProportionalHeight(SourceImage.Height,
          SourceImage.Width, 512);
        debug('New height: 512x' + IntToStr(NewHeight));
        ExecuteResample(DestImage, 512, NewHeight, Options);
        SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
        SourceImage.Free;
        DestImage.Free;

        if deletefile(imagepath + '\' + ExtractUrlFileName
          (releaseinfo.Release.Images.Image[t].Uri)) = True then
        begin
          debug('Source image successfully deleted');
        end
        else
          debug('Error deleting ' + imagepath + '\' +
            ExtractUrlFileName(releaseinfo.Release.Images.Image[t].Uri));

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
        thegenrelease.CoverBack := smallimage;
        getimagefromdatabase('GFX\CoverImages\' + smallimage, Image2.Picture);
      end;

    end;

  end;

end;

procedure TPredefDiscographyEditor.selaliaslistClick(Sender: TObject);
begin
  theartist.Text := selaliaslist.Text;
  if relartistlist.ItemIndex <> -1 then
  begin
    relartistlist.Items[relartistlist.ItemIndex] := theartist.Text;
  end;

  UpdateDiscoGSel;
end;

procedure TPredefDiscographyEditor.truecompClick(Sender: TObject);
begin
  thegenrelease.IsTrueVA := truecomp.Checked;
end;

procedure TPredefDiscographyEditor.ResizeAndAssignImage(srcimage: string;
  var storevalue: WideString; backcover: boolean = False);
var
  numfiles, t: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  SourceImage: TBitmap32;
  DestImage: TBitmap32;
  NewHeight: integer;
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
  if backcover = True then
    newname := format(theband.Name + ' DiscoGraphy %0.3d %s - %s BACK',
      [index + 1, GetPregenReleaseArtist(thegenrelease,
      thegenrelease.ReleaseArtists), thegenrelease.Title])
  else

    newname := format(theband.Name + ' DiscoGraphy %0.3d %s - %s',
      [index + 1, GetPregenReleaseArtist(thegenrelease,
      thegenrelease.ReleaseArtists), thegenrelease.Title]);

  newname := stringreplace(newname, ' ', '_', [rfReplaceAll]);
  newname := stringreplace(newname, '/', '_', [rfReplaceAll]);
  newname := stringreplace(newname, '&', 'and', [rfReplaceAll]);
  ImageImportdlg.InitialDir := gamepath + '\Data\GFX';
  imagepath := gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages';
  debug('Performing resize for small image...');
  SourceImage := TBitmap32.Create;
  inputname := srcimage;

  SourceImage.LoadFromFile(inputname);
  DestImage := TBitmap32.Create;
  DestImage.LoadFromFile(inputname);
  ext := '.jpg';
  newfilename := newname + ext;

  debug('Target filename: ' + newfilename);
  NewHeight := GetProportionalHeight(SourceImage.Height,
    SourceImage.Width, 256);
  debug('New height: 256x' + IntToStr(NewHeight));
  ExecuteResample(DestImage, 256, NewHeight, Options);
  SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
  storevalue := newfilename;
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
  NewHeight := GetProportionalHeight(SourceImage.Height,
    SourceImage.Width, 512);
  debug('New height: 512x' + IntToStr(NewHeight));
  ExecuteResample(DestImage, 512, NewHeight, Options);
  SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
  SourceImage.Free;
  DestImage.Free;
  Inc(numfiles);
  // debugnoln('Updating graphics database ... ');
  // updatemodgfx_silent;
  // debug('OK');

  // GetImageFromDatabase('GFX\CoverImages\' + smallimage, Image1.picture);

end;

procedure TPredefDiscographyEditor.Button19Click(Sender: TObject);
var
  t: integer;
  loc, ext, ext_back, newname, newname_back: string;
  lst: TStrings;
begin
  for t := 0 to theDiscoG.Count - 1 do
  begin
    if (theDiscoG.GeneratedRelease[t].CoverFront <> '') then
    begin
      debug('Renaming ' + theDiscoG.GeneratedRelease[t].CoverFront);
      ext := extractfileext(theDiscoG.GeneratedRelease[t].CoverFront);
      newname := format(theband.Name + ' DiscoGraphy %0.3d %s - %s',
        [t + 1, GetPregenReleaseArtist(theDiscoG.GeneratedRelease[t],
        theDiscoG.GeneratedRelease[t].ReleaseArtists),
        theDiscoG.GeneratedRelease[t].Title]);
      newname_back :=
        format(theband.Name + ' DiscoGraphy %0.3d %s - %s BackCover',
        [t + 1, GetPregenReleaseArtist(theDiscoG.GeneratedRelease[t],
        theDiscoG.GeneratedRelease[t].ReleaseArtists),
        theDiscoG.GeneratedRelease[t].Title]);
      newname := stringreplace(newname, ' ', '_', [rfReplaceAll]);
      newname := stringreplace(newname, '/', '_', [rfReplaceAll]);
      newname := stringreplace(newname, '&', 'and', [rfReplaceAll]);
      newname_back := stringreplace(newname_back, ' ', '_', [rfReplaceAll]);
      newname_back := stringreplace(newname_back, '/', '_', [rfReplaceAll]);
      newname_back := stringreplace(newname_back, '&', 'and', [rfReplaceAll]);
      lst := TStringList.Create;
      AdvBuildFileList(gamepath + '\Data\Mods\' + modpath + '\' +
        theDiscoG.GeneratedRelease[t].CoverFront, faAnyFile, lst, amAny,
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
          theDiscoG.GeneratedRelease[t].CoverFront + '" not found!?');
      lst := TStringList.Create;
      AdvBuildFileList(gamepath + '\Data\Mods\' + modpath + '\' +
        changefileext(theDiscoG.GeneratedRelease[t].CoverFront, '') + '_Large' +
        ext, faAnyFile, lst, amAny, [flFullNames, flRecursive]);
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
          changefileext(theDiscoG.GeneratedRelease[t].CoverFront, '') + '_Large'
          + ext + '" not found!?');

      if theDiscoG.GeneratedRelease[t].CoverBack <> '' then
      begin

        AdvBuildFileList(gamepath + '\Data\Mods\' + modpath + '\' +
          theDiscoG.GeneratedRelease[t].CoverBack, faAnyFile, lst, amAny,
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
            theDiscoG.GeneratedRelease[t].CoverBack + '" not found!?');
        lst := TStringList.Create;
        AdvBuildFileList(gamepath + '\Data\Mods\' + modpath + '\' +
          changefileext(theDiscoG.GeneratedRelease[t].CoverBack, '') + '_Large'
          + ext, faAnyFile, lst, amAny, [flFullNames, flRecursive]);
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
            changefileext(theDiscoG.GeneratedRelease[t].CoverBack, '') +
            '_Large' + ext + '" not found!?');

      end;

      theDiscoG.GeneratedRelease[t].CoverFront := newname + ext;
      if theDiscoG.GeneratedRelease[t].CoverBack <> '' then
      begin
        theDiscoG.GeneratedRelease[t].CoverBack := newname_back + ext;
      end;

      lst.Free;

    end;

  end;

  debug('Updating graphics database ... ');
  updatemodgfx_silent;
  debug('OK');

end;

procedure TPredefDiscographyEditor.Button20Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to theDiscoG.Count - 1 do
  begin
    if theDiscoG.GeneratedRelease[t].CoverFront <> '' then
      theDiscoG.GeneratedRelease[t].CoverFront := '';
    if theDiscoG.GeneratedRelease[t].CoverBack <> '' then
      theDiscoG.GeneratedRelease[t].CoverBack := '';
  end;

end;

procedure TPredefDiscographyEditor.Button21Click(Sender: TObject);
begin

  Image1.Picture.Assign(nil);
  thegenrelease.CoverFront := '';
end;

procedure TPredefDiscographyEditor.Button22Click(Sender: TObject);
begin
  Image2.Picture.Assign(nil);
  thegenrelease.CoverBack := '';

end;

procedure TPredefDiscographyEditor.Button23Click(Sender: TObject);
var
  Data: WideString;
begin
  if ImageImportdlg.Execute then
  begin
    ResizeAndAssignImage(ImageImportdlg.FileName, Data);
    debug('Auto-assigning image and updating it');
    thegenrelease.CoverFront := Data;
    Checkimage(thegenrelease.CoverFront, Image1);

  end;

end;

procedure TPredefDiscographyEditor.Button24Click(Sender: TObject);
begin
  form24.DisplayWaitScreen('Updating mod graphics database', False,
    False, False);

  application.ProcessMessages;
  updatemodgfx_silent;
  form24.HideWaitScreen;

end;

procedure TPredefDiscographyEditor.Button25Click(Sender: TObject);
var
  Data: WideString;
begin
  if ImageImportdlg.Execute then
  begin
    ResizeAndAssignImage(ImageImportdlg.FileName, Data, True);
    debug('Auto-assigning image and updating it');
    thegenrelease.CoverBack := Data;
    Checkimage(thegenrelease.CoverBack, Image2);
  end;
end;

procedure TPredefDiscographyEditor.Button26Click(Sender: TObject);
begin
  thegenrelease.ReleaseUID := GenerateUniqueID;
  reluid.Text := thegenrelease.ReleaseUID;
end;

function generatetracklist(therel: artistpool_predefined.IXMLGeneratedReleaseType): string;
var
  thestrings: TStringList;
  z, Y: integer;
  thedisc: IXMLGeneratedDiscType;
begin
  thestrings := TStringList.Create;

  if therel.TracksContainer.Count > 0 then
  begin

    for z := 0 to therel.TracksContainer.Count - 1 do
    begin
      thestrings.add('CD ' + IntToStr(z + 1) + ':');
      thestrings.add('');
      for Y := 0 to therel.TracksContainer.GeneratedDisc[z]
        .GeneratedTrack.Count - 1 do
      begin
        thestrings.add(format('%0.2d. %s',
          [Y + 1, therel.TracksContainer.GeneratedDisc[z].GeneratedTrack
          [Y].Text]));
      end;
      thestrings.add('');
    end;
  end;
  Result := thestrings.Text;
end;

procedure TPredefDiscographyEditor.Button28Click(Sender: TObject);
var
  X: string;
  Lines: TStrings;
begin
  Lines := TStringList.Create;
  Lines.add('Generate a description for a release with the following notes:');
  Lines.add('');

  Lines.add('Artist: ' + GetPregenReleaseArtist(thegenrelease,
    thegenrelease.ReleaseArtists));
  Lines.add('Title: ' + thegenrelease.Title);
  Lines.add('Genre: ' + thegenrelease.ReleaseGenre);
  Lines.add('Record label: ' + thegenrelease.RecordLabel);
  Lines.add('Media type: ' + thegenrelease.ReleaseFormat);
  Lines.add('');
  Lines.add('');
  Lines.add('Tracklist:');
  Lines.add('');
  Lines.add(generatetracklist(thegenrelease));
  Lines.add('');
  Lines.add('Description:');
  prompt.Text := Lines.Text;
end;

procedure TPredefDiscographyEditor.relparentuidKeyUp(Sender: TObject;
  var Key: word; Shift: TShiftState);
begin
  thegenrelease.ReleaseParentUID := relparentuid.Text;

end;

procedure TPredefDiscographyEditor.relparentuidChange(Sender: TObject);
begin
  parentrelinfo.Caption := FindReleaseInfoByUID(relparentuid.Text);

end;

procedure TPredefDiscographyEditor.ListGenreLabelsClick(Sender: TObject);
begin
  ListRecordLabels;
end;

procedure TPredefDiscographyEditor.Button29Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to theDiscoG.Count - 1 do
  begin
    theDiscoG.GeneratedRelease[u].ReleaseUID := GenerateUniqueID;
  end;
  if thegenrelease <> nil then
    reluid.Text := thegenrelease.ReleaseUID;
end;

procedure TPredefDiscographyEditor.Button18Click(Sender: TObject);
begin
  thegendisc.GeneratedTrack.Clear;
end;

procedure TPredefDiscographyEditor.cbbGenreOverrideClick(Sender: TObject);
begin
  if cbbGenreOverride.ItemIndex = 0 then
    thegentrack.GenreOverride := ''
  else
    thegentrack.GenreOverride := cbbGenreOverride.Text;
end;

end.
