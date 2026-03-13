
{*********************************************************}
{                                                         }
{                    XML Data Binding                     }
{                                                         }
{         Generated on: 24.2.2011 13:10:47                }
{       Generated from: J:\HdBackup\GamePlayerEmail.xml   }
{   Settings stored in: J:\HdBackup\GamePlayerEmail.xdb   }
{                                                         }
{*********************************************************}

unit GamePlayerEmail;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLPlayerMessageDBType = interface;
  IXMLAddressBookDBType = interface;
  IXMLAddressType = interface;
  IXMLAddressTypeList = interface;
  IXMLMessageType = interface;
  IXMLMessageTypeList = interface;
  IXMLFromType = interface;
  IXMLToType = interface;
  IXMLPlayerMailContextDataType = interface;
  IXMLFileAttachmentsType = interface;
  IXMLFileEntryType = interface;
  IXMLFileEntryTypeList = interface;

{ IXMLPlayerMessageDBType }

  IXMLPlayerMessageDBType = interface(IXMLNode)
    ['{63939AEC-5C76-4E59-B96C-BE96ABDC7CEB}']
    { Property Accessors }
    function Get_AddressBookDB: IXMLAddressBookDBType;
    function Get_Message: IXMLMessageTypeList;
    { Methods & Properties }
    property AddressBookDB: IXMLAddressBookDBType read Get_AddressBookDB;
    property Message: IXMLMessageTypeList read Get_Message;
  end;

{ IXMLAddressBookDBType }

  IXMLAddressBookDBType = interface(IXMLNodeCollection)
    ['{5FED3051-6A0E-4BE4-AF25-7C0208D23B5F}']
    { Property Accessors }
    function Get_Address(Index: Integer): IXMLAddressType;
    { Methods & Properties }
    function Add: IXMLAddressType;
    function Insert(const Index: Integer): IXMLAddressType;
    property Address[Index: Integer]: IXMLAddressType read Get_Address; default;
  end;

{ IXMLAddressType }

  IXMLAddressType = interface(IXMLNode)
    ['{2FA8F880-1F68-4BE3-AA65-2BA9EC8E69DB}']
    { Property Accessors }
    function Get_Displayname: WideString;
    function Get_EmailTarget: WideString;
    function Get_PersonAttachedTo: WideString;
    function Get_AttachmentCategory: WideString;
    procedure Set_Displayname(Value: WideString);
    procedure Set_EmailTarget(Value: WideString);
    procedure Set_PersonAttachedTo(Value: WideString);
    procedure Set_AttachmentCategory(Value: WideString);
    { Methods & Properties }
    property Displayname: WideString read Get_Displayname write Set_Displayname;
    property EmailTarget: WideString read Get_EmailTarget write Set_EmailTarget;
    property PersonAttachedTo: WideString read Get_PersonAttachedTo write Set_PersonAttachedTo;
    property AttachmentCategory: WideString read Get_AttachmentCategory write Set_AttachmentCategory;
  end;

{ IXMLAddressTypeList }

  IXMLAddressTypeList = interface(IXMLNodeCollection)
    ['{9E618518-B524-4D55-BAC9-50BDC8B99DA2}']
    { Methods & Properties }
    function Add: IXMLAddressType;
    function Insert(const Index: Integer): IXMLAddressType;
    function Get_Item(Index: Integer): IXMLAddressType;
    property Items[Index: Integer]: IXMLAddressType read Get_Item; default;
  end;

