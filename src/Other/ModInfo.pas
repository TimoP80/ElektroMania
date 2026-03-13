
{*********************************************************************************}
{                                                                                 }
{                                XML Data Binding                                 }
{                                                                                 }
{         Generated on: 10.6.2009 21:39:29                                        }
{       Generated from: C:\CodeProjects\ElektroMania\data\Mods\base\ModInfo.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\Mods\base\ModInfo.xdb   }
{                                                                                 }
{*********************************************************************************}

unit ModInfo;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLModInfoDBType = interface;

{ IXMLModInfoDBType }

  IXMLModInfoDBType = interface(IXMLNode)
    ['{41444A0E-786D-404C-8674-741CB25B36B3}']
    { Property Accessors }
    function Get_Title: WideString;
    function Get_Author: WideString;
    function Get_ModPic: WideString;
    function Get_Description: WideString;
    procedure Set_Title(Value: WideString);
    procedure Set_Author(Value: WideString);
    procedure Set_ModPic(Value: WideString);
    procedure Set_Description(Value: WideString);
    { Methods & Properties }
    property Title: WideString read Get_Title write Set_Title;
    property Author: WideString read Get_Author write Set_Author;
    property ModPic: WideString read Get_ModPic write Set_ModPic;
    property Description: WideString read Get_Description write Set_Description;
  end;

{ Forward Decls }

  TXMLModInfoDBType = class;

{ TXMLModInfoDBType }

  TXMLModInfoDBType = class(TXMLNode, IXMLModInfoDBType)
  protected
    { IXMLModInfoDBType }
    function Get_Title: WideString;
    function Get_Author: WideString;
    function Get_ModPic: WideString;
    function Get_Description: WideString;
    procedure Set_Title(Value: WideString);
    procedure Set_Author(Value: WideString);
    procedure Set_ModPic(Value: WideString);
    procedure Set_Description(Value: WideString);
  end;

{ Global Functions }

function GetModInfoDB(Doc: IXMLDocument): IXMLModInfoDBType;
function LoadModInfoDB(const FileName: WideString): IXMLModInfoDBType;
function NewModInfoDB: IXMLModInfoDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetModInfoDB(Doc: IXMLDocument): IXMLModInfoDBType;
begin
  Result := Doc.GetDocBinding('ModInfoDB', TXMLModInfoDBType, TargetNamespace) as IXMLModInfoDBType;
end;

function LoadModInfoDB(const FileName: WideString): IXMLModInfoDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('ModInfoDB', TXMLModInfoDBType, TargetNamespace) as IXMLModInfoDBType;
end;

function NewModInfoDB: IXMLModInfoDBType;
begin
  Result := NewXMLDocument.GetDocBinding('ModInfoDB', TXMLModInfoDBType, TargetNamespace) as IXMLModInfoDBType;
end;

{ TXMLModInfoDBType }

function TXMLModInfoDBType.Get_Title: WideString;
begin
  Result := ChildNodes['Title'].Text;
end;

procedure TXMLModInfoDBType.Set_Title(Value: WideString);
begin
  ChildNodes['Title'].NodeValue := Value;
end;

function TXMLModInfoDBType.Get_Author: WideString;
begin
  Result := ChildNodes['Author'].Text;
end;

procedure TXMLModInfoDBType.Set_Author(Value: WideString);
begin
  ChildNodes['Author'].NodeValue := Value;
end;

function TXMLModInfoDBType.Get_ModPic: WideString;
begin
  Result := ChildNodes['ModPic'].Text;
end;

procedure TXMLModInfoDBType.Set_ModPic(Value: WideString);
begin
  ChildNodes['ModPic'].NodeValue := Value;
end;

function TXMLModInfoDBType.Get_Description: WideString;
begin
  Result := ChildNodes['Description'].Text;
end;

procedure TXMLModInfoDBType.Set_Description(Value: WideString);
begin
  ChildNodes['Description'].NodeValue := Value;
end;

end. 