
{***********************************************************************************************************}
{                                                                                                           }
{                                             XML Data Binding                                              }
{                                                                                                           }
{         Generated on: 27.5.2009 22:18:39                                                                  }
{       Generated from: C:\CodeProjects\ElektroMania\data\Web\Miscellaneous\leethaxors\Template\Users.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\Web\Miscellaneous\leethaxors\Template\Users.xdb   }
{                                                                                                           }
{***********************************************************************************************************}

unit BlogUsers;

interface

uses xmldom, XMLDoc, XMLIntf;

type

{ Forward Decls }

  IXMLCMSUserDBType = interface;
  IXMLUserType = interface;
  IXMLUserTypeList = interface;

{ IXMLCMSUserDBType }

  IXMLCMSUserDBType = interface(IXMLNodeCollection)
    ['{7D352146-16B2-4F18-898A-5D45A7C40E6B}']
    { Property Accessors }
    function Get_User(Index: Integer): IXMLUserType;
    { Methods & Properties }
    function Add: IXMLUserType;
    function Insert(const Index: Integer): IXMLUserType;
    property User[Index: Integer]: IXMLUserType read Get_User; default;
  end;

{ IXMLUserType }

  IXMLUserType = interface(IXMLNode)
    ['{908E113D-61F6-4C0F-9C7B-32573A3D0F83}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Userlevel: WideString;
    function Get_Registered: WideString;
    function Get_FirstName: WideString;
    function Get_LastName: WideString;
    function Get_BirthDate: WideString;
    function Get_Location: WideString;
    function Get_ProfileText: WideString;
    procedure Set_Name(Value: WideString);
    procedure Set_Userlevel(Value: WideString);
    procedure Set_Registered(Value: WideString);
    procedure Set_FirstName(Value: WideString);
    procedure Set_LastName(Value: WideString);
    procedure Set_BirthDate(Value: WideString);
    procedure Set_Location(Value: WideString);
    procedure Set_ProfileText(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property Userlevel: WideString read Get_Userlevel write Set_Userlevel;
    property Registered: WideString read Get_Registered write Set_Registered;
    property FirstName: WideString read Get_FirstName write Set_FirstName;
    property LastName: WideString read Get_LastName write Set_LastName;
    property BirthDate: WideString read Get_BirthDate write Set_BirthDate;
    property Location: WideString read Get_Location write Set_Location;
    property ProfileText: WideString read Get_ProfileText write Set_ProfileText;
  end;

{ IXMLUserTypeList }

  IXMLUserTypeList = interface(IXMLNodeCollection)
    ['{811B6D55-788D-45D8-9643-AB29CCBC9B6F}']
    { Methods & Properties }
    function Add: IXMLUserType;
    function Insert(const Index: Integer): IXMLUserType;
    function Get_Item(Index: Integer): IXMLUserType;
    property Items[Index: Integer]: IXMLUserType read Get_Item; default;
  end;

{ Forward Decls }

  TXMLCMSUserDBType = class;
  TXMLUserType = class;
  TXMLUserTypeList = class;

{ TXMLCMSUserDBType }

  TXMLCMSUserDBType = class(TXMLNodeCollection, IXMLCMSUserDBType)
  protected
    { IXMLCMSUserDBType }
    function Get_User(Index: Integer): IXMLUserType;
    function Add: IXMLUserType;
    function Insert(const Index: Integer): IXMLUserType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLUserType }

  TXMLUserType = class(TXMLNode, IXMLUserType)
  protected
    { IXMLUserType }
    function Get_Name: WideString;
    function Get_Userlevel: WideString;
    function Get_Registered: WideString;
    function Get_FirstName: WideString;
    function Get_LastName: WideString;
    function Get_BirthDate: WideString;
    function Get_Location: WideString;
    function Get_ProfileText: WideString;
    procedure Set_Name(Value: WideString);
    procedure Set_Userlevel(Value: WideString);
    procedure Set_Registered(Value: WideString);
    procedure Set_FirstName(Value: WideString);
    procedure Set_LastName(Value: WideString);
    procedure Set_BirthDate(Value: WideString);
    procedure Set_Location(Value: WideString);
    procedure Set_ProfileText(Value: WideString);
  end;

{ TXMLUserTypeList }

  TXMLUserTypeList = class(TXMLNodeCollection, IXMLUserTypeList)
  protected
    { IXMLUserTypeList }
    function Add: IXMLUserType;
    function Insert(const Index: Integer): IXMLUserType;
    function Get_Item(Index: Integer): IXMLUserType;
  end;

{ Global Functions }

function GetCMSUserDB(Doc: IXMLDocument): IXMLCMSUserDBType;
function LoadCMSUserDB(const FileName: WideString): IXMLCMSUserDBType;
function NewCMSUserDB: IXMLCMSUserDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetCMSUserDB(Doc: IXMLDocument): IXMLCMSUserDBType;
begin
  Result := Doc.GetDocBinding('CMSUserDB', TXMLCMSUserDBType, TargetNamespace) as IXMLCMSUserDBType;
end;

function LoadCMSUserDB(const FileName: WideString): IXMLCMSUserDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('CMSUserDB', TXMLCMSUserDBType, TargetNamespace) as IXMLCMSUserDBType;
end;

function NewCMSUserDB: IXMLCMSUserDBType;
begin
  Result := NewXMLDocument.GetDocBinding('CMSUserDB', TXMLCMSUserDBType, TargetNamespace) as IXMLCMSUserDBType;
end;

{ TXMLCMSUserDBType }

procedure TXMLCMSUserDBType.AfterConstruction;
begin
  RegisterChildNode('User', TXMLUserType);
  ItemTag := 'User';
  ItemInterface := IXMLUserType;
  inherited;
end;

function TXMLCMSUserDBType.Get_User(Index: Integer): IXMLUserType;
begin
  Result := List[Index] as IXMLUserType;
end;

function TXMLCMSUserDBType.Add: IXMLUserType;
begin
  Result := AddItem(-1) as IXMLUserType;
end;

function TXMLCMSUserDBType.Insert(const Index: Integer): IXMLUserType;
begin
  Result := AddItem(Index) as IXMLUserType;
end;

{ TXMLUserType }

function TXMLUserType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLUserType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLUserType.Get_Userlevel: WideString;
begin
  Result := ChildNodes['Userlevel'].Text;
end;

procedure TXMLUserType.Set_Userlevel(Value: WideString);
begin
  ChildNodes['Userlevel'].NodeValue := Value;
end;

function TXMLUserType.Get_Registered: WideString;
begin
  Result := ChildNodes['Registered'].Text;
end;

procedure TXMLUserType.Set_Registered(Value: WideString);
begin
  ChildNodes['Registered'].NodeValue := Value;
end;

function TXMLUserType.Get_FirstName: WideString;
begin
  Result := ChildNodes['FirstName'].Text;
end;

procedure TXMLUserType.Set_FirstName(Value: WideString);
begin
  ChildNodes['FirstName'].NodeValue := Value;
end;

function TXMLUserType.Get_LastName: WideString;
begin
  Result := ChildNodes['LastName'].Text;
end;

procedure TXMLUserType.Set_LastName(Value: WideString);
begin
  ChildNodes['LastName'].NodeValue := Value;
end;

function TXMLUserType.Get_BirthDate: WideString;
begin
  Result := ChildNodes['BirthDate'].Text;
end;

procedure TXMLUserType.Set_BirthDate(Value: WideString);
begin
  ChildNodes['BirthDate'].NodeValue := Value;
end;

function TXMLUserType.Get_Location: WideString;
begin
  Result := ChildNodes['Location'].Text;
end;

procedure TXMLUserType.Set_Location(Value: WideString);
begin
  ChildNodes['Location'].NodeValue := Value;
end;

function TXMLUserType.Get_ProfileText: WideString;
begin
  Result := ChildNodes['ProfileText'].Text;
end;

procedure TXMLUserType.Set_ProfileText(Value: WideString);
begin
  ChildNodes['ProfileText'].NodeValue := Value;
end;

{ TXMLUserTypeList }

function TXMLUserTypeList.Add: IXMLUserType;
begin
  Result := AddItem(-1) as IXMLUserType;
end;

function TXMLUserTypeList.Insert(const Index: Integer): IXMLUserType;
begin
  Result := AddItem(Index) as IXMLUserType;
end;
function TXMLUserTypeList.Get_Item(Index: Integer): IXMLUserType;
begin
  Result := List[Index] as IXMLUserType;
end;

end.