{ IXMLMessageType }

  IXMLMessageType = interface(IXMLNode)
    ['{9282F8B9-325B-4D6E-8F23-8BE66F41C268}']
    { Property Accessors }
    function Get_From: IXMLFromType;
    function Get_To_: IXMLToType;
    function Get_Subject: WideString;
    function Get_Folder: WideString;
    function Get_PlayerMailContextData: IXMLPlayerMailContextDataType;
    function Get_SongAttachment: WideString;
    function Get_ReleaseAttachment: WideString;
    function Get_FileAttachments: IXMLFileAttachmentsType;
    function Get_MessageBody: WideString;
    function Get_SendDate: WideString;
    function Get_IsRead: Boolean;
    procedure Set_Subject(Value: WideString);
    procedure Set_Folder(Value: WideString);
    procedure Set_SongAttachment(Value: WideString);
    procedure Set_ReleaseAttachment(Value: WideString);
    procedure Set_MessageBody(Value: WideString);
    procedure Set_SendDate(Value: WideString);
    procedure Set_IsRead(Value: Boolean);
    { Methods & Properties }
    property From: IXMLFromType read Get_From;
    property To_: IXMLToType read Get_To_;
    property Subject: WideString read Get_Subject write Set_Subject;
    property Folder: WideString read Get_Folder write Set_Folder;
    property PlayerMailContextData: IXMLPlayerMailContextDataType read Get_PlayerMailContextData;
    property SongAttachment: WideString read Get_SongAttachment write Set_SongAttachment;
    property ReleaseAttachment: WideString read Get_ReleaseAttachment write Set_ReleaseAttachment;
    property FileAttachments: IXMLFileAttachmentsType read Get_FileAttachments;
    property MessageBody: WideString read Get_MessageBody write Set_MessageBody;
    property SendDate: WideString read Get_SendDate write Set_SendDate;
    property IsRead: Boolean read Get_IsRead write Set_IsRead;
  end;

{ IXMLMessageTypeList }

  IXMLMessageTypeList = interface(IXMLNodeCollection)
    ['{9318F6E1-491B-47EE-9960-45B14C530B83}']
    { Methods & Properties }
    function Add: IXMLMessageType;
    function Insert(const Index: Integer): IXMLMessageType;
    function Get_Item(Index: Integer): IXMLMessageType;
    property Items[Index: Integer]: IXMLMessageType read Get_Item; default;
  end;

{ IXMLFromType }

  IXMLFromType = interface(IXMLNode)
    ['{561DCD0A-638B-4A19-A7F0-876A22BC675C}']
    { Property Accessors }
    function Get_Email: WideString;
    procedure Set_Email(Value: WideString);
    { Methods & Properties }
    property Email: WideString read Get_Email write Set_Email;
  end;

{ IXMLToType }

  IXMLToType = interface(IXMLNode)
    ['{7B2DCFFC-1B54-4365-B804-089679DD59F4}']
    { Property Accessors }
    function Get_Email: WideString;
    procedure Set_Email(Value: WideString);
    { Methods & Properties }
    property Email: WideString read Get_Email write Set_Email;
  end;

{ IXMLPlayerMailContextDataType }

  IXMLPlayerMailContextDataType = interface(IXMLNode)
    ['{7263E4F8-1E1D-48BE-95BA-366C4ACC13A2}']
    { Property Accessors }
    function Get_MailType: WideString;
    function Get_SongUID: WideString;
    procedure Set_MailType(Value: WideString);
    procedure Set_SongUID(Value: WideString);
    { Methods & Properties }
    property MailType: WideString read Get_MailType write Set_MailType;
    property SongUID: WideString read Get_SongUID write Set_SongUID;
  end;

{ IXMLFileAttachmentsType }

  IXMLFileAttachmentsType = interface(IXMLNodeCollection)
    ['{23FF4B7C-A47C-4B41-883A-2513A488077B}']
    { Property Accessors }
    function Get_FileEntry(Index: Integer): IXMLFileEntryType;
    { Methods & Properties }
    function Add: IXMLFileEntryType;
    function Insert(const Index: Integer): IXMLFileEntryType;
    property FileEntry[Index: Integer]: IXMLFileEntryType read Get_FileEntry; default;
  end;

{ IXMLFileEntryType }

  IXMLFileEntryType = interface(IXMLNode)
    ['{1E9ECE17-10F9-4CBD-AD47-C77EBB496D35}']
    { Property Accessors }
    function Get_Ftype: WideString;
    function Get_Fsize: Integer;
    procedure Set_Ftype(Value: WideString);
    procedure Set_Fsize(Value: Integer);
    { Methods & Properties }
    property Ftype: WideString read Get_Ftype write Set_Ftype;
    property Fsize: Integer read Get_Fsize write Set_Fsize;
  end;

