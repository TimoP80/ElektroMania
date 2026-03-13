unit Engine_MySQLDBEngine;

interface

uses
  SysUtils, Classes, DB, DBAccess,  MemDS, Uni, UniProvider, MySQLUniProvider;

type
  TDBEngine = class(TDataModule)
    usrmyqry1: TUniQuery;
    con1: TUniConnection;
    usruser: TUniQuery;
    usrusertemp: TUniQuery;
    usrtopicdata: TUniQuery;
    usrprevposttemp: TUniQuery;
    usr1: TUniQuery;
    usrforumdata: TUniQuery;
    usrprevusertemp: TUniQuery;
    usrfieldres: TUniQuery;
    MySQLUniProvider1: TMySQLUniProvider;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DBEngine: TDBEngine;

implementation

{$R *.dfm}

end.
