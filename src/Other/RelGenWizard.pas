unit RelGenWizard;

interface

uses
  Windows,
  Messages,
  GameStructures,
  SysUtils,
  Variants,
  RecordLabels,
  PredefinedReleases,
  artistpool_predefined,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  JvWizard,
  JvExControls,
  JvComponent,
  MusicReleaseTypes,
  JvWizardRouteMapList,
  JvWizardRouteMapSteps,
  StdCtrls,
  CheckLst,
  JvExCheckLst,
  JvCheckListBox,
  Grids,
  ValEdit,
  ImgList,
  JvInstallLabel, System.ImageList;

type
  TForm14 = class(TForm)
    JvWizard1:       TJvWizard;
    SelectLabels:    TJvWizardInteriorPage;
    ReleaseGeneratorWizardStart: TJvWizardInteriorPage;
    JvCheckListBox1: TJvCheckListBox;
    Label1:          TLabel;
    Label2:          TLabel;
    Button1:         TButton;
    Button2:         TButton;
    ComboBox1:       TComboBox;
    Button3:         TButton;
    GroupBox1:       TGroupBox;
    Label3:          TLabel;
    managersinfo:    TLabel;
    Label5:          TLabel;
    Label6:          TLabel;
    genreinfo:       TLabel;
    Label8:          TLabel;
    sublabelinfo:    TLabel;
    signedartistlist: TLabel;
    JvWizardInteriorPage1: TJvWizardInteriorPage;
    ValueListEditor1: TValueListEditor;
    Label4:          TLabel;
    selcount:        TLabel;
    Label7:          TLabel;
    Label9:          TLabel;
    stats:           TLabel;
    JvWizardInteriorPage2: TJvWizardInteriorPage;
    Label10:         TLabel;
    ImageList1:      TImageList;
    ScrollBox1:      TScrollBox;
    JvInstallLabel1: TJvInstallLabel;
    ScrollBox2:      TScrollBox;
    labelslist:      TLabel;
    procedure ReleaseGeneratorWizardStartNextButtonClick(Sender: TObject;
      var Stop: boolean);
    procedure ComboBox1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure JvCheckListBox1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure SelectLabelsNextButtonClick(Sender: TObject; var Stop: boolean);
    procedure JvCheckListBox1ClickCheck(Sender: TObject);
    procedure JvWizardInteriorPage1NextButtonClick(Sender: TObject;
      var Stop: boolean);
    procedure JvWizardInteriorPage2Page(Sender: TObject);
    procedure JvWizardInteriorPage2FinishButtonClick(Sender: TObject;
      var Stop: boolean);
    procedure JvWizard1CancelButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
  media_generate_amount = record
    mainindex: integer;
    subindex:  integer;
    Count:     integer;
  end;


var
  mediageneratecounts: array of ^media_generate_amount;
  mediageneratecnt: integer;
  Form14:    TForm14;
  LabelList: TStrings;

function GenerateSTRfromStringList(s: TStrings): string;

implementation

uses
  mainform,
  dataeditor,
  XMLIntf,
  infoprev;

{$R *.dfm}

procedure UpdateSelectionAmount;
var
  checkedamount: integer;
  t: integer;
begin
  checkedamount := 0;
  for t := 0 to form14.JvCheckListBox1.Items.Count - 1 do
  begin
    if form14.JvCheckListBox1.Checked[t] = True then
    begin
      Inc(checkedamount);
    end;
  end;

  if checkedamount = 1 then
  begin
    form14.selcount.Caption := IntToStr(checkedamount) + ' label selected.';
  end
  else

  begin
    form14.selcount.Caption := IntToStr(checkedamount) + ' labels selected.';
  end;

end;


procedure TForm14.ReleaseGeneratorWizardStartNextButtonClick(Sender: TObject;
  var Stop: boolean);
var
  t, z: integer;