{ IXMLFileEntryTypeList }

  IXMLFileEntryTypeList = interface(IXMLNodeCollection)
    ['{5F6DD577-0F15-424F-B572-BE2873D49BBB}']
    { Methods & Properties }
    function Add: IXMLFileEntryType;
    function Insert(const Index: Integer): IXMLFileEntryType;
    function Get_Item(Index: Integer): IXMLFileEntryType;
    property Items[Index: Integer]: IXMLFileEntryType read Get_Item; default;
  end;

{ Forward Decls }

  TXMLPlayerMessageDBType = class;
  TXMLAddressBookDBType = class;
  TXMLAddressType = class;
  TXMLAddressTypeList = class;
  TXMLMessageType = class;
  TXMLMessageTypeList = class;
  TXMLFromType = class;
  TXMLToType = class;
  TXMLPlayerMailContextDataType = class;
  TXMLFileAttachmentsType = class;
  TXMLFileEntryType = class;
  TXMLFileEntryTypeList = class;

{ TXMLPlayerMessageDBType }

  TXMLPlayerMessageDBType = class(TXMLNode, IXMLPlayerMessageDBType)
  private
    FMessage: IXMLMessageTypeList;
  protected
    { IXMLPlayerMessageDBType }
    function Get_AddressBookDB: IXMLAddressBookDBType;
    function Get_Message: IXMLMessageTypeList;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAddressBookDBType }

  TXMLAddressBookDBType = class(TXMLNodeCollection, IXMLAddressBookDBType)
  protected
    { IXMLAddressBookDBType }
    function Get_Address(Index: Integer): IXMLAddressType;
    function Add: IXMLAddressType;
    function Insert(const Index: Integer): IXMLAddressType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAddressType }

  TXMLAddressType = class(TXMLNode, IXMLAddressType)
  protected
    { IXMLAddressType }
    function Get_Displayname: WideString;
    function Get_EmailTarget: WideString;
    function Get_PersonAttachedTo: WideString;
    function Get_AttachmentCategory: WideString;
    procedure Set_Displayname(Value: WideString);
    procedure Set_EmailTarget(Value: WideString);
    procedure Set_PersonAttachedTo(Value: WideString);
    procedure Set_AttachmentCategory(Value: WideString);
  end;

{ TXMLAddressTypeList }

  TXMLAddressTypeList = class(TXMLNodeCollection, IXMLAddressTypeList)
  protected
    { IXMLAddressTypeList }
    function Add: IXMLAddressType;
    function Insert(const Index: Integer): IXMLAddressType;
    function Get_Item(Index: Integer): IXMLAddressType;
  end;

{ TXMLMessageType }

  TXMLMessageType = class(TXMLNode, IXMLMessageType)
  protected
    { IXMLMessageType }
    function Get_From: IXMLFromType;
    function Get_To_: IXMLToType;
    function Get_Subject: WideString;
    function Get_Folder: WideString;
    function Get_PlayerMailContextData: IXMLPlayerMailContextDataType;
    function Get_SongAttachment: WideString;
    function Get_ReleaseAttachment: WideString;
    function Get_FileAttachments: IXMLFileAttachmentsType;
    function Get_MessageBody: WideString;
    function Get_SendDate: WideString;
    function Get_IsRead: Boolean;
    procedure Set_Subject(Value: WideString);
    procedure Set_Folder(Value: WideString);
    procedure Set_SongAttachment(Value: WideString);
    procedure Set_ReleaseAttachment(Value: WideString);
    procedure Set_MessageBody(Value: WideString);
    procedure Set_SendDate(Value: WideString);
    procedure Set_IsRead(Value: Boolean);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMessageTypeList }

  TXMLMessageTypeList = class(TXMLNodeCollection, IXMLMessageTypeList)
  protected
    { IXMLMessageTypeList }
    function Add: IXMLMessageType;
    function Insert(const Index: Integer): IXMLMessageType;
    function Get_Item(Index: Integer): IXMLMessageType;
  end;

{ TXMLFromType }

  TXMLFromType = class(TXMLNode, IXMLFromType)
  protected
    { IXMLFromType }
    function Get_Email: WideString;
    procedure Set_Email(Value: WideString);
  end;

