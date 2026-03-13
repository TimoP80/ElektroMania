unit Game_CreateChar;

interface

uses
  Winapi.Windows,
spdialogs,  Engine_SCenerator, MusicStores,
  predefinedlivesets, GamePlayerEmail,
  Winapi.Messages,
  SceneGroups,
  Engine_SQLiteFunctions, MusicSceneDB,
  PlayerDiary,
  artistpool_predefined,
  System.DateUtils,
  Engine_GameWorldSimulator,
  System.SysUtils,
  PredefinedReleases,
  countries,
  predefined_songs,
  RecordLabels, GameEngineConfig,
  namegenerator,
  game_msgdialog,
  Game_WaitScreen,
  System.Variants,
  ArtistRoles,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  SkinCtrls,
  Vcl.StdCtrls,
  Vcl.Mask,
  Xml.xmldom,
  SkinBoxCtrls, Xml.XMLIntf,  Xml.XMLDoc,
  SkinExCtrls, spSkinShellCtrls, Xml.Win.msxmldom;

type
  TForm22 = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    playerfn: TspSkinEdit;
    spSkinStdLabel2: TspSkinStdLabel;
    playerln: TspSkinEdit;
    spSkinButton1: TspSkinButton;
    spSkinXFormButton1: TspSkinXFormButton;
    spSkinStdLabel3: TspSkinStdLabel;
    playerhnd: TspSkinEdit;
    spSkinStdLabel4: TspSkinStdLabel;
    playercountry: TspSkinComboBox;
    spSkinStdLabel5: TspSkinStdLabel;
    playercity: TspSkinComboBox;
    spSkinStdLabel6: TspSkinStdLabel;
    gender: TspSkinComboBox;
    spSkinGroupBox1: TspSkinGroupBox;
    spSkinStdLabel7: TspSkinStdLabel;
    mixing: TspSkinGauge;
    spSkinButton2: TspSkinButton;
    spSkinButton3: TspSkinButton;
    spSkinStdLabel8: TspSkinStdLabel;
    turntables: TspSkinGauge;
    spSkinButton4: TspSkinButton;
    spSkinButton5: TspSkinButton;
    spSkinStdLabel9: TspSkinStdLabel;
    stagepres: TspSkinGauge;
    spSkinButton6: TspSkinButton;
    spSkinButton7: TspSkinButton;
    spSkinStdLabel10: TspSkinStdLabel;
    playing: TspSkinGauge;
    spSkinButton8: TspSkinButton;
    spSkinButton9: TspSkinButton;
    spSkinStdLabel11: TspSkinStdLabel;
    composing: TspSkinGauge;
    spSkinButton11: TspSkinButton;
    spSkinButton10: TspSkinButton;
    spSkinStdLabel12: TspSkinStdLabel;
    hwskil: TspSkinGauge;
    spSkinButton12: TspSkinButton;
    spSkinButton13: TspSkinButton;
    spSkinStdLabel13: TspSkinStdLabel;
    softwareskil: TspSkinGauge;
    spSkinButton14: TspSkinButton;
    spSkinButton15: TspSkinButton;
    spSkinStdLabel14: TspSkinStdLabel;
    businesskil: TspSkinGauge;
    spSkinButton16: TspSkinButton;
    spSkinButton17: TspSkinButton;
    spSkinStdLabel15: TspSkinStdLabel;
    skillpointsdisp: TspSkinLabel;
    spSkinStdLabel16: TspSkinStdLabel;
    vocalskil: TspSkinGauge;
    spSkinButton18: TspSkinButton;
    spSkinButton19: TspSkinButton;
    spSkinStdLabel17: TspSkinStdLabel;
    Playerbandname: TspSkinEdit;
    spSkinGroupBox2: TspSkinGroupBox;
    thehelptext: TspSkinTextLabel;
    spSkinLabel1: TspSkinLabel;
    spSkinLabel2: TspSkinLabel;
    spSkinLabel3: TspSkinLabel;
    spSkinLabel4: TspSkinLabel;
    spSkinLabel5: TspSkinLabel;
    spSkinLabel6: TspSkinLabel;
    spSkinLabel7: TspSkinLabel;
    spSkinLabel8: TspSkinLabel;
    spSkinLabel9: TspSkinLabel;
    spSkinStdLabel18: TspSkinStdLabel;
    spSkinStdLabel19: TspSkinStdLabel;
    primaryRole: TspSkinComboBox;
    secondaryRole: TspSkinComboBox;
    spSkinGroupBox3: TspSkinGroupBox;
    primroledesc: TspSkinTextLabel;
    spSkinGroupBox4: TspSkinGroupBox;
    secroledesc: TspSkinTextLabel;
    spSkinGroupBox5: TspSkinGroupBox;
    spSkinStdLabel20: TspSkinStdLabel;
    bandmaingenre: TspSkinComboBox;
    subgenreisfixed: TspSkinCheckRadioBox;
    spSkinStdLabel21: TspSkinStdLabel;
    bandsubgenre: TspSkinComboBox;
    spSkinStdLabel22: TspSkinStdLabel;
    birthyear: TspSkinEdit;
    genname: TspSkinButton;
    spSkinButton20: TspSkinButton;
    spSkinButton21: TspSkinButton;
    CharacterSaveLoad: TXMLDocument;
    SaveDialog1: TspSkinSaveDialog;
    spSkinSelectValueDialog1: TspSkinSelectValueDialog;
    spSkinGroupBox6: TspSkinGroupBox;
    startyearchooser: TspSkinComboBox;
    birthdate: TspSkinEdit;
    spSkinButton22: TspSkinButton;
    spSkinStdLabel24: TspSkinStdLabel;
    email: TspSkinEdit;
    procedure spSkinXFormButton1Click(Sender: TObject);
    procedure playercountryClick(Sender: TObject);
    procedure spSkinButton2Click(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
    procedure spSkinButton4Click(Sender: TObject);
    procedure spSkinButton5Click(Sender: TObject);
    procedure spSkinButton6Click(Sender: TObject);
    procedure spSkinButton7Click(Sender: TObject);
    procedure spSkinButton8Click(Sender: TObject);
    procedure spSkinButton9Click(Sender: TObject);
    procedure spSkinButton10Click(Sender: TObject);
    procedure spSkinButton11Click(Sender: TObject);
    procedure spSkinButton13Click(Sender: TObject);
    procedure spSkinButton12Click(Sender: TObject);
    procedure spSkinButton15Click(Sender: TObject);
    procedure spSkinButton14Click(Sender: TObject);
    procedure spSkinButton17Click(Sender: TObject);
    procedure spSkinButton16Click(Sender: TObject);
    procedure spSkinButton19Click(Sender: TObject);
    procedure spSkinButton18Click(Sender: TObject);
    procedure playerfnMouseEnter(Sender: TObject);
    procedure playerfnMouseLeave(Sender: TObject);
    procedure playerlnMouseEnter(Sender: TObject);
    procedure playerlnMouseLeave(Sender: TObject);
    procedure playerhndMouseEnter(Sender: TObject);
    procedure playercountryMouseEnter(Sender: TObject);
    procedure playercityMouseEnter(Sender: TObject);
    procedure genderMouseEnter(Sender: TObject);
    procedure PlayerbandnameMouseEnter(Sender: TObject);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: integer);
    procedure spSkinButton2MouseEnter(Sender: TObject);
    procedure spSkinButton3MouseEnter(Sender: TObject);
    procedure mixingMouseEnter(Sender: TObject);
    procedure spSkinGroupBox1MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure spSkinButton4MouseEnter(Sender: TObject);
    procedure spSkinButton5MouseEnter(Sender: TObject);
    procedure turntablesMouseEnter(Sender: TObject);
    procedure spSkinLabel1MouseEnter(Sender: TObject);
    procedure spSkinLabel2MouseEnter(Sender: TObject);
    procedure spSkinLabel4MouseEnter(Sender: TObject);
    procedure spSkinLabel3MouseEnter(Sender: TObject);
    procedure spSkinLabel5MouseEnter(Sender: TObject);
    procedure spSkinLabel6MouseEnter(Sender: TObject);
    procedure spSkinLabel8MouseEnter(Sender: TObject);
    procedure spSkinLabel7MouseEnter(Sender: TObject);
    procedure spSkinLabel9MouseEnter(Sender: TObject);
    procedure stagepresMouseEnter(Sender: TObject);
    procedure playingMouseEnter(Sender: TObject);
    procedure composingMouseEnter(Sender: TObject);
    procedure hwskilMouseEnter(Sender: TObject);
    procedure softwareskilMouseEnter(Sender: TObject);
    procedure businesskilMouseEnter(Sender: TObject);
    procedure vocalskilMouseEnter(Sender: TObject);
    procedure spSkinButton6MouseEnter(Sender: TObject);
    procedure spSkinButton7MouseEnter(Sender: TObject);
    procedure spSkinButton8MouseEnter(Sender: TObject);
    procedure spSkinButton9MouseEnter(Sender: TObject);
    procedure spSkinButton10MouseEnter(Sender: TObject);
    procedure spSkinButton11MouseEnter(Sender: TObject);
    procedure spSkinButton13MouseEnter(Sender: TObject);
    procedure spSkinButton12MouseEnter(Sender: TObject);
    procedure spSkinButton15MouseEnter(Sender: TObject);
    procedure spSkinButton14MouseEnter(Sender: TObject);
    procedure spSkinButton17MouseEnter(Sender: TObject);
    procedure spSkinButton16MouseEnter(Sender: TObject);
    procedure spSkinButton19MouseEnter(Sender: TObject);
    procedure spSkinButton18MouseEnter(Sender: TObject);
    procedure primaryRoleClick(Sender: TObject);
    procedure secondaryRoleClick(Sender: TObject);
    procedure primaryRoleMouseEnter(Sender: TObject);
    procedure secondaryRoleMouseEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure primaryRoleChange(Sender: TObject);
    procedure secondaryRoleChange(Sender: TObject);
    procedure bandmaingenreMouseEnter(Sender: TObject);
    procedure subgenreisfixedMouseEnter(Sender: TObject);
    procedure bandsubgenreMouseEnter(Sender: TObject);
    procedure subgenreisfixedClick(Sender: TObject);
    procedure bandmaingenreClick(Sender: TObject);
    procedure spSkinButton1Click(Sender: TObject);
    procedure birthyearMouseEnter(Sender: TObject);
    procedure genderClick(Sender: TObject);
    procedure gennameClick(Sender: TObject);
    procedure spSkinButton20Click(Sender: TObject);
    procedure spSkinButton21Click(Sender: TObject);
    procedure startyearchooserClick(Sender: TObject);
    procedure spSkinButton22Click(Sender: TObject);
    procedure emailMouseEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure InitializeWorld;
  end;

