unit Editor_MSGGroups;

interface

uses
  Winapi.Windows, scenegroups, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls;

type
  TMSGGroupsEditor = class(TForm)
    Label1:    TLabel;
    groupname: TLabel;
    msglist:   TListBox;
    Label3:    TLabel;
    Label4:    TLabel;
    msgtext:   TMemo;
    Button1:   TButton;
    Button2:   TButton;
    Button3:   TButton;
    Button4:   TButton;
    procedure msgtextChange(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure msglistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MSGGroupsEditor: TMSGGroupsEditor;

procedure SetUpEditor(Data: IXMLMsgDataType);
procedure SetDataFromEditor(var Data: IXMLMsgDataType);

implementation

{$R *.dfm}

procedure SetDataFromEditor(var Data: IXMLMsgDataType);
var
  u: integer;
begin
  Data.Clear;
  for u := 0 to MSGGroupsEditor.msglist.Items.Count - 1 do
  begin
    Data.Add(msggroupseditor.msglist.items[u]);
  end;
end;

procedure SetUpEditor(Data: IXMLMsgDataType);
var
  u: integer;
begin
  MSGGroupsEditor.groupname.Caption := Data.Id;
  MSGGroupsEditor.msglist.Clear;
  for u := 0 to Data.Count - 1 do
  begin
    MSGGroupsEditor.msglist.Items.Add(Data.RandomMsg[u]);
  end;
end;

procedure TMSGGroupsEditor.msgtextChange(Sender: TObject);
begin
  msglist.Items[msglist.ItemIndex] := msgtext.Text;

end;

procedure TMSGGroupsEditor.Button3Click(Sender: TObject);
begin
  msglist.Items.add('<New message>');
end;

procedure TMSGGroupsEditor.Button4Click(Sender: TObject);
begin
  msglist.Items.Delete(msglist.ItemIndex);
end;

procedure TMSGGroupsEditor.msglistClick(Sender: TObject);
begin
  msgtext.Text := msglist.Items[msglist.ItemIndex];
end;

end.
