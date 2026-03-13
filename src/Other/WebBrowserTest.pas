unit WebBrowserTest;

interface

uses
    Windows,
    Messages,
    SysUtils,
    Variants,
    Classes,
    Graphics,
    Controls,
    Forms,
    Dialogs,
    StdCtrls,
    ComCtrls,
    Winapi.WebView2;

type
    TForm4 = class(TForm)
        Button1: TButton;
        EdgeBrowser1: TEdgeBrowser;
        ProgressBar1: TProgressBar;
        procedure Button1Click(Sender: TObject);
        procedure EdgeBrowser1NavigationStarting(Sender: TObject;
          Args: TNavigationStartingEventArgs);
        procedure EdgeBrowser1NavigationCompleted(Sender: TObject;
          Args: TNavigationCompletedEventArgs);
        procedure EdgeBrowser1TitleChanged(Sender: TObject; Args: TCoreWebView2StringEventArgs);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form4: TForm4;
    basepath: string;

implementation

{$R *.dfm}

procedure TForm4.Button1Click(Sender: TObject);
begin
    basepath := extractfiledir(paramstr(0)) + '\data\htmlpages';
    EdgeBrowser1.Navigate('file://' + basepath + '\testpage.html');
end;

procedure TForm4.EdgeBrowser1NavigationCompleted(Sender: TObject;
  Args: TNavigationCompletedEventArgs);
begin
  ProgressBar1.Position := 0;
end;

procedure TForm4.EdgeBrowser1NavigationStarting(Sender: TObject;
  Args: TNavigationStartingEventArgs);
begin
  ShowMessage('BeforeNavigate: ' + Args.Uri);
end;

procedure TForm4.EdgeBrowser1TitleChanged(Sender: TObject;
  Args: TCoreWebView2StringEventArgs);
begin
  Form4.Caption := 'Web browser test - [' + Args.AString + ']';
end;

end.