begin
  ComboBox1.Clear;
  for t := 0 to GenreData.Count - 1 do
  begin
    for z := 0 to genredata.Genre[t].Count - 1 do
    begin
      combobox1.Items.add(genredata.Genre[t].Name + ' / ' +
        genredata.Genre[t].Subgenre[z].Name);
    end;
  end;

  jvchecklistbox1.Clear;
  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    JvCheckListBox1.Items.add(predefrecordlabels.RecordLabel[t].Name);
  end;

end;

procedure TForm14.ComboBox1Click(Sender: TObject);
begin
  Button2.Enabled := True;
end;

procedure TForm14.Button1Click(Sender: TObject);
begin
  JvCheckListBox1.CheckAll;
  updateselectionamount;
end;

procedure TForm14.Button3Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to JvCheckListBox1.Items.Count - 1 do
  begin
    JvCheckListBox1.Checked[t] := False;
  end;
  updateselectionamount;
end;

procedure TForm14.JvCheckListBox1Click(Sender: TObject);
var
  recordlabelind: integer;
  thisrecordlabel: IXMLRecordLabelType;
  u: integer;
  managers: string;
  artists: string;
  sublabels: string;
begin
  recordlabelind  := GetRecordLabelIndex(
    jvchecklistbox1.Items[jvchecklistbox1.ItemIndex], predefrecordlabels);
  thisrecordlabel := predefrecordlabels.RecordLabel[recordlabelind];
  genreinfo.Caption := thisrecordlabel.ReleasesMainGenre;
  if thisrecordlabel.ReleasesFixSubGenre = True then
  begin
    genreinfo.Caption := thisrecordlabel.ReleasesMainGenre + ' / ' +
      thisrecordlabel.ReleasesSubGenre;
  end;

  if thisrecordlabel.LabelManagers.Count = 0 then
  begin
    managersinfo.Caption := 'None';
  end
  else
  begin
    managers := '';
    for u := 0 to thisrecordlabel.LabelManagers.Count - 1 do
    begin
      managers := managers + thisrecordlabel.LabelManagers.Person[u];
      if u < thisrecordlabel.LabelManagers.Count - 1 then
      begin
        managers := managers + ', ';
      end;
    end;
    managersinfo.Caption := managers;
  end;



  if thisrecordlabel.SignedArtists.Count = 0 then
  begin
    signedartistlist.Caption := 'None';
  end
  else
  begin
    artists := '';
    for u := 0 to thisrecordlabel.Signedartists.Count - 1 do
    begin
      artists := artists + thisrecordlabel.SignedArtists.Contract[u].Text;
      if u < thisrecordlabel.Signedartists.Count - 1 then
      begin
        artists := artists + ', ';
      end;

    end;
    signedartistlist.Caption := artists;
  end;


  // new sublabel system here

end;


procedure TForm14.Button2Click(Sender: TObject);
var
  t: integer;
  labelind: integer;
begin

  for t := 0 to jvchecklistbox1.Items.Count - 1 do
  begin
    labelind := getrecordlabelindex(jvchecklistbox1.items[t], predefrecordlabels);
    if (PreDefRecordLabels.RecordLabel[labelind].ReleasesMainGenre +
      ' / ' + PreDefRecordLabels.RecordLabel[labelind].ReleasesSubGenre) =
      ComboBox1.Text then
    begin
      JvCheckListBox1.Checked[t] := True;
    end
    else
    begin
      JvCheckListBox1.Checked[t] := False;
    end;

  end;
  UpdateSelectionAmount;
end;

function GenerateSTRfromStringList(s: TStrings): string;
var
  t: integer;
begin
  Result := '';

  for t := 0 to s.Count - 1 do
  begin
    Result := Result + s[t];
    if t < s.Count - 1 then
    begin
      Result := Result + ', ';
    end;
  end;

end;


procedure TForm14.SelectLabelsNextButtonClick(Sender: TObject; var Stop: boolean);
var
  t, i: integer;
  labels_str: string;