var
  Form22:           TForm22;
  therecordlabel:   IXMLRecordLabelType;
  yeardescriptionset: boolean;
  newrel: IXMLReleaseType;
  theband:          IXMLBandType;
  SkillPointsTotal: integer;
  primarybonusapplied: boolean;
  secondarybonusapplied: boolean;
  SkillPointsLeft:  integer;

procedure CharCreator_UpdateCities;
procedure CharCreator_UpdateCountries;
procedure UpdateSkillPoints;
procedure UpdateRoles;
procedure CC_UpdateGenres;

implementation

uses
  gamestructures,
  Game_GameScreenMain, // dataeditor,
  mainform,
  Genres,
  SplashScreen,
  MassImportSongNames, infoprev, Math, ProgressBar, ReleaseSchedules, XMLDataManager, FormFactory;

{$R *.dfm}

procedure UpdateSubGenres(main: integer);
var
  T: integer;
  CreateCharForm: TForm22;
begin
  CreateCharForm := GetFormInstance(TForm22) as TForm22;
  CreateCharForm.bandsubgenre.items.Clear;
  for t := 0 to GenreData.Genre[main].Count - 1 do
  begin
    CreateCharForm.bandsubgenre.items.add(GenreData.Genre[main].Subgenre[t].Name);
  end;

end;

procedure CC_UpdateGenres;
var
  T: integer;
  CreateCharForm: TForm22;
begin
  CreateCharForm := GetFormInstance(TForm22) as TForm22;
  CreateCharForm.bandmaingenre.items.Clear;
  for t := 0 to GenreData.Count - 1 do
  begin
    CreateCharForm.bandmaingenre.items.add(GenreData.Genre[t].Name);
  end;

end;

procedure UpdateSkillPoints;
begin
  (GetFormInstance(TForm22) as TForm22).skillpointsdisp.Caption := IntToStr(skillpointsleft);
end;

procedure SetYearHelpTextReplaceParam(param: string; Value: string; id: string);
var
  CreateCharForm: TForm22;
begin
  CreateCharForm := GetFormInstance(TForm22) as TForm22;
  CreateCharForm.thehelptext.Lines.Text := GetStaticTextString(yeardescriptions, id);
  CreateCharForm.thehelptext.Lines.Text :=
    StringReplace(CreateCharForm.thehelptext.Lines.Text, '%' + param + '%',
    Value, [rfReplaceAll]);
  yeardescriptionset := True;
end;

procedure SetYearHelpText(id: string);
var
  descr: string;
begin
  descr := GetStaticTextString(yeardescriptions, id);
  if descr = '' then
    descr := 'No detailed description found for this year.';

  (GetFormInstance(TForm22) as TForm22).thehelptext.Lines.Text := descr;
  yeardescriptionset := True;
end;


procedure SetHelpTextReplaceParam(param: string; Value: string; id: string);
var
  CreateCharForm: TForm22;
begin
  CreateCharForm := GetFormInstance(TForm22) as TForm22;
  CreateCharForm.thehelptext.Lines.Text := GetStaticTextString(gamehelptext, id);
  CreateCharForm.thehelptext.Lines.Text :=
    StringReplace(CreateCharForm.thehelptext.Lines.Text, '%' + param + '%',
    Value, [rfReplaceAll]);
  yeardescriptionset := False;

end;

procedure SetHelpText(id: string);
var
  CreateCharForm: TForm22;
begin
  CreateCharForm := GetFormInstance(TForm22) as TForm22;
  CreateCharForm.thehelptext.Lines.Text := GetStaticTextString(gamehelptext, id);
  yeardescriptionset := False;
end;

procedure ClearHelpText;
var
  CreateCharForm: TForm22;
begin
  CreateCharForm := GetFormInstance(TForm22) as TForm22;
  CreateCharForm.thehelptext.Lines.Text := '';
end;


procedure CharCreator_UpdateCities;
var
  t: integer;
