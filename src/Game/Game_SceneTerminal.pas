(*

Virtual ascii terminal emulator
-------------------------------

This will be a neat detail for the game

The player can do a lot here
Connect to FTP sites or other types of sites
and download scene warez if they have access
to a topsite or some kind of a thingie

I'm already working on some terminal software definitions
that allow for different kinds of operating systems
to be used (mainly linux style stuff)

Also scene sites will be defined, access to these
will be dynamic. Player gains access, a new username is
generated and so forth.

*)

unit Game_SceneTerminal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, SkinData, SkinCtrls, Vcl.StdCtrls,
  OverbyteIcsEmulVT;

type
  TSceneTerminal = class(TForm)
    spSkinData1: TspSkinData;
    spCompressedStoredSkin1: TspCompressedStoredSkin;
    spSkinButton1: TspSkinButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SceneTerminal: TSceneTerminal;
  ingame: boolean;
  
implementation

{$R *.dfm}

procedure PrintString(str: string; color: integer = F_WHITE);
begin
  SceneTerminal.EmulVT1.Screen.FAttribute := color;
  SceneTerminal.emulvt1.Screen.WriteStr(str);
  SceneTerminal.emulvt1.UpdateScreen;
  application.ProcessMessages;
end;


procedure PrintStringNewLine(str: string; color: integer = F_WHITE);
begin
  SceneTerminal.EmulVT1.Screen.FAttribute := color;
  SceneTerminal.emulvt1.Screen.WriteStr(str + #13#10);
  SceneTerminal.emulvt1.UpdateScreen;
  application.ProcessMessages;
end;


procedure TSceneTerminal.FormCreate(Sender: TObject);
begin
ingame := false;
end;

end.