{ TXMLToType }

  TXMLToType = class(TXMLNode, IXMLToType)
  protected
    { IXMLToType }
    function Get_Email: WideString;
    procedure Set_Email(Value: WideString);
  end;

{ TXMLPlayerMailContextDataType }

  TXMLPlayerMailContextDataType = class(TXMLNode, IXMLPlayerMailContextDataType)
  protected
    { IXMLPlayerMailContextDataType }
    function Get_MailType: WideString;
    function Get_SongUID: WideString;
    procedure Set_MailType(Value: WideString);
    procedure Set_SongUID(Value: WideString);
  end;

{ TXMLFileAttachmentsType }

  TXMLFileAttachmentsType = class(TXMLNodeCollection, IXMLFileAttachmentsType)
  protected
    { IXMLFileAttachmentsType }
    function Get_FileEntry(Index: Integer): IXMLFileEntryType;
    function Add: IXMLFileEntryType;
    function Insert(const Index: Integer): IXMLFileEntryType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFileEntryType }

  TXMLFileEntryType = class(TXMLNode, IXMLFileEntryType)
  protected
    { IXMLFileEntryType }
    function Get_Ftype: WideString;
    function Get_Fsize: Integer;
    procedure Set_Ftype(Value: WideString);
    procedure Set_Fsize(Value: Integer);
  end;

{ TXMLFileEntryTypeList }

  TXMLFileEntryTypeList = class(TXMLNodeCollection, IXMLFileEntryTypeList)
  protected
    { IXMLFileEntryTypeList }
    function Add: IXMLFileEntryType;
    function Insert(const Index: Integer): IXMLFileEntryType;
    function Get_Item(Index: Integer): IXMLFileEntryType;
  end;

{ Global Functions }

function GetPlayerMessageDB(Doc: IXMLDocument): IXMLPlayerMessageDBType;
function LoadPlayerMessageDB(const FileName: WideString): IXMLPlayerMessageDBType;
function NewPlayerMessageDB: IXMLPlayerMessageDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetPlayerMessageDB(Doc: IXMLDocument): IXMLPlayerMessageDBType;
begin
  Result := Doc.GetDocBinding('PlayerMessageDB', TXMLPlayerMessageDBType, TargetNamespace) as IXMLPlayerMessageDBType;
end;

function LoadPlayerMessageDB(const FileName: WideString): IXMLPlayerMessageDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('PlayerMessageDB', TXMLPlayerMessageDBType, TargetNamespace) as IXMLPlayerMessageDBType;
end;

function NewPlayerMessageDB: IXMLPlayerMessageDBType;
begin
  Result := NewXMLDocument.GetDocBinding('PlayerMessageDB', TXMLPlayerMessageDBType, TargetNamespace) as IXMLPlayerMessageDBType;
end;

{ TXMLPlayerMessageDBType }

procedure TXMLPlayerMessageDBType.AfterConstruction;
begin
  RegisterChildNode('AddressBookDB', TXMLAddressBookDBType);
  RegisterChildNode('Message', TXMLMessageType);
  FMessage := CreateCollection(TXMLMessageTypeList, IXMLMessageType, 'Message') as IXMLMessageTypeList;
  inherited;
end;

function TXMLPlayerMessageDBType.Get_AddressBookDB: IXMLAddressBookDBType;
begin
  Result := ChildNodes['AddressBookDB'] as IXMLAddressBookDBType;
end;

function TXMLPlayerMessageDBType.Get_Message: IXMLMessageTypeList;
begin
  Result := FMessage;
end;

{ TXMLAddressBookDBType }

procedure TXMLAddressBookDBType.AfterConstruction;
begin
  RegisterChildNode('Address', TXMLAddressType);
  ItemTag := 'Address';
  ItemInterface := IXMLAddressType;
  inherited;
end;

function TXMLAddressBookDBType.Get_Address(Index: Integer): IXMLAddressType;
begin
  Result := List[Index] as IXMLAddressType;
end;

function TXMLAddressBookDBType.Add: IXMLAddressType;
begin
  Result := AddItem(-1) as IXMLAddressType;
end;

function TXMLAddressBookDBType.Insert(const Index: Integer): IXMLAddressType;
begin
  Result := AddItem(Index) as IXMLAddressType;
end;