begin
  (GetFormInstance(TForm22) as TForm22).playercity.Items.Clear;
  for t := 0 to country.country[(GetFormInstance(TForm22) as TForm22).playercountry.ItemIndex].Count - 1 do
  begin
    if country.country[(GetFormInstance(TForm22) as TForm22).playercountry.ItemIndex].Has_states = 1 then
      (GetFormInstance(TForm22) as TForm22).playercity.Items.Add(
        country.country[(GetFormInstance(TForm22) as TForm22).playercountry.ItemIndex].City[t].Text +
        ', ' + country.country[(GetFormInstance(TForm22) as TForm22).playercountry.ItemIndex].City[t].State)
    else

      (GetFormInstance(TForm22) as TForm22).playercity.Items.Add(
        country.country[(GetFormInstance(TForm22) as TForm22).playercountry.ItemIndex].City[t].Text);
  end;

end;

procedure CharCreator_UpdateCountries;
var
  t: integer;
begin
  (GetFormInstance(TForm22) as TForm22).playercountry.Items.Clear;
  for t := 0 to country.Count - 1 do
    (GetFormInstance(TForm22) as TForm22).playercountry.Items.add(country.Country[t].Name);

end;


procedure TForm22.spSkinXFormButton1Click(Sender: TObject);
begin
  modalresult := mrCancel;
end;

procedure TForm22.playercountryClick(Sender: TObject);
begin
  if playercountry.ItemIndex <> -1 then
    CharCreator_UpdateCities;
end;

procedure TForm22.spSkinButton2Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if mixing.Value <= mixing.MaxValue then
      if mixing.Value = mixing.MaxValue then
        mixing.Value := mixing.MaxValue
      else

      begin
        SkillPointsLeft := skillpointsleft - 5;
        mixing.Value := mixing.Value + 5;
      end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton3Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin

    if mixing.Value > 0 then
      SkillPointsLeft := skillpointsleft + 5;
    mixing.Value := mixing.Value - 5;
  end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton4Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if turntables.Value <= turntables.MaxValue then
    begin
      if turntables.Value = turntables.MaxValue then
      begin
        turntables.Value := turntables.MaxValue;
      end
      else
      begin
        SkillPointsLeft  := skillpointsleft - 5;
        turntables.Value := turntables.Value + 5;
      end;

    end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton5Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin
    if turntables.Value > 0 then
      SkillPointsLeft := skillpointsleft + 5;

    turntables.Value := turntables.Value - 5;
  end;
  updateskillpoints;
end;

procedure TForm22.spSkinButton6Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if stagepres.Value <= stagepres.MaxValue then
    begin

      if stagepres.Value = stagepres.MaxValue then
        stagepres.Value := stagepres.MaxValue
      else
      begin
        SkillPointsLeft := skillpointsleft - 5;
        stagepres.Value := stagepres.Value + 5;
      end;

    end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton7Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin
    if stagepres.Value > 0 then
      SkillPointsLeft := skillpointsleft + 5;
    stagepres.Value := stagepres.Value - 5;
  end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton8Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if playing.Value <= playing.MaxValue then
    begin
      if playing.Value = playing.MaxValue then
        playing.Value := playing.MaxValue
      else
      begin
        SkillPointsLeft := skillpointsleft - 5;
        playing.Value := playing.Value + 5;
      end;

    end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton9Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin
    if playing.Value > 0 then
      SkillPointsLeft := skillpointsleft + 5;
    playing.Value := playing.Value - 5;
  end;

  updateskillpoints;
end;

procedure TForm22.spSkinButton10Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if composing.Value <= composing.MaxValue then
    begin
      if composing.Value = composing.MaxValue then
        composing.Value := composing.MaxValue
      else
      begin
        composing.Value := composing.Value + 5;
        SkillPointsLeft := skillpointsleft - 5;
      end;

    end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton11Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin
    if composing.Value > 0 then
      composing.Value := composing.Value - 5;
    SkillPointsLeft := skillpointsleft + 5;
  end;
  updateskillpoints;
end;

procedure TForm22.spSkinButton13Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if hwskil.Value <= hwskil.MaxValue then
    begin
      if hwskil.Value = hwskil.MaxValue then
        hwskil.Value := hwskil.MaxValue
      else
      begin
        SkillPointsLeft := skillpointsleft - 5;
        hwskil.Value := hwskil.Value + 5;
      end;
    end;

  updateskillpoints;
end;

procedure TForm22.spSkinButton12Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin
    if hwskil.Value > 0 then
      SkillPointsLeft := skillpointsleft + 5;
    hwskil.Value := hwskil.Value - 5;
  end;
  updateskillpoints;
end;

procedure TForm22.spSkinButton15Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if softwareskil.Value <= softwareskil.MaxValue then
    begin
      if softwareskil.Value = softwareskil.MaxValue then
        softwareskil.Value := softwareskil.MaxValue
      else
      begin
        SkillPointsLeft := skillpointsleft - 5;
        softwareskil.Value := softwareskil.Value + 5;
      end;

    end;
  updateskillpoints;
end;

procedure TForm22.spSkinButton14Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin
    if softwareskil.Value > 0 then
      SkillPointsLeft := skillpointsleft + 5;
    softwareskil.Value := softwareskil.Value - 5;
  end;
  updateskillpoints;
end;

procedure TForm22.spSkinButton17Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if businesskil.Value <= businesskil.MaxValue then
    begin
      if businesskil.Value = businesskil.MaxValue then
        businesskil.Value := businesskil.MaxValue
      else
      begin
        SkillPointsLeft := skillpointsleft - 5;
        businesskil.Value := businesskil.Value + 5;
      end;
    end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton16Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin
    if businesskil.Value > 0 then
      SkillPointsLeft := skillpointsleft + 5;
    businesskil.Value := businesskil.Value - 5;
  end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton19Click(Sender: TObject);
begin
  if skillpointsleft > 0 then
    if vocalskil.Value <= vocalskil.MaxValue then
    begin
      if vocalskil.Value = vocalskil.MaxValue then
        vocalskil.Value := vocalskil.MaxValue
      else
      begin
        vocalskil.Value := vocalskil.Value + 5;
        SkillPointsLeft := skillpointsleft - 5;
      end;

    end;
  updateskillpoints;

end;

procedure TForm22.spSkinButton18Click(Sender: TObject);
begin
  if skillpointsleft < skillpointstotal then
  begin
    if vocalskil.Value > 0 then
      SkillPointsLeft := skillpointsleft + 5;
    vocalskil.Value := vocalskil.Value - 5;
  end;
  updateskillpoints;

end;

procedure TForm22.playerfnMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_FIRSTNAME');
end;

procedure TForm22.playerfnMouseLeave(Sender: TObject);
begin
  ClearHelpText;

end;

procedure TForm22.playerlnMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_LASTNAME');
end;

procedure TForm22.playerlnMouseLeave(Sender: TObject);
begin
  clearhelptext;
end;

procedure TForm22.playerhndMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_HANDLE');
end;

procedure TForm22.playercountryMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_COUNTRY');

end;

procedure TForm22.playercityMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_CITY');

end;

procedure TForm22.genderMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_GENDER');
end;

procedure TForm22.PlayerbandnameMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_BAND_NAME');
end;

procedure TForm22.FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: integer);
begin
  if yeardescriptionset = False then
    ClearHelpText;
end;

procedure TForm22.spSkinButton2MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'mixing', 'HELP_TEXT_SKILLBUTTON_ADD');
end;

procedure TForm22.spSkinButton3MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'mixing', 'HELP_TEXT_SKILLBUTTON_REMOVE');
end;

procedure TForm22.mixingMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'mixing', 'HELP_TEXT_GENERIC_SKILLNAME');
end;

procedure TForm22.spSkinGroupBox1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  ClearHelpText;

end;

procedure TForm22.spSkinButton4MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'turntables', 'HELP_TEXT_SKILLBUTTON_ADD');

end;

