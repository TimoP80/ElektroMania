unit Game_MSGDialog;

interface

uses
   winapi.Windows,
   Engine_Filesystemfunctions,
   Winapi.Messages,
   System.SysUtils,
   System.Variants,
   System.Classes,
   Vcl.Graphics,
   Vcl.Controls,
   Vcl.Forms,
   Vcl.Dialogs,
   SkinCtrls,
   spMessages,
   Vcl.ExtCtrls,
   Vcl.StdCtrls,
   SkinBoxCtrls, Vcl.ComCtrls, JvPageList, JvExControls;

type
  TForm23 = class(TForm)
    msggrp:           TspSkinGroupBox;
    spSkinButton1:    TspSkinButton;
    messagedisplayer: TspSkinMessage;
    imagebox:         TspSkinGroupBox;
    spSkinTextLabel2: TspSkinTextLabel;
    logoimage:        TImage;
    textinput:        TspSkinMemo;
    spSkinScrollBar1: TspSkinScrollBar;
    portraitImage:    TImage;
    portraitdialogbox: TspSkinGroupBox;
    portraitmsg:      TspSkinTextLabel;
    spSkinExPanel1:   TspSkinExPanel;
    portraitboximage: TImage;
    stdmessage: TJvStandardPage;
    portraitbox: TJvStandardPage;
    logobox: TJvStandardPage;
    procedure spSkinButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form23: TForm23;

procedure DisplayGameMessage(str: string; Caption: string = 'Message');
procedure DisplayGameMessageAutoSize(str: string);
procedure DisplayGamePortraitMessage(str: string; portrait: string);

procedure DisplayGameMessageNonModal(str: string; Caption: string = 'Message';
  justify: TAlignment = taLeftJustify);
procedure SwitchToImageBox;
procedure SwitchToRegularText;
procedure SetPortraitImage(filename: string);
procedure SetLogoImage(filename: string);

implementation

uses
  GameStructures;

{$R *.dfm}

procedure SwitchToRegularText;
begin
end;

procedure SwitchToPortraitImageBox;
begin


end;

procedure SwitchToImageBox;
begin


end;

procedure ClearPortraitImage;
begin
  form23.portraitImage.Picture.Assign(nil);
  form23.portraitboxImage.Picture.Assign(nil);
end;

procedure SetPortraitImage(filename: string);
begin
  form23.portraitImage.Picture.LoadFromFile(filename);
  form23.portraitboxImage.Picture.LoadFromFile(filename);
end;

procedure SetLogoImage(filename: string);
begin
  LoadImageFromVFS(filename, form23.logoimage.Picture);
  // form23.logoimage.Picture.LoadFromFile(filename);
end;

procedure ClearLogoImage(filename: string);
begin
  form23.logoimage.Picture.Assign(nil);
end;




procedure DisplayGameMessageAutoSize(str: string);
begin
  form23.messagedisplayer.MessageDlg2(str, 'Information', mtInformation, [mbOK], 0);
end;

procedure DisplayGameMessageNonModal(str: string; Caption: string = 'Message';
  justify: TAlignment = taLeftJustify);
begin
  form23.Caption := Caption;
  form23.Textinput.Alignment := justify;
  form23.Textinput.Text := str;
  form23.textinput.Text := StringReplace(str, #10, #13#10, [rfreplaceall]);
  form23.spSkinTextLabel2.Alignment := justify;
  form23.spSkinTextLabel2.Lines.Text := str;

  form23.Show;
  form23.BringToFront;
  form23.SetFocus;
end;


procedure DisplayGamePortraitMessage(str: string; portrait: string);
begin
  SwitchToPortraitImageBox;
  form23.portraitmsg.Lines.Text := str;
  SetPortraitImage(portrait);
  form23.showmodal;
  SwitchToRegularText;
end;

procedure DisplayGameMessage(str: string; Caption: string = 'Message');
begin
  Debug('Attempting to display message: '+str);
  form23.Caption := Caption;
  form23.Textinput.Text := str;
  form23.showmodal;
end;


procedure TForm23.spSkinButton1Click(Sender: TObject);
begin
  form23.hide;
end;

end.