{ TXMLAddressType }

function TXMLAddressType.Get_Displayname: WideString;
begin
  Result := ChildNodes['Displayname'].Text;
end;

procedure TXMLAddressType.Set_Displayname(Value: WideString);
begin
  ChildNodes['Displayname'].NodeValue := Value;
end;

function TXMLAddressType.Get_EmailTarget: WideString;
begin
  Result := ChildNodes['EmailTarget'].Text;
end;

procedure TXMLAddressType.Set_EmailTarget(Value: WideString);
begin
  ChildNodes['EmailTarget'].NodeValue := Value;
end;

function TXMLAddressType.Get_PersonAttachedTo: WideString;
begin
  Result := ChildNodes['PersonAttachedTo'].Text;
end;

procedure TXMLAddressType.Set_PersonAttachedTo(Value: WideString);
begin
  ChildNodes['PersonAttachedTo'].NodeValue := Value;
end;

function TXMLAddressType.Get_AttachmentCategory: WideString;
begin
  Result := ChildNodes['AttachmentCategory'].Text;
end;

procedure TXMLAddressType.Set_AttachmentCategory(Value: WideString);
begin
  ChildNodes['AttachmentCategory'].NodeValue := Value;
end;

{ TXMLAddressTypeList }

function TXMLAddressTypeList.Add: IXMLAddressType;
begin
  Result := AddItem(-1) as IXMLAddressType;
end;

function TXMLAddressTypeList.Insert(const Index: Integer): IXMLAddressType;
begin
  Result := AddItem(Index) as IXMLAddressType;
end;
function TXMLAddressTypeList.Get_Item(Index: Integer): IXMLAddressType;
begin
  Result := List[Index] as IXMLAddressType;
end;

{ TXMLMessageType }

procedure TXMLMessageType.AfterConstruction;
begin
  RegisterChildNode('From', TXMLFromType);
  RegisterChildNode('To', TXMLToType);
  RegisterChildNode('PlayerMailContextData', TXMLPlayerMailContextDataType);
  RegisterChildNode('FileAttachments', TXMLFileAttachmentsType);
  inherited;
end;

function TXMLMessageType.Get_From: IXMLFromType;
begin
  Result := ChildNodes['From'] as IXMLFromType;
end;

function TXMLMessageType.Get_To_: IXMLToType;
begin
  Result := ChildNodes['To'] as IXMLToType;
end;

function TXMLMessageType.Get_Subject: WideString;
begin
  Result := ChildNodes['Subject'].Text;
end;

procedure TXMLMessageType.Set_Subject(Value: WideString);
begin
  ChildNodes['Subject'].NodeValue := Value;
end;

function TXMLMessageType.Get_Folder: WideString;
begin
  Result := ChildNodes['Folder'].Text;
end;

procedure TXMLMessageType.Set_Folder(Value: WideString);
begin
  ChildNodes['Folder'].NodeValue := Value;
end;

function TXMLMessageType.Get_PlayerMailContextData: IXMLPlayerMailContextDataType;
begin
  Result := ChildNodes['PlayerMailContextData'] as IXMLPlayerMailContextDataType;
end;

function TXMLMessageType.Get_SongAttachment: WideString;
begin
  Result := ChildNodes['SongAttachment'].Text;
end;

procedure TXMLMessageType.Set_SongAttachment(Value: WideString);
begin
  ChildNodes['SongAttachment'].NodeValue := Value;
end;

function TXMLMessageType.Get_ReleaseAttachment: WideString;
begin
  Result := ChildNodes['ReleaseAttachment'].Text;
end;

procedure TXMLMessageType.Set_ReleaseAttachment(Value: WideString);
begin
  ChildNodes['ReleaseAttachment'].NodeValue := Value;
end;

function TXMLMessageType.Get_FileAttachments: IXMLFileAttachmentsType;
begin
  Result := ChildNodes['FileAttachments'] as IXMLFileAttachmentsType;
end;

function TXMLMessageType.Get_MessageBody: WideString;
begin
  Result := ChildNodes['MessageBody'].Text;
end;

procedure TXMLMessageType.Set_MessageBody(Value: WideString);
begin
  ChildNodes['MessageBody'].NodeValue := Value;