procedure TForm22.spSkinButton5MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'turntables', 'HELP_TEXT_SKILLBUTTON_REMOVE');

end;

procedure TForm22.turntablesMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'turntables', 'HELP_TEXT_GENERIC_SKILLNAME');

end;

procedure TForm22.spSkinLabel1MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_MIXING');
end;

procedure TForm22.spSkinLabel2MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_TURNTABLES');
end;

procedure TForm22.spSkinLabel4MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_STAGEPRESENCE');
end;

procedure TForm22.spSkinLabel3MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_PLAYING');
end;

procedure TForm22.spSkinLabel5MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_COMPOSING');
end;

procedure TForm22.spSkinLabel6MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_HARDWARE');
end;

procedure TForm22.spSkinLabel8MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_SOFTWARE');
end;

procedure TForm22.spSkinLabel7MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_BUSINESS');
end;

procedure TForm22.spSkinLabel9MouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SKILL_VOICE');
end;

procedure TForm22.stagepresMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'stage presence', 'HELP_TEXT_GENERIC_SKILLNAME');

end;

procedure TForm22.playingMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'live performance', 'HELP_TEXT_GENERIC_SKILLNAME');

end;

procedure TForm22.composingMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'composing', 'HELP_TEXT_GENERIC_SKILLNAME');

end;

procedure TForm22.hwskilMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'hardware', 'HELP_TEXT_GENERIC_SKILLNAME');

end;

procedure TForm22.softwareskilMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'software', 'HELP_TEXT_GENERIC_SKILLNAME');
end;

procedure TForm22.businesskilMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'business', 'HELP_TEXT_GENERIC_SKILLNAME');

end;

procedure TForm22.vocalskilMouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'voice', 'HELP_TEXT_GENERIC_SKILLNAME');

end;

procedure TForm22.spSkinButton6MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'stage presence', 'HELP_TEXT_SKILLBUTTON_ADD');
end;

procedure TForm22.spSkinButton7MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'stage presence', 'HELP_TEXT_SKILLBUTTON_REMOVE');
end;

procedure TForm22.spSkinButton8MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'playing', 'HELP_TEXT_SKILLBUTTON_ADD');

end;

procedure TForm22.spSkinButton9MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'playing', 'HELP_TEXT_SKILLBUTTON_REMOVE');

end;

procedure TForm22.spSkinButton10MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'composing', 'HELP_TEXT_SKILLBUTTON_ADD');
end;

procedure TForm22.spSkinButton11MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'composing', 'HELP_TEXT_SKILLBUTTON_REMOVE');
end;

procedure TForm22.spSkinButton13MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'hardware', 'HELP_TEXT_SKILLBUTTON_ADD');
end;

procedure TForm22.spSkinButton12MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'hardware', 'HELP_TEXT_SKILLBUTTON_REMOVE');
end;

procedure TForm22.spSkinButton15MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'software', 'HELP_TEXT_SKILLBUTTON_ADD');
end;

procedure TForm22.spSkinButton14MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'software', 'HELP_TEXT_SKILLBUTTON_REMOVE');
end;

procedure TForm22.spSkinButton17MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'business', 'HELP_TEXT_SKILLBUTTON_ADD');
end;

procedure TForm22.spSkinButton16MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'business', 'HELP_TEXT_SKILLBUTTON_REMOVE');
end;

procedure TForm22.spSkinButton19MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'vocal', 'HELP_TEXT_SKILLBUTTON_ADD');
end;

procedure TForm22.spSkinButton18MouseEnter(Sender: TObject);
begin
  SetHelpTextReplaceParam('SKILL', 'vocal', 'HELP_TEXT_SKILLBUTTON_REMOVE');
end;

procedure UpdateRoles;
var
  t: integer;
begin
  (GetFormInstance(TForm22) as TForm22).primaryRole.items.Clear;
  (GetFormInstance(TForm22) as TForm22).secondaryRole.items.Clear;
  for t := 0 to Artist_Roles.Count - 1 do
  begin
    (GetFormInstance(TForm22) as TForm22).primaryRole.items.Add(artist_roles.Role[t].Name);
    (GetFormInstance(TForm22) as TForm22).secondaryRole.items.Add(artist_roles.Role[t].Name);
  end;

end;

procedure ClearGauges;
var
  t: integer;
begin
  for t := 0 to (GetFormInstance(TForm22) as TForm22).ComponentCount - 1 do
  begin
    if ((GetFormInstance(TForm22) as TForm22).Components[t] is TspSkinGauge) then
    begin
      TspSkinGauge((GetFormInstance(TForm22) as TForm22).Components[t]).Value := 0;
    end;

  end;
  skillpointsleft := skillpointstotal;

  updateskillpoints;
end;


procedure ApplyBonuses(role: integer);
var
  therole: IXMLRoleType;
var
  t: integer;
begin
  therole := Artist_Roles.Role[role];
  if therole.SkillBonuses.Count = 0 then
    exit;




  for t := 0 to therole.SkillBonuses.Count - 1 do
  begin
    if therole.SkillBonuses.Bonus[t].Operation = 'add' then
    begin
      if therole.SkillBonuses.Bonus[t].Skill = 'Mixing' then
        (GetFormInstance(TForm22) as TForm22).mixing.Value :=
          (GetFormInstance(TForm22) as TForm22).mixing.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Turntables' then
        (GetFormInstance(TForm22) as TForm22).turntables.Value :=
          (GetFormInstance(TForm22) as TForm22).turntables.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Composing' then
        (GetFormInstance(TForm22) as TForm22).composing.Value :=
          (GetFormInstance(TForm22) as TForm22).composing.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Hardware' then
        (GetFormInstance(TForm22) as TForm22).hwskil.Value :=
          (GetFormInstance(TForm22) as TForm22).hwskil.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Software' then
        (GetFormInstance(TForm22) as TForm22).softwareskil.Value :=
          (GetFormInstance(TForm22) as TForm22).softwareskil.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Stage Presence' then
        (GetFormInstance(TForm22) as TForm22).stagepres.Value :=
          (GetFormInstance(TForm22) as TForm22).stagepres.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Vocals' then
        (GetFormInstance(TForm22) as TForm22).vocalskil.Value :=
          (GetFormInstance(TForm22) as TForm22).vocalskil.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Business' then
        (GetFormInstance(TForm22) as TForm22).businesskil.Value :=
          (GetFormInstance(TForm22) as TForm22).businesskil.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Playing' then
        (GetFormInstance(TForm22) as TForm22).playing.Value :=
          (GetFormInstance(TForm22) as TForm22).playing.Value + StrToInt(therole.SkillBonuses.Bonus[t].Text);
    end;
    if therole.SkillBonuses.Bonus[t].Operation = 'sub' then
    begin
      if therole.SkillBonuses.Bonus[t].Skill = 'Mixing' then
        (GetFormInstance(TForm22) as TForm22).mixing.Value :=
          (GetFormInstance(TForm22) as TForm22).mixing.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Turntables' then
        (GetFormInstance(TForm22) as TForm22).turntables.Value :=
          (GetFormInstance(TForm22) as TForm22).turntables.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Composing' then
        (GetFormInstance(TForm22) as TForm22).composing.Value :=
          (GetFormInstance(TForm22) as TForm22).composing.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Hardware' then
        (GetFormInstance(TForm22) as TForm22).hwskil.Value :=
          (GetFormInstance(TForm22) as TForm22).hwskil.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Software' then
        (GetFormInstance(TForm22) as TForm22).softwareskil.Value :=
          (GetFormInstance(TForm22) as TForm22).softwareskil.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Stage Presence' then
        (GetFormInstance(TForm22) as TForm22).stagepres.Value :=
          (GetFormInstance(TForm22) as TForm22).stagepres.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Vocals' then
        (GetFormInstance(TForm22) as TForm22).vocalskil.Value :=
          (GetFormInstance(TForm22) as TForm22).vocalskil.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Business' then
        (GetFormInstance(TForm22) as TForm22).businesskil.Value :=
          (GetFormInstance(TForm22) as TForm22).businesskil.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text)
      else
      if therole.SkillBonuses.Bonus[t].Skill = 'Playing' then
        (GetFormInstance(TForm22) as TForm22).playing.Value :=
          (GetFormInstance(TForm22) as TForm22).playing.Value - StrToInt(therole.SkillBonuses.Bonus[t].Text);
    end;
  end;

