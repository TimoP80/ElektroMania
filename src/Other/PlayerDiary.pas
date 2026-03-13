
{************************************************************************************}
{                                                                                    }
{                                  XML Data Binding                                  }
{                                                                                    }
{         Generated on: 10.5.2008 0:45:05                                            }
{       Generated from: C:\CodeProjects\ElektroMania\data\SaveGame\PlayerDiary.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\SaveGame\PlayerDiary.xdb   }
{                                                                                    }
{************************************************************************************}

unit PlayerDiary;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLPlayerDiaryDBType = interface;
  IXMLDayType = interface;

{ IXMLPlayerDiaryDBType }

  IXMLPlayerDiaryDBType = interface(IXMLNodeCollection)
    ['{2C8E9847-1ECA-4963-BCD5-6708C5391BA6}']
    { Property Accessors }
    function Get_Day(Index: Integer): IXMLDayType;
    { Methods & Properties }
    function Add: IXMLDayType;
    function Insert(const Index: Integer): IXMLDayType;
    property Day[Index: Integer]: IXMLDayType read Get_Day; default;
  end;

{ IXMLDayType }

  IXMLDayType = interface(IXMLNodeCollection)
    ['{C329D834-FA4E-459C-A42E-063A3C2D0622}']
    { Property Accessors }
    function Get_Date: WideString;
    function Get_Entry(Index: Integer): WideString;
    procedure Set_Date(Value: WideString);
    { Methods & Properties }
    function Add(const Entry: WideString): IXMLNode;
    function Insert(const Index: Integer; const Entry: WideString): IXMLNode;
    property Date: WideString read Get_Date write Set_Date;
    property Entry[Index: Integer]: WideString read Get_Entry; default;
  end;

{ Forward Decls }

  TXMLPlayerDiaryDBType = class;
  TXMLDayType = class;

{ TXMLPlayerDiaryDBType }

  TXMLPlayerDiaryDBType = class(TXMLNodeCollection, IXMLPlayerDiaryDBType)
  protected
    { IXMLPlayerDiaryDBType }
    function Get_Day(Index: Integer): IXMLDayType;
    function Add: IXMLDayType;
    function Insert(const Index: Integer): IXMLDayType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLDayType }

  TXMLDayType = class(TXMLNodeCollection, IXMLDayType)
  protected
    { IXMLDayType }
    function Get_Date: WideString;
    function Get_Entry(Index: Integer): WideString;
    procedure Set_Date(Value: WideString);
    function Add(const Entry: WideString): IXMLNode;
    function Insert(const Index: Integer; const Entry: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function GetPlayerDiaryDB(Doc: IXMLDocument): IXMLPlayerDiaryDBType;
function LoadPlayerDiaryDB(const FileName: WideString): IXMLPlayerDiaryDBType;
function NewPlayerDiaryDB: IXMLPlayerDiaryDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetPlayerDiaryDB(Doc: IXMLDocument): IXMLPlayerDiaryDBType;
begin
  Result := Doc.GetDocBinding('PlayerDiaryDB', TXMLPlayerDiaryDBType, TargetNamespace) as IXMLPlayerDiaryDBType;
end;

function LoadPlayerDiaryDB(const FileName: WideString): IXMLPlayerDiaryDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('PlayerDiaryDB', TXMLPlayerDiaryDBType, TargetNamespace) as IXMLPlayerDiaryDBType;
end;

function NewPlayerDiaryDB: IXMLPlayerDiaryDBType;
begin
  Result := NewXMLDocument.GetDocBinding('PlayerDiaryDB', TXMLPlayerDiaryDBType, TargetNamespace) as IXMLPlayerDiaryDBType;
end;

{ TXMLPlayerDiaryDBType }

procedure TXMLPlayerDiaryDBType.AfterConstruction;
begin
  RegisterChildNode('Day', TXMLDayType);
  ItemTag := 'Day';
  ItemInterface := IXMLDayType;
  inherited;
end;

function TXMLPlayerDiaryDBType.Get_Day(Index: Integer): IXMLDayType;
begin
  Result := List[Index] as IXMLDayType;
end;

function TXMLPlayerDiaryDBType.Add: IXMLDayType;
begin
  Result := AddItem(-1) as IXMLDayType;
end;

function TXMLPlayerDiaryDBType.Insert(const Index: Integer): IXMLDayType;
begin
  Result := AddItem(Index) as IXMLDayType;
end;

{ TXMLDayType }

procedure TXMLDayType.AfterConstruction;
begin
  ItemTag := 'Entry';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLDayType.Get_Date: WideString;
begin
  Result := AttributeNodes['date'].Text;
end;

procedure TXMLDayType.Set_Date(Value: WideString);
begin
  SetAttribute('date', Value);
end;

function TXMLDayType.Get_Entry(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLDayType.Add(const Entry: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Entry;
end;

function TXMLDayType.Insert(const Index: Integer; const Entry: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Entry;
end;

end. 