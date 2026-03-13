unit EditChar;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  NameGenerator,
  GameEngineConfig,
  artistpool_predefined,
  {Editor_GFXHelperFunctions,}
  Engine_Filesystemfunctions, System.SysUtils,
  Gamestructures,
  JclFileUtils,
  JclStrings,
  countries,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ComCtrls,
  Vcl.ExtDlgs,
  Vcl.ExtCtrls, DynamicSkinForm, dsaadapter;

type
  TEditCharForm = class(TForm)
    Label1:        TLabel;
    Label2:        TLabel;
    firstname:     TEdit;
    lastname:      TEdit;
    Label3:        TLabel;
    birthyear:     TEdit;
    Label4:        TLabel;
    handle:        TEdit;
    Label5:        TLabel;
    countrysel:    TComboBox;
    citysel:       TComboBox;
    Label6:        TLabel;
    email:         TEdit;
    Label7:        TLabel;
    primaryrole:   TComboBox;
    Label8:        TLabel;
    secondaryrole: TComboBox;
    Label9:        TLabel;
    favgenre:      TComboBox;
    GroupBox1:     TGroupBox;
    Button1:       TButton;
    Button2:       TButton;
    Label12:       TLabel;
    turntables:    TTrackBar;
    turntableval:  TLabel;
    Label14:       TLabel;
    playing:       TTrackBar;
    playingval:    TLabel;
    Label16:       TLabel;
    stagepresval:  TLabel;
    stagepres:     TTrackBar;
    Label18:       TLabel;
    mixingval:     TLabel;
    mixing:        TTrackBar;
    Label20:       TLabel;
    composingval:  TLabel;
    composing:     TTrackBar;
    Label22:       TLabel;
    hardwareval:   TLabel;
    hardware:      TTrackBar;
    Label24:       TLabel;
    softwareval:   TLabel;
    software:      TTrackBar;
    Label26:       TLabel;
    gendersel:     TComboBox;
    Label27:       TLabel;
    businessval:   TLabel;
    business:      TTrackBar;
    Button3:       TButton;
    GroupBox2:     TGroupBox;
    CheckBox1:     TCheckBox;
    Edit1:         TEdit;
    Label10:       TLabel;
    Label11:       TLabel;
    Edit2:         TEdit;
    CheckBox2:     TCheckBox;
    Label13:       TLabel;
    Button4:       TButton;
    OpenPictureDialog1: TOpenPictureDialog;
    Panel1:        TPanel;
    Image1:        TImage;
    Label15:       TLabel;
    voiceskil:     TTrackBar;
    voiceval:      TLabel;
    Button5:       TButton;
    Label17: TLabel;
    dateofbirth: TEdit;
    dsaSkinAdapter1: TdsaSkinAdapter;
    btn1: TButton;
    procedure countryselClick(Sender: TObject);
    procedure favgenreClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure genderselClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure turntablesChange(Sender: TObject);
    procedure playingChange(Sender: TObject);
    procedure stagepresChange(Sender: TObject);
    procedure mixingChange(Sender: TObject);
    procedure composingChange(Sender: TObject);
    procedure hardwareChange(Sender: TObject);
    procedure softwareChange(Sender: TObject);
    procedure businessChange(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure voiceskilChange(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure btn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  EditCharForm: TEditCharForm;
  gender:       string;

procedure updatelists;
procedure ClearData;

implementation

uses
  {dataeditor,}
  {mainform,}
  System.Math,
  OpenPortrait, ProgressBar, VFSLoadImage, Game.GlobalData;

{$R *.dfm}

procedure ClearData;
begin
  editcharform.firstname.Text := '';
  editcharform.lastname.Text := '';
  editcharform.birthyear.Text := '';
  editcharform.handle.Text := '';
  editcharform.gendersel.ItemIndex := -1;
  EditCharForm.countrysel.ItemIndex := -1;
  EditCharForm.email.Text  := '';
  EditCharForm.turntables.Position := 0;
  EditCharForm.playing.Position := 0;
  EditCharForm.stagepres.Position := 0;
  EditCharForm.mixing.Position := 0;
  EditCharForm.composing.position := 0;
  editcharform.hardware.position := 0;
  EditCharForm.software.Position := 0;
  editcharform.business.Position := 0;
  editcharform.voiceskil.Position := 0;
end;

procedure TEditCharForm.countryselClick(Sender: TObject);
var
  t: integer;
begin
  citysel.Clear;
  for t := 0 to country.country[countrysel.ItemIndex].Count - 1 do
  begin
    if country.country[countrysel.ItemIndex].Has_states = 1 then
    begin
      EditCharForm.citysel.Items.add(
        country.Country[countrysel.ItemIndex].City[t].Text + ', ' +
        country.Country[countrysel.ItemIndex].City[t].State);
    end
    else
    begin
      EditCharForm.citysel.Items.add(
        country.Country[countrysel.ItemIndex].City[t].Text);
    end;
  end;
  Button3.Enabled := True;

end;

procedure TEditCharForm.favgenreClick(Sender: TObject);
var
  genreindex, subindex: integer;
  searchgenre: string;
begin
  searchgenre := favgenre.Text;
  searchgenre := copy(searchgenre, pos('/', searchgenre) + 2, length(searchgenre));

  subindex := getsubgenreindex(searchgenre, genreindex);

end;

procedure TEditCharForm.Button3Click(Sender: TObject);
var
  thecountry: IXMLCountryType;
var
  lastid: string;
  nat_id: string;
begin
  thecountry := country.Country[EditCharForm.countrysel.ItemIndex];
  nat_id := thecountry.Countryid;
  lastid := thecountry.Lastnamesid;
  gender := gendersel.Text;
  firstname.Text := Generatefirstname(gender, nat_id);
  lastname.Text := generatelastname('', lastid);

end;

procedure TEditCharForm.genderselClick(Sender: TObject);
begin
  case gendersel.ItemIndex of
    0:
    begin
      gender := 'male';
    end;
    1:
    begin
      gender := 'female';
    end
  end;

end;

procedure TEditCharForm.Button1Click(Sender: TObject);
begin
  EditCharForm.modalresult := mrOk;
end;

procedure updatelists;
var
  s, t: integer;
begin
  EditCharForm.countrysel.Clear;
  EditCharForm.favgenre.Clear;
  for t := 0 to GenreData.Count - 1 do
  begin
    for s := 0 to genredata.Genre[t].Count - 1 do
    begin
      EditCharForm.favgenre.items.add(genredata.genre[t].Name +
        ' / ' + genredata.genre[t].subgenre[s].Name);
    end;

  end;
  EditCharForm.primaryrole.Clear;
  EditCharForm.secondaryrole.Clear;
  for t := 0 to Artist_Roles.Count - 1 do
  begin
    EditCharForm.primaryrole.Items.add(artist_roles.Role[t].Name);
    EditCharForm.secondaryrole.Items.add(artist_roles.Role[t].Name);
  end;

  for t := 0 to country.Count - 1 do
  begin
    EditCharForm.countrysel.Items.add(country.Country[t].Name);
  end;

end;

procedure TEditCharForm.Button2Click(Sender: TObject);
begin
  EditCharForm.ModalResult := mrCancel;
end;

procedure TEditCharForm.turntablesChange(Sender: TObject);
begin
  turntableval.Caption := IntToStr(turntables.Position);
end;

procedure TEditCharForm.playingChange(Sender: TObject);
begin
  playingval.Caption := IntToStr(playing.position);
end;

procedure TEditCharForm.stagepresChange(Sender: TObject);
begin
  stagepresval.Caption := IntToStr(stagepres.position);

end;

procedure TEditCharForm.mixingChange(Sender: TObject);
begin
  mixingval.Caption := IntToStr(mixing.position);

end;

procedure TEditCharForm.composingChange(Sender: TObject);
begin
  composingval.Caption := IntToStr(composing.position);
end;

procedure TEditCharForm.hardwareChange(Sender: TObject);
begin
  hardwareval.Caption := IntToStr(hardware.position);
end;

procedure TEditCharForm.softwareChange(Sender: TObject);
begin
  softwareval.Caption := IntToStr(software.position);
end;

procedure TEditCharForm.businessChange(Sender: TObject);
begin
  businessval.Caption := IntToStr(business.position);
end;

procedure TEditCharForm.CheckBox1Click(Sender: TObject);
begin
  if checkbox1.Checked = True then
  begin
    Label11.Visible := True;
    Edit2.Visible := True;
  end
  else
  begin
    Label11.Visible := False;
    Edit2.Visible := False;
  end;

end;
// DONE: Code cleanup to make this fucking piece of shit faster!
procedure TEditCharForm.Button4Click(Sender: TObject);
var
  filelist: TStrings;
  inuselist: TStrings;
  usedby:  IXMLArtistType;
  z, x, f: integer;
begin

  //    if OpenPictureDialog1.Execute then
  //        begin
  //         Image1.Picture.LoadFromFile(openpicturedialog1.FileName);
  //         theartist.MemberPhoto := extractfilename(openpicturedialog1.filename);
  //        end
  (* filelist := TStringList.Create;
  inuselist := TStringList.Create;
  for z:=0 to predefartists.count-1 do
  begin
    for f:=0 to predefartists.band[z].members.count-1 do
    begin
      if predefartists.band[z].Members.Artist[f].MemberPhoto <> '' then
      begin
         inuselist.add(predefartists.band[z].Members.Artist[f].MemberPhoto);
      end;
    end;
  end;
  AdvBuildFileList('.\data\GFX\Photos\' + theartist.Gender + '\*.jpg',
    faAnyFile, filelist, amAny, []);
  form21.jvlistbox1.items.Clear;
  form11.Show;
  form11.progressbar1.max := filelist.Count;
  for f := 0 to filelist.Count - 1 do
  begin
    form11.progressbar1.position := f;

    form11.descr.Caption := 'Checking ' + filelist[f];
    application.ProcessMessages;
    if (inuselist.indexof(filelist[f])=-1) then
    begin
      form21.JvListBox1.Items.Add(filelist[f]);
    end;
  end;
  form11.hide;
  //   Form21.JvListBox1.Items.Assign(filelist);
  form21.showmodal;   *)
  GFXLoader_ToggleCharacterCheck(True);
  if theartist.gender='female' then
  GFXLoader_RestrictFolder('GFX\Photos\Female\') else
  GFXLoader_RestrictFolder('GFX\Photos\Male\');
  GFXLoader_RefreshVFSFolderList;
  GFXLoader_SetCurrentSelection(theartist.MemberPhoto);
  form4.showmodal;
  if form4.modalresult = mrOk then
  begin
    //image1.picture.loadfromfile(globalphoto);
    getimagefromdatabase(selectedfullname, Image1.Picture);
    theartist.MemberPhoto := selectedfilename;
  end;

end;

procedure TEditCharForm.voiceskilChange(Sender: TObject);
begin
  voiceval.Caption := IntToStr(voiceskil.Position);
end;

procedure TEditCharForm.Button5Click(Sender: TObject);
begin
  theartist.MemberPhoto := '';
  Image1.Picture.Assign(nil);
end;

procedure TEditCharForm.btn1Click(Sender: TObject);
var data: widestring;
newimage: string;
oldimage: string;
photogender: string;
begin

  if theartist.Gender = 'male' then
    photogender := 'Male'
  else
    photogender := 'Female';

    oldimage := gamepath+'\Data\GFX\Photos\'+photogender+'\'+theartist.memberphoto;
    newimage := changefileext(theartist.MemberPhoto,'')+'_256';
Debug('New image name: '+oldimage);
ResizeImage(oldimage, data, newimage,false, gamepath+'\Data\GFX\Photos\'+photogender);
theartist.MemberPhoto := data;
CheckImage(theartist.MemberPhoto, Image1);
end;

end.