end;

function ListBonuses(role: integer): string;
var
  therole: IXMLRoleType;
var
  t: integer;
begin
  Result  := 'Bonuses: ' + #13#10#13#10;
  therole := Artist_Roles.Role[role];
  if therole.SkillBonuses.Count = 0 then
    Result := 'No bonuses for this role.';
  for t := 0 to therole.SkillBonuses.Count - 1 do
  begin
    if therole.SkillBonuses.Bonus[t].Operation = 'add' then
      Result := Result + '+' + therole.SkillBonuses.Bonus[t].Text +
        ' ' + therole.SkillBonuses.Bonus[t].Skill
    else
    if therole.SkillBonuses.Bonus[t].Operation = 'sub' then
      Result := Result + '-' + therole.SkillBonuses.Bonus[t].Text +
        ' ' + therole.SkillBonuses.Bonus[t].Skill;
    if t < therole.skillbonuses.Count - 1 then
      Result := Result + #13#10;
  end;

end;


procedure TForm22.primaryRoleClick(Sender: TObject);
begin

  primroledesc.Lines.Text :=
    GetStaticTextString(gamehelptext,
    Artist_Roles.Role[primaryrole.ItemIndex].Description) + #13#10#13#10 +
    ListBonuses(primaryrole.ItemIndex);
  if primarybonusapplied = False then
  begin
    ClearGauges;
    ApplyBonuses(primaryrole.ItemIndex);
    primarybonusapplied := True;
  end;

end;

procedure TForm22.secondaryRoleClick(Sender: TObject);
begin
  secroledesc.Lines.Text := GetStaticTextString(gamehelptext,
    Artist_Roles.Role[secondaryrole.ItemIndex].Description) +
    #13#10#13#10 + ListBonuses(secondaryrole.ItemIndex);
  if secondarybonusapplied = False then
  begin
    ApplyBonuses(secondaryrole.ItemIndex);
    secondarybonusapplied := True;
  end;

end;

procedure TForm22.primaryRoleMouseEnter(Sender: TObject);
begin
  SetHelpText('HELP_TEXT_PRIMARYROLE');
end;

procedure TForm22.secondaryRoleMouseEnter(Sender: TObject);
begin
  SetHelpText('HELP_TEXT_SECONDARYROLE');
end;

procedure TForm22.FormCreate(Sender: TObject);
begin
  primarybonusapplied := False;
  secondarybonusapplied := False;
end;

procedure TForm22.primaryRoleChange(Sender: TObject);
begin
  primarybonusapplied := False;
end;

procedure TForm22.secondaryRoleChange(Sender: TObject);
begin
  secondarybonusapplied := False;
end;

procedure TForm22.bandmaingenreMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_BANDMAINGENRE');
end;

procedure TForm22.subgenreisfixedMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_FIXSUBGENRE');

end;

procedure TForm22.bandsubgenreMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_BANDSUBGENRE');
end;

procedure TForm22.subgenreisfixedClick(Sender: TObject);
begin
  bandsubgenre.Enabled := subgenreisfixed.Checked;
end;

procedure TForm22.bandmaingenreClick(Sender: TObject);
begin
  UpdateSubGenres(bandmaingenre.ItemIndex);
end;

procedure TForm22.InitializeWorld;
var
  importedband: IXMLBandType;
  newcontract: IXMLContractType;
  importedrecordlabel: IXMLRecordLabelType;
  x, y, i, j: integer;
  iterations: integer;
  therelease, newrelease: IXMLReleaseType;
  num, choose: integer;
  stocked: boolean;
  numdays: integer;
  msgtext: string;
  msgtitle: string;
  newcountrydata: IXMLCountryDataType;
  importedalias: IXMLAliasType;
  importedmember: IXMLArtistType;
  newdatatype: IXMLCountryDataType;
  newsalestype: IXMLSalesType;
  tehcontract: IXMLContractType;
  imported, msgstr: string;
  reldateref: TDateTime;
  curdate: TDateTime;
  daily, monthly, weekly: single;
  cdalbumprice, cdsingleprice: single;
  monthlyworldtotal, weeklyworldtotal, dailyworldtotal: integer;
  monthlyalbumsales, monthlysinglesales: single;
  worldpopulation: extended;
  addr: IXMLAddressType;
  f, d, artistind: integer;
  rating_overall, rating_songquality, rating_melody, rating_variation,
  rating_originality, rating_recordquality: integer;
  relartist: IXMLBandType;
  labelind, totalsales: integer;
  t, daytotal: integer;
  reldate: TDateTime;
  dateref: TDateTime;
  artisttogenrel: IXMLBandType;
  artistdiscog: artistpool_predefined.IXMLGeneratedReleaseType;
  labeltogenrel: IXMLRecordLabelType;
  labeldiscog: RecordLabels.IXMLGeneratedReleaseType;
 gamedatetemp: TDateTime;
  ignoredlabels: integer;
  daystocalc: integer;
  dailyalbumsales, dailysinglesales: single;
  twoweeksales, bandmembercut, artistcut, labelcut: single;
  weeklyalbumsales, weeklysinglesales: single;