begin
  labels_str := '';
  labellist.Clear;
  for t := 0 to JvCheckListBox1.Items.Count - 1 do
  begin
    if jvchecklistbox1.Checked[t] = True then
    begin
      labellist.Add(jvchecklistbox1.Items[t]);
    end;

  end;
  labels_str := GenerateSTRfromStringList(labellist);
  labelslist.Caption := labels_str;
  Valuelisteditor1.Strings.Clear;
  for t := 0 to releasetypes.Count - 1 do
  begin
    for I := 0 to releasetypes.ReleaseFormat[t].Subtypes.Count - 1 do
    begin
      valuelisteditor1.Strings.Add(releasetypes.ReleaseFormat[t].DisplayName +
        ' / ' + releasetypes.ReleaseFormat[t].subtypes.Subtype[i].Text + '=0');
    end;

  end;

end;

procedure TForm14.JvCheckListBox1ClickCheck(Sender: TObject);
begin
  UpdateSelectionAmount;
end;

procedure TForm14.JvWizardInteriorPage1NextButtonClick(Sender: TObject;
  var Stop: boolean);
var
  srcstr: string;
  searchmain, searchsub: string;
  i, t: integer;
begin

  JvInstallLabel1.Lines.Clear;
  jvinstalllabel1.Height := 397;

  if labellist.Count > 15 then
  begin
    jvinstalllabel1.Height := 660;
  end;
  ScrollBox1.ScrollInView(jvinstalllabel1);
  for t := 0 to LabelList.Count - 1 do
  begin
    jvinstalllabel1.Lines.Add(labellist[t]);
  end;

end;

procedure TForm14.JvWizardInteriorPage2Page(Sender: TObject);
var
  z, x, t: integer;
  srcstr:  string;
  searchmain, searchsub: string;
  newrelease: predefinedreleases.IXMLReleaseType;
  mediatype, mediasubtype: string;
  origlbl: string;
  mediaindex, mediasubindex: integer;
