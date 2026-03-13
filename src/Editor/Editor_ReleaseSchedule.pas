unit Editor_ReleaseSchedule;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  System.DateUtils, Engine_Filesystemfunctions, Engine_ReleaseScheduler,
    releaseschedules,
  Vcl.Dialogs, Vcl.StdCtrls, Editor_GFXHelperFunctions,
  AdvSmoothEdit, gamestructures, AdvSmoothEditButton,
  VFSLoadImage, AdvSmoothDatePicker, AdvSmoothCalendar, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.ExtDlgs, Vcl.Mask, JvExMask, JvToolEdit;

type
  TRelSchedEditor = class(TForm)
    ListView1: TListView;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    generatetype: TComboBox;
    Label4: TLabel;
    nameoverride: TEdit;
    Label5: TLabel;
    mintracks: TEdit;
    Label6: TLabel;
    maxtracks: TEdit;
    exclusives: TEdit;
    Label7: TLabel;
    Label8: TLabel;
    hypetext: TMemo;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    LabelSamplerFlag: TCheckBox;
    Button7: TButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    FrontCover: TImage;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Label9: TLabel;
    BackCover: TImage;
    Button8: TButton;
    Button9: TButton;
    Button10: TButton;
    PictureChooser: TOpenPictureDialog;
    Label10: TLabel;
    Label11: TLabel;
    mindays: TEdit;
    maxdays: TEdit;
    UpcomingFlag: TCheckBox;
    Label12: TLabel;
    formatoverride: TComboBox;
    TabSheet3: TTabSheet;
    chkgenmixed: TCheckBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtdisccnt: TEdit;
    lstdiscinfolist: TListBox;
    btn1: TButton;
    btn2: TButton;
    lbl3: TLabel;
    edt1: TEdit;
    lbl4: TLabel;
    edt2: TEdit;
    lbl5: TLabel;
    lbl6: TLabel;
    cbbmixartist: TComboBox;
    reldate: TJvDateEdit;
    btn3: TButton;
    btn4: TButton;
    procedure ListView1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure generatetypeClick(Sender: TObject);
    procedure nameoverrideKeyUp(Sender: TObject; var Key: word; Shift:
      TShiftState);
    procedure hypetextKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure mintracksKeyUp(Sender: TObject; var Key: word; Shift:
      TShiftState);
    procedure maxtracksKeyUp(Sender: TObject; var Key: word; Shift:
      TShiftState);
    procedure exclusivesKeyUp(Sender: TObject; var Key: word; Shift:
      TShiftState);
    procedure reldateSelectDate(Sender: TObject; Mode:
      TAdvSmoothCalendarDateMode;
      Date: TDateTime);
    procedure rFlagClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure mindaysKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure maxdaysKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure formatoverrideClick(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure UpcomingFlagClick(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure chkgenmixedClick(Sender: TObject);
    procedure edtdisccntKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure edt1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edt2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbbmixartistClick(Sender: TObject);
    procedure lstdiscinfolistClick(Sender: TObject);
    procedure reldateClick(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure btn4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  RelSchedEditor: TRelSchedEditor;
  TheSchedule: Ixmlscheduletype;
  TheSGenRel: IXMLGenReleaseType;
  thediscinfo: IXMLInfoEntryType;
procedure InitSchedule(Name: string);
procedure RefreshScheduleList;
procedure RefreshScheduleListSelected;
procedure RefreshScheduleArtistSelector;
procedure RefreshDiscInfo;

implementation

uses mainform, XMLIntf;

{$R *.dfm}

procedure RefreshScheduleListSelected;
var
  y: integer;
  l: TListItem;
begin
  //RelSchedEditor.ListView1.Clear;

  l := RelSchedEditor.ListView1.selected;
  l.Caption :=
    theschedule.GenRelease[RelSchedEditor.ListView1.selected.index].Date;
  l.SubItems[0] := theschedule.GenRelease[
    RelSchedEditor.ListView1.selected.index].Rlstype;
  if theschedule.GenRelease[RelSchedEditor.ListView1.selected.index].Nameoverride
    <> '' then
    l.SubItems[1] := theschedule.GenRelease[
      RelSchedEditor.ListView1.selected.index].Nameoverride
  else
    l.SubItems[1] := '(default)';
end;

procedure RefreshScheduleArtistSelector;
var
  y: integer;
begin
  relschededitor.cbbmixartist.Clear;
  for y := 0 to predefartists.Count - 1 do
  begin
    relschededitor.cbbmixartist.Items.Add(predefartists.Band[y].Name);
  end;
end;

procedure RefreshScheduleList;
var
  y: integer;
  l: TListItem;
begin
  RelSchedEditor.ListView1.Clear;

  for y := 0 to theschedule.Count - 1 do
  begin
    l := RelSchedEditor.ListView1.Items.Add;
    l.Caption := theschedule.GenRelease[y].Date;
    l.SubItems.add(theschedule.GenRelease[y].Rlstype);
    if theschedule.GenRelease[y].Nameoverride <> '' then
      l.SubItems.add(theschedule.GenRelease[y].Nameoverride)
    else
      l.SubItems.add('(default)');
  end;
end;

procedure InitSchedule(Name: string);
begin
  if ReleaseScheduleExists(Name) then
  begin
    TheSchedule := GetReleaseSchedule(Name);
    debug('Found release schedule for label "' + Name + '"');
  end
  else
  begin
    TheSchedule := thereleaseschedules.add;
    theschedule.Label_ := Name;
    debug('Created new schedule for "' + Name + '"');
  end;

end;

procedure TRelSchedEditor.ListView1Click(Sender: TObject);
begin
  if listview1.selected <> nil then
  begin
    TheSGenRel := TheSchedule.GenRelease[listview1.selected.index];
    reldate.Text := thesgenrel.Date;
    LabelSamplerFlag.Checked := TheSGenRel.Labelsamplerflag;
    generatetype.ItemIndex := generatetype.Items.IndexOf(TheSGenRel.Rlstype);
    nameoverride.Text := TheSGenRel.Nameoverride;
    mintracks.Text := IntToStr(thesgenrel.Mintracks);
    maxtracks.Text := IntToStr(thesgenrel.Maxtracks);
    exclusives.Text := IntToStr(thesgenrel.Max_exclusives);
    mindays.Text := IntToStr(TheSGenRel.ReleaseDateMinDays);
    maxdays.Text := IntToStr(thesgenrel.ReleaseDateMaxDays);
    edtdisccnt.Text := IntToStr(thesgenrel.Disccount);
    chkgenmixed.Checked := thesgenrel.Generatemixedcompilation;
    UpcomingFlag.Checked := thesgenrel.Promoonlyflag;
    if thesgenrel.Formatoverride = '' then
      formatoverride.ItemIndex := 0
    else
      formatoverride.ItemIndex :=
        formatoverride.Items.indexof(thesgenrel.formatoverride);
    hypetext.Text := thesgenrel.HypeText;
    hypetext.Text := StringReplace(hypetext.Text, #10, '\n', [rfReplaceAll]);
    hypetext.Text := StringReplace(hypetext.Text, '\n', #13#10, [rfReplaceAll]);
    CheckImage(thesgenrel.CoverImageFront, FrontCover);
    CheckImage(thesgenrel.CoverImageBack, BackCover);
    RefreshDiscinfo;
    listview1.SetFocus;
  end;

end;

procedure TRelSchedEditor.Button1Click(Sender: TObject);
begin
  thesgenrel := theschedule.add;
  thesgenrel.Rlstype := 'Single';
  thesgenrel.Date := '1.1.2000';
  thesgenrel.Mintracks := -1;
  thesgenrel.Maxtracks := -1;
  thesgenrel.Labelsamplerflag := False;
  thesgenrel.Promoonlyflag := False;
  thesgenrel.ReleaseDateMinDays := -1;
  thesgenrel.ReleaseDateMaxDays := -1;
  thesgenrel.IsTriggered := false;
  thesgenrel.Disccount := -1;
  thesgenrel.Generatemixedcompilation := False;
  thesgenrel.Max_exclusives := -1;
  RefreshScheduleList;
end;

procedure TRelSchedEditor.Button2Click(Sender: TObject);
begin
  if ListView1.selected <> nil then
  begin
    theschedule.Delete(listview1.Selected.Index);
    RefreshScheduleList;
  end;

end;

procedure TRelSchedEditor.generatetypeClick(Sender: TObject);
begin
  thesgenrel.Rlstype := generatetype.Text;
  RefreshScheduleListSelected;
end;

procedure TRelSchedEditor.nameoverrideKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesgenrel.Nameoverride := nameoverride.Text;
  RefreshScheduleListSelected;
end;

procedure TRelSchedEditor.hypetextKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesgenrel.HypeText := hypetext.Text;
end;

procedure TRelSchedEditor.mintracksKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if mintracks.Text <> '' then
    thesgenrel.Mintracks := StrToInt(mintracks.Text);
end;

procedure TRelSchedEditor.maxtracksKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if maxtracks.Text <> '' then
    thesgenrel.Maxtracks := StrToInt(maxtracks.Text);

end;

procedure TRelSchedEditor.exclusivesKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if exclusives.Text <> '' then
    thesgenrel.Max_exclusives := StrToInt(exclusives.Text);

end;

procedure TRelSchedEditor.reldateSelectDate(Sender: TObject;
  Mode: TAdvSmoothCalendarDateMode; Date: TDateTime);
begin
  TheSGenRel.Date := datetostr(date);
  RefreshScheduleListSelected;
end;

procedure TRelSchedEditor.rFlagClick(Sender: TObject);
begin
  TheSGenRel.Labelsamplerflag := LabelSamplerFlag.Checked;

end;

procedure TRelSchedEditor.Button4Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages');
  GFXLoader_RefreshVFSFolderList;
  GFXLoader_SetCurrentSelection(thesgenrel.CoverImageFront);
  form4.showmodal;
  if form4.modalresult = mrOk then
  begin
    //image1.picture.loadfromfile(globalphoto);
    getimagefromdatabase(selectedfullname, frontcover.Picture);
    thesgenrel.CoverImageFront := selectedfilename;
  end;
end;

procedure TRelSchedEditor.Button8Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages');
  GFXLoader_RefreshVFSFolderList;
  GFXLoader_SetCurrentSelection(thesgenrel.CoverImageBack);
  form4.showmodal;
  if form4.modalresult = mrOk then
  begin
    //image1.picture.loadfromfile(globalphoto);
    getimagefromdatabase(selectedfullname, backcover.Picture);
    thesgenrel.CoverImageBack := selectedfilename;
  end;

end;

procedure TRelSchedEditor.Button7Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to TheSchedule.Count - 1 do
  begin
    //  theschedule.GenRelease[u].Promoonlyflag := False;
    //  theschedule.GenRelease[u].ReleaseDateMinDays := -1;
    //  theschedule.GenRelease[u].ReleaseDateMaxDays := -1;
    theschedule.GenRelease[u].IsTriggered := false;
    theschedule.GenRelease[u].Disccount := -1;
    theschedule.GenRelease[u].Generatemixedcompilation := false;

  end;

end;

procedure TRelSchedEditor.mindaysKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if mindays.Text <> '' then
    thesgenrel.ReleaseDateMinDays := StrToInt(mindays.Text);

end;

procedure TRelSchedEditor.maxdaysKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if maxdays.Text <> '' then
    thesgenrel.ReleaseDateMaxDays := StrToInt(maxdays.Text);
end;

procedure TRelSchedEditor.formatoverrideClick(Sender: TObject);
begin
  if formatoverride.itemindex > 0 then
    thesgenrel.Formatoverride := formatoverride.text
  else
    thesgenrel.Formatoverride := '';

end;

procedure TRelSchedEditor.Button5Click(Sender: TObject);
var
  data, targetname: widestring;
begin
  if PictureChooser.Execute then
  begin
    targetname := InputBox('Target name', 'Enter target filename for the cover',
      '');
    ResizeImage(picturechooser.filename, data, targetname);
    thesgenrel.CoverImageFront := Data;
    CheckImage(thesgenrel.CoverImageFront, FrontCover);
  end;

end;

procedure TRelSchedEditor.UpcomingFlagClick(Sender: TObject);
begin
  TheSGenRel.Promoonlyflag := upcomingflag.checked;
end;

procedure TRelSchedEditor.Button6Click(Sender: TObject);
begin
  TheSGenRel.CoverImageFront := '';
  CheckImage(thesgenrel.CoverImageFront, FrontCover);

end;

procedure TRelSchedEditor.Button10Click(Sender: TObject);
begin
  TheSGenRel.CoverImageBack := '';
  CheckImage(thesgenrel.CoverImageBack, BackCover);

end;

procedure TRelSchedEditor.chkgenmixedClick(Sender: TObject);
begin
  thesgenrel.Generatemixedcompilation := chkgenmixed.Checked;
end;

procedure TRelSchedEditor.edtdisccntKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if edtdisccnt.text <> '' then
  begin
    thesgenrel.Disccount := strtoint(edtdisccnt.text);
  end;
end;

procedure RefreshDiscInfoSelected;
var
  sel: integer;
begin
  sel := RelSchedEditor.lstdiscinfolist.ItemIndex;
  RelSchedEditor.lstdiscinfolist.Items[sel] := '(CD ' +
    inttostr(thesgenrel.DiscInfo.InfoEntry[sel].Disc) + ') ' +
    thesgenrel.DiscInfo.InfoEntry[sel].text;
end;

procedure RefreshDiscInfo;
var
  u: integer;
begin
  RelSchedEditor.lstdiscinfolist.Items.Clear;
  for u := 0 to thesgenrel.discinfo.count - 1 do
  begin
    RelSchedEditor.lstdiscinfolist.Items.Add('(CD ' +
      inttostr(thesgenrel.DiscInfo.InfoEntry[u].Disc) + ') ' +
      thesgenrel.DiscInfo.InfoEntry[u].text);
  end;
end;

procedure TRelSchedEditor.btn1Click(Sender: TObject);
begin
  thediscinfo := TheSGenRel.DiscInfo.add;
  thediscinfo.Disc := TheSGenRel.DiscInfo.Count;
  thediscinfo.Text := '<New mix info entry>';
  RefreshDiscInfo;
end;

procedure TRelSchedEditor.btn2Click(Sender: TObject);
begin
  TheSGenRel.DiscInfo.Delete(lstdiscinfolist.itemindex);
  RefreshDiscInfo;
end;

procedure TRelSchedEditor.edt1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if edt1.text <> '' then
    thediscinfo.Disc := StrToInt(edt1.text);
  RefreshDiscInfoSelected;
end;

procedure TRelSchedEditor.edt2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  thediscinfo.text := edt2.Text;
  RefreshDiscInfoSelected;
end;

procedure TRelSchedEditor.cbbmixartistClick(Sender: TObject);
begin
  thediscinfo.Band := cbbmixartist.Text;
  RefreshDiscInfoSelected;
end;

procedure TRelSchedEditor.lstdiscinfolistClick(Sender: TObject);
begin
  thediscinfo := thesgenrel.DiscInfo.InfoEntry[lstdiscinfolist.itemindex];
  edt1.text := inttostr(thediscinfo.disc);
  edt2.text := thediscinfo.text;
  cbbmixartist.ItemIndex := cbbmixartist.Items.IndexOf(thediscinfo.Band);
end;

procedure TRelSchedEditor.reldateClick(Sender: TObject);
begin
  TheSGenRel.Date := reldate.Text;
  ListView1.Selected.Caption := thesgenrel.date;
end;

procedure TRelSchedEditor.btn3Click(Sender: TObject);
var
  y: integer;
  thedate: tdatetime;
  releasecount: integer;
begin

  thedate := StrToDate(inputbox('releasedate','Enter start date',''));
  incday(thedate, Random(15));
  debug('Date starts from ' + datetostr(thedate));
  releasecount := StrToInt(InputBox('#rels','Enter number of releases','10'));


  theschedule.clear;

  for y := 0 to releasecount-1 do
  begin
    thesgenrel := theschedule.add;
    thesgenrel.Rlstype := 'Single';
    thesgenrel.Date := DateToStr(thedate);
    thesgenrel.Mintracks := -1;
    thesgenrel.Maxtracks := -1;
    thesgenrel.Labelsamplerflag := False;
    thesgenrel.Promoonlyflag := False;
    thesgenrel.ReleaseDateMinDays := -1;
    thesgenrel.ReleaseDateMaxDays := -1;
    thesgenrel.IsTriggered := false;
    thesgenrel.Disccount := -1;
    thesgenrel.Generatemixedcompilation := False;
    thesgenrel.Max_exclusives := -1;
    thedate := incday(thedate, Random(75));
  end;
  RefreshScheduleList;
end;

procedure TRelSchedEditor.btn4Click(Sender: TObject);
begin
 TheSchedule.clear;
 RefreshScheduleList;
end;

end.