begin

  InitReleasesDatabase;
  GameDebugLog := TStringList.Create;
  GenerateReleasesDatabase;
  EM_Splash.Show;
  em_splash.SetWaitSplash;
  pattern := 'WorldInit';
  em_splash.DisplayNewWorldInitSplash;
  gamerecordlabels := NewPredefRecordLabels;
  gamereleases := NewReleaseDB;
  gamesongs := NewPreDefSongs;
  gameplayerdiary := NewPlayerDiaryDB;
  gameplayermail := NewPlayerMessageDB;
  gamescenegroups := NewReleaseGroupDB;
  gamescenereleases := NewMusicSceneDB;
  gamemusicshops := NewMusicStoresDB;
  gamelivesets := newlivesetdb;
  gamerecordlabels := GetPredefRecordlabels(XMLManager.GameRecordLabelsXML);
  gamereleases := GetReleaseDB(XMLManager.GameReleasesXML);
  gamesongs := GetPreDefSongs(XMLManager.GameSongsXML);
  gameplayerdiary := GetPlayerDiaryDB(XMLManager.GamePlayerDiaryXML);
  gameplayermail := GetPlayerMessageDB(XMLManager.GamePlayerEmailXML);
  gamemusicshops := GetMusicStoresDB(XMLManager.GameMusicShopsXML);
  gamescenegroups := GetReleaseGroupDB(XMLManager.GameSceneGroupsXML);
  gamescenereleases := GetMusicSceneDB(XMLManager.GameSceneReleasesXML);
  gamelivesets := GetLiveSetDB(XMLManager.GameLivesetsXML);
  gamesongs.Clear;
  gamereleases.Clear;
  gamerecordlabels.Clear;
  imported := '';
  dateref  := simstartdate;
  // also store game date to a temp var
  gamedatetemp := game_date;
  //for i:=0 to rel
  EM_Splash.statspanel.Visible := True;
  EM_Splash.Timer2.Enabled := True;
  ignoredlabels := 0;
  for i := 0 to PreDefRecordLabels.Count - 1 do
  begin
    if strtodate(PreDefRecordLabels.RecordLabel[i].FoundedDate) <= dateref then
    begin
      em_splash.UpdateCaption('Initializing game world data - Record Labels - added ' +
        IntToStr(gamerecordlabels.Count) + ' labels so far');

      // import call here
      // import only active labels

      if (predefrecordlabels.RecordLabel[i].LabelActive = True) and
        (predefrecordlabels.RecordLabel[i].ReleasesMainGenre <> '') and
        (predefrecordlabels.RecordLabel[i].ReleasesSubGenre <> '') then
      begin
        ImportNewLabel(predefrecordlabels.RecordLabel[i], gamerecordlabels,
          datetostr(dateref));

      end else
      begin
        debug(predefrecordlabels.RecordLabel[i].Name + ' ignored!');
        Inc(ignoredlabels);
      end;

    end;
  end;
  debug('Indexing record labels..');
  BuildRecordLabelIndexMap(gamerecordlabels);

  debug('Ignored ' + IntToStr(ignoredlabels) + ' labels from predefined pool.');


  debug('Importing scene groups');
  for I := 0 to predefscenegroups.Count - 1 do
  begin
    importscenegroup(predefscenegroups.SceneGroup[i], gamescenegroups);
  end;
  debug('done!');
  form24.UpdateCaption('Initializing game world data - Music shops');
  form24.SetMax(musicshopdata.Count);
  for i := 0 to musicshopdata.Count - 1 do
  begin
    if strtodate(musicshopdata.Store[i].Established) <= dateref then
    begin
      em_splash.UpdateCaption('importing music shop : ' + musicshopdata.Store[i].Name);
      importmusicstore(musicshopdata.Store[i], gamemusicshops);
    end;

    Form24.UpdateProgress(i);
  end;
  pattern := 'WorldInit';
  em_splash.UpdateCaption('Initializing game world data - Artists');
  em_splash.DisplayNewWorldInitSplash;
  form24.SetMax(PreDefartists.Count);

  for i := 0 to predefartists.Count - 1 do
  begin
    if predefartists.Band[i].BandStartYear <= StartYear then
    begin
      em_splash.UpdateCaption('Initializing game world data - Artists - added ' +
        IntToStr(gameartists.Count) + ' so far');
      // insert sim func call here
      importartist(predefartists.Band[i], gameartists);
    end;
    form24.UpdateProgress(i);
  end;
  debug('update artist cache ... ');
  UpdateArtistCache(gameartists);
  debug(IntToStr(artistcache.Count) + ' artists cached.');
  em_splash.Timer1.Enabled := True;
  em_splash.outputlines.Visible := True;

  (*

  Massive optimization project for game startup!

  Build a list of things that occur
  and just execute those, instead of perkele vittu
  going through day at a time

  *)
  for i := 0 to thereleaseschedules.count-1 do
  begin
    for x:=0 to thereleaseschedules.Schedule[i].Count-1 do
    begin
      if thereleaseschedules.Schedule[i].GenRelease[x].IsTriggered=True then
      begin
        Debug('Init record label schedule for "'+thereleaseschedules.Schedule[i].Label_+'": Rel #'+inttostr(x+1));
        thereleaseschedules.Schedule[i].GenRelease[x].IsTriggered:=False;
      end;
    end;
  end;
  dateref := EncodeDate(1993, 1, 1);

  initializePregameEvents;
 // sqlite3_exec_fast(DB, 'BEGIN TRANSACTION');
  x:=0;
  BuildPreGameEvents(simstartdate);
  debug('PreGame events count: ' + IntToStr(PreGameEventCount));
  while (x <= PreGameEventCount - 1) do
  begin

    em_splash.UpdateCaption('Creating gameworld history - Current date: ' +
      datetostr(dateref) + ' Event '+inttostr(x+1)+'/'+inttostr(pregameeventcount));

    dateref := pregameevents[x].EventDate;
    game_date := dateref;
    debug('Processing date: ' + datetostr(dateref)+' '+inttostr(x)+'/'+inttostr(pregameeventcount));
    case pregameevents[x].Event_Type of
      PREGAME_EVENT_CHECKRADIOSHOWS:
      begin
      simulatemixesandlivesets(dateref);
      end;

      PREGAME_EVENT_CHECKRELEASES:
      begin
      SimulateNewReleases(datetostr(dateref));
      end;

      PREGAME_EVENT_ARTISTPREDEFRELEASE:
      begin
      artisttogenrel := gameartists.Band[pregameevents[x].event_index_data1];
      artistdiscog := artisttogenrel.PredefDiscoGraphy.GeneratedRelease[pregameevents[x].event_index_data2];
      newrelease := GeneratePredefinedRelease(artisttogenrel, artistdiscog, gamereleases, gameartists, gamesongs, gamerecordlabels);
      artisttogenrel.PredefDiscoGraphy.GeneratedRelease[pregameevents[x].event_index_data2].Triggered := True;
      newrelease.ReleaseStatus := 'Unreleased';
      UpdateReleaseCache(gamerecordlabels, gamereleases);


        debug('Creating scene release of ' + GetReleaseTitle(newrelease,
          gamerecordlabels, False) + ', Street date: ' + newrelease.ReleaseDate);
          newscenerel := CreateSceneRelease(newrelease, gamescenegroups,
            gamescenereleases, gamerecordlabels, strtodate(newrelease.ReleaseDate),
            gamesongs,'',false, '', gamereleases);


      end;

      PREGAME_EVENT_LABELPREDEFRELEASE:
      begin
      labeltogenrel := gamerecordlabels.RecordLabel[pregameevents[x].event_index_data1];
      labeldiscog := labeltogenrel.PredefDiscoGraphy.GeneratedRelease[pregameevents[x].event_index_data2];
      newrelease := LabelGeneratePredefinedRelease(labeldiscog, gamereleases, gameartists, gamesongs, gamerecordlabels);
      labeltogenrel.PredefDiscoGraphy.GeneratedRelease[pregameevents[x].event_index_data2].Triggered :=True;
      newrelease.ReleaseStatus := 'Unreleased';
      AddSingleReleaseAsTransaction(newrelease);
      UpdateReleaseCache(gamerecordlabels, gamereleases);

        debug('Creating scene release of ' + GetReleaseTitle(newrelease,
          gamerecordlabels, False) + ', Street date: ' + newrelease.ReleaseDate);
          newscenerel := CreateSceneRelease(newrelease, gamescenegroups,
            gamescenereleases, gamerecordlabels, strtodate(newrelease.ReleaseDate),
            gamesongs,'',false, '', gamereleases);

      end;
      PREGAME_EVENT_NEWLABEL:
      begin
      //debug('New label event -- not processed yet');
      SimulateNewLabels(datetostr(dateref));
      end;
      PREGAME_EVENT_CHECKSCHEDULES:
      begin
         CheckLabelSchedules(datetostr(dateref), true);
      end;

      PREGAME_EVENT_LABELDEFUNCT:
      begin
        simulatelabeldeactivation(datetostr(dateref));
      end;
      PREGAME_EVENT_PROCESSWORLDEVENTS:
      begin
       ProcessWorldEventVisibility(dateref);
      end;
    end;

    ProcessWorldEventVisibility(dateref);
   inc(x);
  end;

    debug('Simulating new releases at dateref: '+datetostr(dateref));
    SimulateNewReleases(datetostr(dateref));


