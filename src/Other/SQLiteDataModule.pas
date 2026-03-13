unit SQLiteDataModule;

interface

uses
  System.SysUtils, System.Classes, UniProvider, SQLiteUniProvider, Data.DB,
  DBAccess, Uni;

type
  TDataModule1 = class(TDataModule)
    UniConnection1: TUniConnection;
    SQLiteUniProvider1: TSQLiteUniProvider;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModule1: TDataModule1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
