unit PostingMain;

interface

uses
  Windows, engine_websitesystem, phpbb_library, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TPostingToolMain = class(TForm)
    Label1:    TLabel;
    dbhost:    TEdit;
    Label2:    TLabel;
    dbuser:    TEdit;
    Label3:    TLabel;
    dbpass:    TEdit;
    Label4:    TLabel;
    ComboBox1: TComboBox;
    Button1:   TButton;
    tblprefix: TEdit;
    Label5: TLabel;
    Button2: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ComboBox1Click(Sender: TObject);
    procedure tblprefixKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PostingToolMain: TPostingToolMain;

implementation

uses Math, phpBB_PostEditor;

{$R *.dfm}

procedure TPostingToolMain.FormCreate(Sender: TObject);
begin
  AllocConsole;

end;

procedure TPostingToolMain.Button1Click(Sender: TObject);
begin
  if DBClient.connected = True then
    DBClient.Close;

  InitDatabaseConnection(dbhost.Text, dbuser.Text, dbpass.Text);
  if DBClient.Connected = True then
  begin
    MySQLFillComboboxDatabases(ComboBox1);
  end;

end;

procedure TPostingToolMain.ComboBox1Click(Sender: TObject);
begin
  MySqlSelectDB(combobox1.Text);

  end;

procedure TPostingToolMain.tblprefixKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
tableprefix := tblprefix.text;

end;

procedure TPostingToolMain.Button2Click(Sender: TObject);
begin
if tblprefix.text<>'' then
begin

  PHPBB_MySqlGetUsersForCombobox(phpbbposteditor.postuser, tableprefix);
  PHPBB_MySqlGetforumsForCombobox(phpbbposteditor.postforum, tableprefix);
  PHPBB_MySqlGetTopicsForCombobox(phpbbposteditor.topictoreply, tableprefix);

phpbbposteditor.showmodal;

end;

end;

end.