//  sqlite3_exec_fast(DB, 'COMMIT');

(*  while dateref < simstartdate do
  begin


  debug('Processing date: '+datetostr(dateref));

   em_splash.UpdateCaption('Creating gameworld history - Current date: ' + datetostr(dateref)+' // Days remaining: '+IntToStr(DaysBetween(dateref,simstartdate)));
   CheckPredefinedReleases(datetostr(dateref));
   CheckRecordLabelPredefinedReleases(datetostr(dateref));
   SimulateNewReleases(datetostr(dateref));
   simulatelabeldeactivation(datetostr(dateref));
   ProcessWorldEventVisibility(dateref);
   dateref := incday(dateref, 1);
      //elapsedSeconds := (endTime64 - startTime64) / frequency64;
  // debug('Done. Time taken: '+format('%0.5f seconds',[elapsedseconds]));
  end; *)

  dateref := simstartdate;

//  sqlite3_exec_fast(DB, 'BEGIN TRANSACTION');

  while dateref < gamedatetemp do
  begin
    debug('SIMULATION PASS -- Processing date: ' + datetostr(dateref) +
      ' Game_date = ' + datetostr(game_date));
    em_splash.UpdateCaption('Simulating world - Current date: ' +
      datetostr(dateref) + ' // Days remaining: ' +
      IntToStr(DaysBetween(gamedatetemp, dateref)));
    debug('SimulateNewLabels()');
    simulatenewlabels(datetostr(dateref));

    debug('SimulateNewLabelArtists()');
    simulatenewlabelartists(datetostr(dateref));
    addnewartists(datetostr(dateref));

    debug('SimulateNewMusicShops()');
    simulatenewmusicshops(datetostr(dateref));


   // Disabled because of out of memory errors, finally traced them here
  //  debug('ProcesAIScriptSimulations()');
  //  ProcessAIScriptSimulations;


    debug('PerformSceneSimulation()');
    PerformSceneSimulation(dateref);

    debug('MakeRandomNews()');
    makerandomnews(dateref);

    debug('SimulateNewReleases()');
    SimulateNewReleases(datetostr(dateref));

    debug('SimulateLabelDeactivation()');
    simulatelabeldeactivation(datetostr(dateref));
    debug('CheckPredefinedReleases()');
    CheckPredefinedReleases(datetostr(dateref));
    CheckRecordLabelPredefinedReleases(datetostr(dateref));
    debug('ProcessWorldEventVisibility()');
    ProcessWorldEventVisibility(dateref);

    debug('CheckForDigitalReRelease()');
    CheckForDigitalReRelease(dateref);

    debug('CheckLabelSchedules()');
    CheckLabelSchedules(datetostr(game_date));
  // NO release sales pass to speed up the simulation
  //debug('ReleaseSalesPass()');
  //DoReleaseSalesPass(dateref);
  SimulateMixesAndLivesets(dateref);
    dateref := incday(dateref, 1);
    game_date := dateref;
    debug('Simulation pass -- Done');
  end;
  em_splash.Timer1.Enabled := False;
  //sqlite3_exec_fast(DB, 'COMMIT');

  em_splash.Hide;
  em_splash.outputlines.Visible := False;
  //displaygamemessage(imported, 'Imported record labels');
  em_splash.SetBootSplash;
  SwitchToRegularText;
  msgstr := StringReplace(msgstr, #10, #13#10, [rfReplaceAll]);
  EM_Splash.Timer2.Enabled := False;
  EM_Splash.statspanel.Visible := False;
  debug('Restored game date to ' + datetostr(gamedatetemp));
  game_date := gamedatetemp;

  // Add start of year artists
   addnewartists(datetostr(game_date));
  // Release start of year stuff
  SimulateNewReleases(datetostr(game_date));



  // Add player genre contact info for remix requests
  for i := 0 to gameartists.Count - 1 do
  begin
    if (gameartists.Band[i].BandMainGenre + ' / ' + gameartists.Band[i].BandSubGenre =
      playerband.BandMainGenre + ' / ' + playerband.BandSubGenre) then
    begin
      for x := 0 to gameartists.Band[i].Members.Count - 1 do
      begin
        addr := gameplayermail.AddressBookDB.Add;
        addr.Displayname := gameartists.Band[i].Members.Artist[x].FirstName +
          ' ' + gameartists.Band[i].Members.Artist[x].LastName;
        addr.EmailTarget := gameartists.Band[i].Members.Artist[x].Email;
        addr.PersonAttachedTo := gameartists.Band[i].Name;
        addr.AttachmentCategory := 'ATTACHMENT_TYPE_BAND';
        debug('AddressBookDB::BAND() Added "' + addr.Displayname +
          ' <' + addr.EmailTarget + '>"');
      end;
    end;
  end;
  // Add player genre labels for sending demos to
  for i := 0 to gamerecordlabels.Count - 1 do
  begin

    if (gamerecordlabels.RecordLabel[i].ReleasesMainGenre + ' / ' +
      gamerecordlabels.RecordLabel[i].ReleasesSubGenre =
      playerband.BandMainGenre + ' / ' + playerband.BandSubGenre) and
      (gamerecordlabels.RecordLabel[i].Contact <> '') then
    begin
      addr := gameplayermail.AddressBookDB.Add;
      addr.Displayname := gamerecordlabels.RecordLabel[i].Name;
      addr.EmailTarget := gamerecordlabels.RecordLabel[i].Contact;
      addr.PersonAttachedTo := gamerecordlabels.RecordLabel[i].Name;
      addr.AttachmentCategory := 'ATTACHMENT_TYPE_RECORDLABEL';
      debug('AddressBookDB::RECORDLABEL() Added "' + addr.Displayname +
        ' <' + addr.EmailTarget + '>"');
    end;

  end;


  ListWorldEvents;
end;

procedure TForm22.spSkinButton1Click(Sender: TObject);
var
  msgstr: string;
begin
  gameartists := NewPreDefinedArtists;
  gameartists := GetPreDefinedArtists(XMLManager.GameArtistsXML);
  gameartists.Clear;

  SetPlayerBand(gameartists.Add, 'Game_CreateChar.pas');
  playerband.IsPlayerBand := True;
  SetPlayer(playerband.Members.add, 'Game_CreateChar.pas');
  playerband.Alt_Aliases.Clear;
  playerband.SoloProject := 1;
  playerband.BandStartYear := StartYear;
  PlayerBand.Name := Playerbandname.Text;
  playerband.UseCustomNames := False;
  Player.FirstName := playerfn.Text;
  player.MemberWillLeaveBand := 0;
  player.Inspiration := 0;
  player.MemberJoinYear := StartYear;
  player.LastName := playerln.Text;
  player.Handle := playerhnd.Text;
  Player.Gender := gender.Text;
  player.Email := email.Text;
  player.BirthYear := StrToInt(birthyear.Text);
  player.birthdate := birthdate.Text;
  player.Country := playercountry.Text;
  player.city := playercity.Text;
  Player.PrimaryRole := primaryRole.Text;
  player.SecondaryRole := secondaryRole.Text;
  player.Mixing := mixing.Value;
  Player.Composing := composing.Value;
  Player.StagePresence := stagepres.Value;
  player.Hardware := hwskil.Value;
  Player.Software := softwareskil.Value;
  Player.Business := businesskil.Value;
  Player.Voice := vocalskil.Value;
  player.Turntables := turntables.Value;
  Player.Playing := playing.Value;
  playerband.BandBiographyText := '';
  playerband.Cash := StartingCash;
  gamestructures.PlayerBand.BandMainGenre := bandmaingenre.Text;
  gamestructures.Playerband.BandFixedSubGenre := subgenreisfixed.Checked;
  gamestructures.Playerband.BandSubGenre := bandsubgenre.Text;
  msgstr := GetStaticTextString(gametext, 'MSG_READY_TO_CONTINUE');
  msgstr := StringReplace(msgstr, '%FIRSTNAME%', player.firstname, [rfReplaceAll]);
  msgstr := StringReplace(msgstr, '%LASTNAME%', player.LastName, [rfReplaceAll]);
  msgstr := StringReplace(msgstr, '%HANDLE%', player.Handle, [rfReplaceAll]);

  msgstr := StringReplace(msgstr, '%AGE%', IntToStr(startyear - player.birthyear),
    [rfReplaceAll]);
  msgstr := StringReplace(msgstr, '%BIRTHYEAR%', IntToStr(player.BirthYear),
    [rfReplaceAll]);
  msgstr := StringReplace(msgstr, '%CITY%', player.City, [rfReplaceAll]);
  msgstr := StringReplace(msgstr, '%COUNTRY%', player.Country, [rfReplaceAll]);
  msgstr := StringReplace(msgstr, '%STARTYEAR%', IntToStr(startyear), [rfReplaceAll]);

  if playerband.BandFixedSubGenre = True then
    msgstr := StringReplace(msgstr, '%GENRE%', playerband.BandMainGenre +
      ' / ' + playerband.BandSubGenre, [rfReplaceAll])
  else

    msgstr := StringReplace(msgstr, '%GENRE%', playerband.BandMainGenre,
      [rfReplaceAll]);
  msgstr := StringReplace(msgstr, #10, #13#10, [rfReplaceAll]);
  // display an autosized message instead of the regular msg window
  // it is a bit bugged right now
  DisplayGameMessageAutoSize(msgstr);
end;

procedure TForm22.birthyearMouseEnter(Sender: TObject);
begin
  SetHelpText('HELP_TEXT_BIRTHYEAR');
end;

procedure TForm22.genderClick(Sender: TObject);
begin
  genname.Enabled := True;
end;

procedure TForm22.gennameClick(Sender: TObject);
var
  thecountry: IXMLCountryType;
var
  sgender, lastid: string;
  nat_id: string;
begin
  thecountry := country.Country[playercountry.ItemIndex];
  nat_id  := thecountry.Countryid;
  lastid  := thecountry.Lastnamesid;
  sgender := gender.Text;
  playerfn.Text := Generatefirstname(sgender, nat_id);
  playerln.Text := generatelastname('', lastid);
end;

procedure TForm22.spSkinButton20Click(Sender: TObject);
var
  s: TStrings;
  thexml: TXMLDocument;
begin
  gameartists := GetPreDefinedArtists(CharacterSaveLoad);
  SetPlayerBand(gameartists.Add, 'Game_CreateChar.pas');
  playerband.IsPlayerBand := True;
  playerband.VocalistOnlyFlag := False;
  SetPlayer(playerband.Members.add, 'Game_CreateChar.pas');
  playerband.Alt_Aliases.Clear;
  playerband.SoloProject := 1;
  playerband.BandStartYear := StartYear;
  PlayerBand.Name := Playerbandname.Text;
  PlayerBand.BandMainGenre := bandmaingenre.Text;
  Playerband.BandFixedSubGenre := subgenreisfixed.Checked;
  Playerband.BandSubGenre := bandsubgenre.Text;

  Player.FirstName := playerfn.Text;
  player.MemberWillLeaveBand := 0;
  player.MemberJoinYear := StartYear;
  player.Email := email.Text;
  player.BirthDate := birthdate.Text;
  player.LastName := playerln.Text;
  player.Handle := playerhnd.Text;
  Player.Gender := gender.Text;
  player.BirthYear := StrToInt(birthyear.Text);
  player.Country := playercountry.Text;
  player.city  := playercity.Text;
  Player.PrimaryRole := primaryRole.Text;
  player.SecondaryRole := secondaryRole.Text;
  player.Mixing := mixing.Value;
  Player.Composing := composing.Value;
  Player.StagePresence := stagepres.Value;
  player.Hardware := hwskil.Value;
  Player.Software := softwareskil.Value;
  Player.Business := businesskil.Value;
  Player.Voice := vocalskil.Value;
  player.Turntables := turntables.Value;
  Player.Playing := playing.Value;
 (* if SaveDialog1.Execute then
  begin
    CharacterSaveLoad.SaveToFile(SaveDialog1.filename);
  end;*)
  gameartists.Clear;
end;

procedure TForm22.spSkinButton21Click(Sender: TObject);
begin
  //CharacterSaveLoad.filename := 'test.xml';
  (*  gameartists := LoadPreDefinedArtists(OpenDialog1.filename);
    SetPlayer(gameartists.Band[0].Members.Artist[0], 'Game_CreateChar.pas');
    SetPlayerBand(gameartists.Band[0], 'Game_CreateChar.pas');
    Playerbandname.Text := PlayerBand.Name;
    playerfn.Text := Player.FirstName;
    //player.MemberWillLeaveBand := 0;
    //player.MemberJoinYear := StartYear;
    playerln.Text := player.LastName;
    playerhnd.Text := player.Handle;
    gender.ItemIndex := gender.items.IndexOf(player.Gender);
    birthyear.Text := IntToStr(player.BirthYear);
    playercountry.ItemIndex := playercountry.Items.IndexOf(player.Country);
    CharCreator_UpdateCities;

    //    bandmaingenre.Text;
    bandmaingenre.ItemIndex := bandmaingenre.Items.IndexOf(Playerband.BandMainGenre);
    subgenreisfixed.Checked := Playerband.BandFixedSubGenre;
    if playerband.bandfixedsubgenre then
    begin
      bandsubgenre.ItemIndex := bandsubgenre.Items.IndexOf(Playerband.BandSubGenre);
    end;

    playercity.ItemIndex := playercity.Items.indexof(player.city);
    primaryRole.ItemIndex := primaryrole.items.indexof(Player.PrimaryRole);
    secondaryRole.ItemIndex := secondaryrole.items.indexof(Player.secondaryRole);
    email.Text := player.Email;
    birthdate.Text := player.BirthDate;
    //player.SecondaryRole := secondaryRole.Text;
    mixing.Value  := player.Mixing;
    composing.Value := Player.Composing;
    stagepres.Value := Player.StagePresence;
    hwskil.Value  := player.Hardware;
    softwareskil.Value := Player.Software;
    businesskil.Value := Player.Business;
    vocalskil.Value := Player.Voice;
    turntables.Value := player.Turntables;
    playing.Value := Player.Playing;
    skillpointsleft := 0;
    updateskillpoints;
    gameartists.Clear;
  end;

  *)
end;

procedure TForm22.startyearchooserClick(Sender: TObject);
begin
  SetYearHelpText('YEAR_' + startyearchooser.Text);
  StartYear := StrToInt(startyearchooser.Text);
end;

procedure TForm22.spSkinButton22Click(Sender: TObject);
begin
  birthdate.Text := datetostr(encodedateday(StrToInt(birthyear.Text), 1 + random(330)));
end;

procedure TForm22.emailMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_EMAIL_ADDRESS');
end;

end.

