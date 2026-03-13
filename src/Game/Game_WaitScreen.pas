unit Game_WaitScreen;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  GameStructures, System.SysUtils,
  System.Variants,
  System.Classes,
  VCL.Graphics,
  VCL.Controls,
  VCL.Forms,
  VCL.Dialogs,
  VCL.StdCtrls,
  SkinCtrls, SkinData, SkinBoxCtrls;

type
  TForm24 = class(TForm)
    spSkinGroupBox1:    TspSkinGroupBox;
    progressinfo:       TspSkinStdLabel;
    progressindicator:  TspSkinGauge;
    detailsbutton:      TspSkinButton;
    detaillog:          TspSkinMemo;
    spSkinScrollBar1:   TspSkinScrollBar;
    procedure DisplayWaitScreen(infotext: string; showprogressbar: boolean = False;
      detailbutton: boolean = False; initiallyshow: boolean = True);
    procedure UpdateCaption(Data: string);
    procedure SetMax(Data: integer);
    procedure LogMessage(Data: string);
    procedure UpdateProgress(Data: integer);
    procedure HideWaitScreen;
    procedure detailsbuttonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form24:      TForm24;
  debuglogger: TStrings;

procedure SetSkinData(theskindata: TspSkinData);

implementation


procedure SetSkinData(theskindata: TspSkinData);
begin
  Form24.spSkinGroupBox1.SkinData := theskindata;
  Form24.progressinfo.SkinData  := theskindata;
  Form24.progressindicator.SkinData := theskindata;
  Form24.detailsbutton.SkinData := theskindata;
  Form24.progressindicator.SkinData := theskindata;
end;

 // 145 without details button
 // 178 with details button
 // 416 with details visible
procedure TForm24.DisplayWaitScreen(infotext: string; showprogressbar: boolean = False;
  detailbutton: boolean = False; initiallyshow: boolean = True);
begin
  Show;
  detaillog.Clear;
  debuglogger := detaillog.Lines;
  if detailbutton = False then
    Height := 145
  else
    Height := 178;

  detailsbutton.Visible := detailbutton;
  detaillog.Visible := detailbutton;
  progressindicator.Visible := showprogressbar;
  progressinfo.Caption := infotext;
  if (initiallyshow = True) and (detailbutton = True) then
    Height := 416
  else
  if (initiallyshow = False) and (detailbutton = True) then
    Height := 178;
end;

procedure TForm24.LogMessage(Data: string);
begin
  debug(Data);
  detaillog.Lines.add(Data);
end;

procedure TForm24.SetMax(Data: integer);
begin
  progressindicator.MaxValue := Data;
end;

procedure TForm24.UpdateCaption(Data: string);
begin
  progressinfo.Caption := Data;
  Application.ProcessMessages;
end;

procedure TForm24.UpdateProgress(Data: integer);
begin
  progressindicator.Value := Data;
  Application.ProcessMessages;
end;


procedure TForm24.HideWaitScreen;
begin
  debuglogger := nil;
  Hide;
end;

{$R *.dfm}

procedure TForm24.detailsbuttonClick(Sender: TObject);
begin
  if detailsbutton.Caption = 'Show details' then
  begin
    detailsbutton.Caption := 'Hide details';
    Height := 416;
    exit;
  end else
  if detailsbutton.Caption = 'Hide details' then
  begin
    Height := 178;
    detailsbutton.Caption := 'Show details';
    exit;
  end;
  if detailsbutton.Caption = 'Close' then
  begin
    Hide;
    form24.detailsbutton.Caption := 'Show details';

  end;

end;

end.