begin
  mediageneratecnt := 0;

  for t := 0 to ValueListEditor1.Strings.Count - 1 do
  begin
    setlength(mediageneratecounts, mediageneratecnt + 1);
    new(mediageneratecounts[mediageneratecnt]);
    srcstr := valuelisteditor1.strings.Names[t];
    searchmain := copy(srcstr, 1, pos('/', srcstr) - 2);
    searchsub := copy(srcstr, pos('/', srcstr) + 2, length(srcstr));
    mediageneratecounts[mediageneratecnt].Count :=
      StrToInt(ValueListEditor1.Strings.values[valuelisteditor1.strings.Names[t]]);
    mediageneratecounts[mediageneratecnt].subindex :=
      GetMediaTypeIndex(searchmain, searchsub,
      mediageneratecounts[mediageneratecnt].mainindex);
    //showmessage(format('VITTU PERKELE -> cnt=%d main=%d sub=%d',[mediageneratecounts[mediageneratecnt].count,mediageneratecounts[mediageneratecnt].mainindex,mediageneratecounts[mediageneratecnt].subindex]));
    Inc(mediageneratecnt);
  end;


  for t := 0 to LabelList.Count - 1 do
  begin
    application.ProcessMessages;
    for x := 0 to mediageneratecnt - 1 do
    begin
      if mediageneratecounts[x].Count > 0 then
      begin

        mediaindex := mediageneratecounts[x].mainindex;
        mediasubindex := mediageneratecounts[x].subindex;
        mediatype  := releasetypes.ReleaseFormat[mediaindex].DisplayName;
        mediasubtype :=
          releasetypes.ReleaseFormat[mediaindex].Subtypes.Subtype[mediasubindex].Text;


        if mediasubtype = 'Single' then
        begin
          for z := 0 to mediageneratecounts[x].Count - 1 do
          begin
            JvInstallLabel1.Lines[t] :=
              LabelList[t] + ' - (Singles ' +mediatype + ' '+format('%0.2f%%',
              [(z / mediageneratecounts[x].Count) * 100]) + '  done)';
            application.ProcessMessages;
            newrelease :=
              DefaultReleaseGenerator_GenerateSingle(predefartists,
              LabelList[t], mediatype, '', predefsongs, predefreleases,
              PreDefRecordLabels, True, '');
          end;
        end;
        if (mediasubtype = 'Maxi') and (mediasubtype = 'CD') then
        begin
          for z := 0 to mediageneratecounts[x].Count - 1 do
          begin
            JvInstallLabel1.Lines[t] :=
              LabelList[t] + ' - (Maxis ' + mediatype + ' '+format('%0.2f%%',
              [(z / mediageneratecounts[x].Count) * 100]) + ' done)';
            application.ProcessMessages;
            newrelease :=
              DefaultReleaseGenerator_GenerateMaxi(predefartists,
              LabelList[t], 'CD', predefsongs, predefreleases,
              PreDefRecordLabels, True, '');
          end;
        end;
        if (mediasubtype = 'Compilation') and ((mediatype='CD') or (mediatype='Digital')) then
        begin
          for z := 0 to mediageneratecounts[x].Count - 1 do
          begin
            JvInstallLabel1.Lines[t] :=
              LabelList[t] + ' - (Compilations ' + mediatype + ' '+format(
              '%0.2f%%', [(z / mediageneratecounts[x].Count) * 100]) + ' done)';
            application.ProcessMessages;
            newrelease :=
              DefaultReleaseGenerator_GenerateCompilation(predefartists,
              LabelList[t], mediatype, predefsongs, predefreleases,
              PreDefRecordLabels, True, '');
          end;
        end;
        if (mediasubtype = 'Album') and ((mediatype='CD') or (mediatype='Digital'))  then
        begin
          for z := 0 to mediageneratecounts[x].Count - 1 do
          begin
            JvInstallLabel1.Lines[t] :=
              LabelList[t] + ' - (Albums ' + mediatype + ' '+format('%0.2f%%',
              [(z / mediageneratecounts[x].Count) * 100]) + ' done)';
            application.ProcessMessages;
            newrelease :=
              DefaultReleaseGenerator_GenerateAlbum(predefartists,
              LabelList[t], mediatype, '', predefsongs, predefreleases,
              PreDefRecordLabels, True, '');
          end;
        end;

      end;

    end;
    JvInstallLabel1.Lines[t] := LabelList[t] + ' - completed';
    JvInstallLabel1.SetImage(t, 1);

  end;

end;

procedure TForm14.JvWizardInteriorPage2FinishButtonClick(Sender: TObject;
  var Stop: boolean);
begin
  form14.ModalResult := mrOk;
end;

procedure TForm14.JvWizard1CancelButtonClick(Sender: TObject);
begin
  form14.modalresult := mrCancel;
end;

procedure TForm14.FormShow(Sender: TObject);
var
  totalsongnames: integer;
  totalartistnames: integer;
  s: integer;
begin
  LabelList := TStringList.Create;
  totalartistnames := 0;
  for s := 0 to artistnames.Count - 1 do
  begin
    Inc(totalartistnames, artistnames.NameGroup[s].Count);
  end;


  totalsongnames := 0;
  for s := 0 to thesongnames.Count - 1 do
  begin
    Inc(totalsongnames, thesongnames.SongNameGroup[s].Count);
  end;

  stats.Caption := IntToStr(predefartists.Count) + ' artists' + #13#10 +
    IntToStr(PreDefRecordLabels.Count) + ' record labels' + #13#10 +
    IntToStr(GenreData.Count) + ' main genres' + #13#10 +
    IntToStr(totalsongnames) + ' random song names' + #13#10 +
    IntToStr(totalartistnames) + ' random artist names.';
end;

end.