end;

function TXMLMessageType.Get_SendDate: WideString;
begin
  Result := ChildNodes['SendDate'].Text;
end;

procedure TXMLMessageType.Set_SendDate(Value: WideString);
begin
  ChildNodes['SendDate'].NodeValue := Value;
end;

function TXMLMessageType.Get_IsRead: Boolean;
begin
  Result := ChildNodes['IsRead'].NodeValue;
end;

procedure TXMLMessageType.Set_IsRead(Value: Boolean);
begin
  ChildNodes['IsRead'].NodeValue := Value;
end;

{ TXMLMessageTypeList }

function TXMLMessageTypeList.Add: IXMLMessageType;
begin
  Result := AddItem(-1) as IXMLMessageType;
end;

function TXMLMessageTypeList.Insert(const Index: Integer): IXMLMessageType;
begin
  Result := AddItem(Index) as IXMLMessageType;
end;
function TXMLMessageTypeList.Get_Item(Index: Integer): IXMLMessageType;
begin
  Result := List[Index] as IXMLMessageType;
end;

{ TXMLFromType }

function TXMLFromType.Get_Email: WideString;
begin
  Result := AttributeNodes['e-mail'].Text;
end;

procedure TXMLFromType.Set_Email(Value: WideString);
begin
  SetAttribute('e-mail', Value);
end;

{ TXMLToType }

function TXMLToType.Get_Email: WideString;
begin
  Result := AttributeNodes['e-mail'].Text;
end;

procedure TXMLToType.Set_Email(Value: WideString);
begin
  SetAttribute('e-mail', Value);
end;

{ TXMLPlayerMailContextDataType }

function TXMLPlayerMailContextDataType.Get_MailType: WideString;
begin
  Result := ChildNodes['MailType'].Text;
end;

procedure TXMLPlayerMailContextDataType.Set_MailType(Value: WideString);
begin
  ChildNodes['MailType'].NodeValue := Value;
end;

function TXMLPlayerMailContextDataType.Get_SongUID: WideString;
begin
  Result := ChildNodes['SongUID'].Text;
end;

procedure TXMLPlayerMailContextDataType.Set_SongUID(Value: WideString);
begin
  ChildNodes['SongUID'].NodeValue := Value;
end;

{ TXMLFileAttachmentsType }

procedure TXMLFileAttachmentsType.AfterConstruction;
begin
  RegisterChildNode('FileEntry', TXMLFileEntryType);
  ItemTag := 'FileEntry';
  ItemInterface := IXMLFileEntryType;
  inherited;
end;

function TXMLFileAttachmentsType.Get_FileEntry(Index: Integer): IXMLFileEntryType;
begin
  Result := List[Index] as IXMLFileEntryType;
end;

function TXMLFileAttachmentsType.Add: IXMLFileEntryType;
begin
  Result := AddItem(-1) as IXMLFileEntryType;
end;

function TXMLFileAttachmentsType.Insert(const Index: Integer): IXMLFileEntryType;
begin
  Result := AddItem(Index) as IXMLFileEntryType;
end;

{ TXMLFileEntryType }

function TXMLFileEntryType.Get_Ftype: WideString;
begin
  Result := AttributeNodes['ftype'].Text;
end;

procedure TXMLFileEntryType.Set_Ftype(Value: WideString);
begin
  SetAttribute('ftype', Value);
end;

function TXMLFileEntryType.Get_Fsize: Integer;
begin
  Result := AttributeNodes['fsize'].NodeValue;
end;

procedure TXMLFileEntryType.Set_Fsize(Value: Integer);
begin
  SetAttribute('fsize', Value);
end;

{ TXMLFileEntryTypeList }

function TXMLFileEntryTypeList.Add: IXMLFileEntryType;
begin
  Result := AddItem(-1) as IXMLFileEntryType;
end;

function TXMLFileEntryTypeList.Insert(const Index: Integer): IXMLFileEntryType;
begin
  Result := AddItem(Index) as IXMLFileEntryType;
end;
function TXMLFileEntryTypeList.Get_Item(Index: Integer): IXMLFileEntryType;
begin
  Result := List[Index] as IXMLFileEntryType;
end;

end. 