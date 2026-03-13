
{*************************************************************************************}
{                                                                                     }
{                                  XML Data Binding                                   }
{                                                                                     }
{         Generated on: 6.5.2008 16:40:43                                             }
{       Generated from: C:\CodeProjects\ElektroMania\data\SaveGame\SaveGameInfo.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\SaveGame\SaveGameInfo.xdb   }
{                                                                                     }
{*************************************************************************************}

unit SaveGameInfo;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLSaveGameInfoDBType = interface;

{ IXMLSaveGameInfoDBType }

  IXMLSaveGameInfoDBType = interface(IXMLNode)
    ['{6C5BA5CF-AD05-420D-BC34-56128FAE960B}']
    { Property Accessors }
    function Get_Version: WideString;
    function Get_GameDescription: WideString;
    function Get_CharacterName: WideString;
    function Get_CharacterBand: WideString;
    function Get_GameDate: WideString;
    function Get_GameSavedDate: WideString;
    function Get_Cash: Integer;
    procedure Set_Version(Value: WideString);
    procedure Set_GameDescription(Value: WideString);
    procedure Set_CharacterName(Value: WideString);
    procedure Set_CharacterBand(Value: WideString);
    procedure Set_GameDate(Value: WideString);
    procedure Set_GameSavedDate(Value: WideString);
    procedure Set_Cash(Value: Integer);
    { Methods & Properties }
    property Version: WideString read Get_Version write Set_Version;
    property GameDescription: WideString read Get_GameDescription write Set_GameDescription;
    property CharacterName: WideString read Get_CharacterName write Set_CharacterName;
    property CharacterBand: WideString read Get_CharacterBand write Set_CharacterBand;
    property GameDate: WideString read Get_GameDate write Set_GameDate;
    property GameSavedDate: WideString read Get_GameSavedDate write Set_GameSavedDate;
    property Cash: Integer read Get_Cash write Set_Cash;
  end;

{ Forward Decls }

  TXMLSaveGameInfoDBType = class;

{ TXMLSaveGameInfoDBType }

  TXMLSaveGameInfoDBType = class(TXMLNode, IXMLSaveGameInfoDBType)
  protected
    { IXMLSaveGameInfoDBType }
    function Get_Version: WideString;
    function Get_GameDescription: WideString;
    function Get_CharacterName: WideString;
    function Get_CharacterBand: WideString;
    function Get_GameDate: WideString;
    function Get_GameSavedDate: WideString;
    function Get_Cash: Integer;
    procedure Set_Version(Value: WideString);
    procedure Set_GameDescription(Value: WideString);
    procedure Set_CharacterName(Value: WideString);
    procedure Set_CharacterBand(Value: WideString);
    procedure Set_GameDate(Value: WideString);
    procedure Set_GameSavedDate(Value: WideString);
    procedure Set_Cash(Value: Integer);
  end;

{ Global Functions }

function GetSaveGameInfoDB(Doc: IXMLDocument): IXMLSaveGameInfoDBType;
function LoadSaveGameInfoDB(const FileName: WideString): IXMLSaveGameInfoDBType;
function NewSaveGameInfoDB: IXMLSaveGameInfoDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetSaveGameInfoDB(Doc: IXMLDocument): IXMLSaveGameInfoDBType;
begin
  Result := Doc.GetDocBinding('SaveGameInfoDB', TXMLSaveGameInfoDBType, TargetNamespace) as IXMLSaveGameInfoDBType;
end;

function LoadSaveGameInfoDB(const FileName: WideString): IXMLSaveGameInfoDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('SaveGameInfoDB', TXMLSaveGameInfoDBType, TargetNamespace) as IXMLSaveGameInfoDBType;
end;

function NewSaveGameInfoDB: IXMLSaveGameInfoDBType;
begin
  Result := NewXMLDocument.GetDocBinding('SaveGameInfoDB', TXMLSaveGameInfoDBType, TargetNamespace) as IXMLSaveGameInfoDBType;
end;

{ TXMLSaveGameInfoDBType }

function TXMLSaveGameInfoDBType.Get_Version: WideString;
begin
  Result := AttributeNodes['version'].Text;
end;

procedure TXMLSaveGameInfoDBType.Set_Version(Value: WideString);
begin
  SetAttribute('version', Value);
end;

function TXMLSaveGameInfoDBType.Get_GameDescription: WideString;
begin
  Result := ChildNodes['GameDescription'].Text;
end;

procedure TXMLSaveGameInfoDBType.Set_GameDescription(Value: WideString);
begin
  ChildNodes['GameDescription'].NodeValue := Value;
end;

function TXMLSaveGameInfoDBType.Get_CharacterName: WideString;
begin
  Result := ChildNodes['CharacterName'].Text;
end;

procedure TXMLSaveGameInfoDBType.Set_CharacterName(Value: WideString);
begin
  ChildNodes['CharacterName'].NodeValue := Value;
end;

function TXMLSaveGameInfoDBType.Get_CharacterBand: WideString;
begin
  Result := ChildNodes['CharacterBand'].Text;
end;

procedure TXMLSaveGameInfoDBType.Set_CharacterBand(Value: WideString);
begin
  ChildNodes['CharacterBand'].NodeValue := Value;
end;

function TXMLSaveGameInfoDBType.Get_GameDate: WideString;
begin
  Result := ChildNodes['GameDate'].Text;
end;

procedure TXMLSaveGameInfoDBType.Set_GameDate(Value: WideString);
begin
  ChildNodes['GameDate'].NodeValue := Value;
end;

function TXMLSaveGameInfoDBType.Get_GameSavedDate: WideString;
begin
  Result := ChildNodes['GameSavedDate'].Text;
end;

procedure TXMLSaveGameInfoDBType.Set_GameSavedDate(Value: WideString);
begin
  ChildNodes['GameSavedDate'].NodeValue := Value;
end;

function TXMLSaveGameInfoDBType.Get_Cash: Integer;
begin
  Result := ChildNodes['Cash'].NodeValue;
end;

procedure TXMLSaveGameInfoDBType.Set_Cash(Value: Integer);
begin
  ChildNodes['Cash'].NodeValue := Value;
end;

end. 