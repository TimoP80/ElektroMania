unit TrackImport;

interface

uses
    Windows,
    GameStructures,
    Messages,
    SysUtils,
    Variants,
    Classes,
    Graphics,
    Controls,
    Forms,
    Dialogs,
    StdCtrls;

type
    TForm19 = class(TForm)
        Label1: TLabel;
        artistselector: TComboBox;
    showalltracks: TCheckBox;
        availtracks: TListBox;
        Label2: TLabel;
        Button1: TButton;
        Button2: TButton;
        selectedtracks: TListBox;
        Label3: TLabel;
        Button3: TButton;
        Button4: TButton;
        procedure artistselectorClick(Sender: TObject);
        procedure Button2Click(Sender: TObject);
        procedure Button1Click(Sender: TObject);
    procedure showalltracksClick(Sender: TObject);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form19: TForm19;

procedure UpdateArtistList;

implementation

uses
    DataEditor,
    MainForm;

{$R *.dfm}

procedure UpdateArtistList;
var
    t: integer;
begin
    form19.artistselector.Clear;
    for t := 0 to predefartists.Count - 1 do
        begin
        Form19.artistselector.Items.add(predefartists.Band[t].Name);

        end;

end;

procedure UpdateTracks;
var
    t: integer;
begin
form19.availtracks.clear;
    for t := 0 to predefsongs.Count - 1 do
        begin
        if ((predefsongs.Song[t].Artist = form19.artistselector.Text) and (form19.selectedtracks.items.indexof(BuildTrackTitle(predefsongs.Song[t])) = -1) or
        form19.showalltracks.Checked=true) then
            begin
            form19.availtracks.Items.Add(BuildTrackTitle(predefsongs.Song[t]));
            end;
        end;

end;

procedure TForm19.artistselectorClick(Sender: TObject);
var
    t: integer;
begin
    availtracks.Clear;
    UpdateTracks;
end;

procedure TForm19.Button2Click(Sender: TObject);
begin
    selectedtracks.Clear;
    UpdateTracks;
end;

procedure TForm19.Button1Click(Sender: TObject);
var
    t: integer;
begin
    for t := 0 to availtracks.Count - 1 do
        begin
        if availtracks.Selected[t] = true then
            begin
            selectedtracks.Items.Add(availtracks.Items[t]);
            end;

        end;
updatetracks;
end;

procedure TForm19.showalltracksClick(Sender: TObject);
begin
UpdateTracks;
end;

end.

