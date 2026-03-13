
{****************************************************************************************}
{                                                                                        }
{                                    XML Data Binding                                    }
{                                                                                        }
{         Generated on: 1.6.2016 22:07:14                                                }
{       Generated from: C:\CodeProjects\ElektroMania\src\devdata\HardwareEquipment.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\src\devdata\HardwareEquipment.xdb   }
{                                                                                        }
{****************************************************************************************}

unit HardwareEquipment;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLEquipmentDBType = interface;
  IXMLGearItemType = interface;
  IXMLPriceType = interface;
  IXMLPriceChangesType = interface;
  IXMLYearType = interface;
  IXMLEquipmentFlagsType = interface;
  IXMLProcessorDataType = interface;
  IXMLTechnologiesType = interface;
  IXMLComputerDataType = interface;
  IXMLHardDrivesType = interface;
  IXMLHDChannelType = interface;
  IXMLHDChannelTypeList = interface;
  IXMLOperatingSystemType = interface;
  IXMLMemoryBanksType = interface;
  IXMLSlotType = interface;
  IXMLSpeakerDataType = interface;
  IXMLFrequencyResponseType = interface;
  IXMLDisplayCardDataType = interface;
  IXMLSynthDataType = interface;
  IXMLFiltersType = interface;
  IXMLFilterType = interface;
  IXMLKeyboardType = interface;
  IXMLPresetMemoryType = interface;
  IXMLProgramBankType = interface;
  IXMLOscillatorsType = interface;
  IXMLOscType = interface;
  IXMLHDDataType = interface;
  IXMLMemoryDataType = interface;
  IXMLLatenciesType = interface;
  IXMLCategorizationType = interface;
  IXMLIOConnectorsType = interface;
  IXMLConnectorType = interface;
  IXMLAttachedHardwareType = interface;
  IXMLAttachmentType = interface;

{ IXMLEquipmentDBType }

  IXMLEquipmentDBType = interface(IXMLNodeCollection)
    ['{AB68E3B8-4679-42AF-9B39-73E8168C821F}']
    { Property Accessors }
    function Get_GearItem(Index: Integer): IXMLGearItemType;
    { Methods & Properties }
    function Add: IXMLGearItemType;
    function Insert(const Index: Integer): IXMLGearItemType;
    property GearItem[Index: Integer]: IXMLGearItemType read Get_GearItem; default;
  end;

{ IXMLGearItemType }

  IXMLGearItemType = interface(IXMLNode)
    ['{20E264A8-D781-44B6-8927-8244586E1EF9}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Price: IXMLPriceType;
    function Get_ManufacturingStart: Integer;
    function Get_ProductImage: WideString;
    function Get_ManufacturingEnd: Integer;
    function Get_SynthesisType: WideString;
    function Get_HasIOConnectors: Boolean;
    function Get_EquipmentFlags: IXMLEquipmentFlagsType;
    function Get_HasAttachedHardware: Boolean;
    function Get_ProcessorData: IXMLProcessorDataType;
    function Get_ComputerData: IXMLComputerDataType;
    function Get_SpeakerData: IXMLSpeakerDataType;
    function Get_DisplayCardData: IXMLDisplayCardDataType;
    function Get_SynthData: IXMLSynthDataType;
    function Get_HDData: IXMLHDDataType;
    function Get_MemoryData: IXMLMemoryDataType;
    function Get_Manufacturer: WideString;
    function Get_Categorization: IXMLCategorizationType;
    function Get_IOConnectors: IXMLIOConnectorsType;
    function Get_AttachedHardware: IXMLAttachedHardwareType;
    function Get_Description: WideString;
    function Get_PurchaseDiaryAction: WideString;
    procedure Set_Name(Value: WideString);
    procedure Set_ManufacturingStart(Value: Integer);
    procedure Set_ProductImage(Value: WideString);
    procedure Set_ManufacturingEnd(Value: Integer);
    procedure Set_SynthesisType(Value: WideString);
    procedure Set_HasIOConnectors(Value: Boolean);
    procedure Set_HasAttachedHardware(Value: Boolean);
    procedure Set_Manufacturer(Value: WideString);
    procedure Set_Description(Value: WideString);
    procedure Set_PurchaseDiaryAction(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property Price: IXMLPriceType read Get_Price;
    property ManufacturingStart: Integer read Get_ManufacturingStart write Set_ManufacturingStart;
    property ProductImage: WideString read Get_ProductImage write Set_ProductImage;
    property ManufacturingEnd: Integer read Get_ManufacturingEnd write Set_ManufacturingEnd;
    property SynthesisType: WideString read Get_SynthesisType write Set_SynthesisType;
    property HasIOConnectors: Boolean read Get_HasIOConnectors write Set_HasIOConnectors;
    property EquipmentFlags: IXMLEquipmentFlagsType read Get_EquipmentFlags;
    property HasAttachedHardware: Boolean read Get_HasAttachedHardware write Set_HasAttachedHardware;
    property ProcessorData: IXMLProcessorDataType read Get_ProcessorData;
    property ComputerData: IXMLComputerDataType read Get_ComputerData;
    property SpeakerData: IXMLSpeakerDataType read Get_SpeakerData;
    property DisplayCardData: IXMLDisplayCardDataType read Get_DisplayCardData;
    property SynthData: IXMLSynthDataType read Get_SynthData;
    property HDData: IXMLHDDataType read Get_HDData;
    property MemoryData: IXMLMemoryDataType read Get_MemoryData;
    property Manufacturer: WideString read Get_Manufacturer write Set_Manufacturer;
    property Categorization: IXMLCategorizationType read Get_Categorization;
    property IOConnectors: IXMLIOConnectorsType read Get_IOConnectors;
    property AttachedHardware: IXMLAttachedHardwareType read Get_AttachedHardware;
    property Description: WideString read Get_Description write Set_Description;
    property PurchaseDiaryAction: WideString read Get_PurchaseDiaryAction write Set_PurchaseDiaryAction;
  end;

{ IXMLPriceType }

  IXMLPriceType = interface(IXMLNode)
    ['{43CF9477-B681-4A3A-941C-CBC02F91E4FD}']
    { Property Accessors }
    function Get_BasicPrice: Integer;
    function Get_DynamicPrice: Boolean;
    function Get_PriceChanges: IXMLPriceChangesType;
    procedure Set_BasicPrice(Value: Integer);
    procedure Set_DynamicPrice(Value: Boolean);
    { Methods & Properties }
    property BasicPrice: Integer read Get_BasicPrice write Set_BasicPrice;
    property DynamicPrice: Boolean read Get_DynamicPrice write Set_DynamicPrice;
    property PriceChanges: IXMLPriceChangesType read Get_PriceChanges;
  end;

{ IXMLPriceChangesType }

  IXMLPriceChangesType = interface(IXMLNodeCollection)
    ['{EE566F15-54A9-4253-9E6A-87073B6934A0}']
    { Property Accessors }
    function Get_Year(Index: Integer): IXMLYearType;
    { Methods & Properties }
    function Add: IXMLYearType;
    function Insert(const Index: Integer): IXMLYearType;
    property Year[Index: Integer]: IXMLYearType read Get_Year; default;
  end;

{ IXMLYearType }

  IXMLYearType = interface(IXMLNode)
    ['{52F3CB9F-1817-4EA2-9227-1735B5F2E7CA}']
    { Property Accessors }
    function Get_Value: Integer;
    procedure Set_Value(Value: Integer);
    { Methods & Properties }
    property Value: Integer read Get_Value write Set_Value;
  end;

{ IXMLEquipmentFlagsType }

  IXMLEquipmentFlagsType = interface(IXMLNode)
    ['{31F79FE2-81D0-4E09-88BF-5C1A3B255701}']
    { Property Accessors }
    function Get_HasKeyboard: Boolean;
    function Get_Synth: Boolean;
    function Get_Effect: Boolean;
    function Get_Computer: Boolean;
    function Get_Sequencer: Boolean;
    function Get_Workstation: Boolean;
    function Get_DrumMachine: Boolean;
    function Get_Sampler: Boolean;
    function Get_MidiController: Boolean;
    function Get_MidiCable: Boolean;
    function Get_PCISoundCard: Boolean;
    function Get_USBSoundCard: Boolean;
    function Get_HardDrive: Boolean;
    function Get_Processor: Boolean;
    function Get_MemoryModule: Boolean;
    function Get_DJMidiController: Boolean;
    function Get_VinylTurntable: Boolean;
    function Get_CDTurntable: Boolean;
    function Get_DigitalTurntable: Boolean;
    function Get_PowerSupply: Boolean;
    function Get_StereoAudioCable: Boolean;
    function Get_XLRAudioCable: Boolean;
    function Get_Microphone: Boolean;
    function Get_Speaker: Boolean;
    function Get_Amplifier: Boolean;
    function Get_DisplayCard: Boolean;
    function Get_Mixer: Boolean;
    procedure Set_HasKeyboard(Value: Boolean);
    procedure Set_Synth(Value: Boolean);
    procedure Set_Effect(Value: Boolean);
    procedure Set_Computer(Value: Boolean);
    procedure Set_Sequencer(Value: Boolean);
    procedure Set_Workstation(Value: Boolean);
    procedure Set_DrumMachine(Value: Boolean);
    procedure Set_Sampler(Value: Boolean);
    procedure Set_MidiController(Value: Boolean);
    procedure Set_MidiCable(Value: Boolean);
    procedure Set_PCISoundCard(Value: Boolean);
    procedure Set_USBSoundCard(Value: Boolean);
    procedure Set_HardDrive(Value: Boolean);
    procedure Set_Processor(Value: Boolean);
    procedure Set_MemoryModule(Value: Boolean);
    procedure Set_DJMidiController(Value: Boolean);
    procedure Set_VinylTurntable(Value: Boolean);
    procedure Set_CDTurntable(Value: Boolean);
    procedure Set_DigitalTurntable(Value: Boolean);
    procedure Set_PowerSupply(Value: Boolean);
    procedure Set_StereoAudioCable(Value: Boolean);
    procedure Set_XLRAudioCable(Value: Boolean);
    procedure Set_Microphone(Value: Boolean);
    procedure Set_Speaker(Value: Boolean);
    procedure Set_Amplifier(Value: Boolean);
    procedure Set_DisplayCard(Value: Boolean);
    procedure Set_Mixer(Value: Boolean);
    { Methods & Properties }
    property HasKeyboard: Boolean read Get_HasKeyboard write Set_HasKeyboard;
    property Synth: Boolean read Get_Synth write Set_Synth;
    property Effect: Boolean read Get_Effect write Set_Effect;
    property Computer: Boolean read Get_Computer write Set_Computer;
    property Sequencer: Boolean read Get_Sequencer write Set_Sequencer;
    property Workstation: Boolean read Get_Workstation write Set_Workstation;
    property DrumMachine: Boolean read Get_DrumMachine write Set_DrumMachine;
    property Sampler: Boolean read Get_Sampler write Set_Sampler;
    property MidiController: Boolean read Get_MidiController write Set_MidiController;
    property MidiCable: Boolean read Get_MidiCable write Set_MidiCable;
    property PCISoundCard: Boolean read Get_PCISoundCard write Set_PCISoundCard;
    property USBSoundCard: Boolean read Get_USBSoundCard write Set_USBSoundCard;
    property HardDrive: Boolean read Get_HardDrive write Set_HardDrive;
    property Processor: Boolean read Get_Processor write Set_Processor;
    property MemoryModule: Boolean read Get_MemoryModule write Set_MemoryModule;
    property DJMidiController: Boolean read Get_DJMidiController write Set_DJMidiController;
    property VinylTurntable: Boolean read Get_VinylTurntable write Set_VinylTurntable;
    property CDTurntable: Boolean read Get_CDTurntable write Set_CDTurntable;
    property DigitalTurntable: Boolean read Get_DigitalTurntable write Set_DigitalTurntable;
    property PowerSupply: Boolean read Get_PowerSupply write Set_PowerSupply;
    property StereoAudioCable: Boolean read Get_StereoAudioCable write Set_StereoAudioCable;
    property XLRAudioCable: Boolean read Get_XLRAudioCable write Set_XLRAudioCable;
    property Microphone: Boolean read Get_Microphone write Set_Microphone;
    property Speaker: Boolean read Get_Speaker write Set_Speaker;
    property Amplifier: Boolean read Get_Amplifier write Set_Amplifier;
    property DisplayCard: Boolean read Get_DisplayCard write Set_DisplayCard;
    property Mixer: Boolean read Get_Mixer write Set_Mixer;
  end;

{ IXMLProcessorDataType }

  IXMLProcessorDataType = interface(IXMLNode)
    ['{E10DC61E-CC0E-4A72-A314-D294C64B28EC}']
    { Property Accessors }
    function Get_Speed: Integer;
    function Get_TurboClock: Integer;
    function Get_NumCores: Integer;
    function Get_NumThreads: Integer;
    function Get_L1CacheCode: Integer;
    function Get_L1CacheData: Integer;
    function Get_L2Cache: Integer;
    function Get_L3Cache: Integer;
    function Get_CPUTest1MinFPS: Integer;
    function Get_CPUTest2MinFPS: Integer;
    function Get_CPUTest1MaxFPS: Integer;
    function Get_CPUTest2MaxFPS: Integer;
    function Get_Overclockable: Boolean;
    function Get_Socket: WideString;
    function Get_Technologies: IXMLTechnologiesType;
    procedure Set_Speed(Value: Integer);
    procedure Set_TurboClock(Value: Integer);
    procedure Set_NumCores(Value: Integer);
    procedure Set_NumThreads(Value: Integer);
    procedure Set_L1CacheCode(Value: Integer);
    procedure Set_L1CacheData(Value: Integer);
    procedure Set_L2Cache(Value: Integer);
    procedure Set_L3Cache(Value: Integer);
    procedure Set_CPUTest1MinFPS(Value: Integer);
    procedure Set_CPUTest2MinFPS(Value: Integer);
    procedure Set_CPUTest1MaxFPS(Value: Integer);
    procedure Set_CPUTest2MaxFPS(Value: Integer);
    procedure Set_Overclockable(Value: Boolean);
    procedure Set_Socket(Value: WideString);
    { Methods & Properties }
    property Speed: Integer read Get_Speed write Set_Speed;
    property TurboClock: Integer read Get_TurboClock write Set_TurboClock;
    property NumCores: Integer read Get_NumCores write Set_NumCores;
    property NumThreads: Integer read Get_NumThreads write Set_NumThreads;
    property L1CacheCode: Integer read Get_L1CacheCode write Set_L1CacheCode;
    property L1CacheData: Integer read Get_L1CacheData write Set_L1CacheData;
    property L2Cache: Integer read Get_L2Cache write Set_L2Cache;
    property L3Cache: Integer read Get_L3Cache write Set_L3Cache;
    property CPUTest1MinFPS: Integer read Get_CPUTest1MinFPS write Set_CPUTest1MinFPS;
    property CPUTest2MinFPS: Integer read Get_CPUTest2MinFPS write Set_CPUTest2MinFPS;
    property CPUTest1MaxFPS: Integer read Get_CPUTest1MaxFPS write Set_CPUTest1MaxFPS;
    property CPUTest2MaxFPS: Integer read Get_CPUTest2MaxFPS write Set_CPUTest2MaxFPS;
    property Overclockable: Boolean read Get_Overclockable write Set_Overclockable;
    property Socket: WideString read Get_Socket write Set_Socket;
    property Technologies: IXMLTechnologiesType read Get_Technologies;
  end;

{ IXMLTechnologiesType }

  IXMLTechnologiesType = interface(IXMLNode)
    ['{8B976B75-D11F-4F37-AB20-6C1B4DD34B7C}']
    { Property Accessors }
    function Get_Data: WideString;
    procedure Set_Data(Value: WideString);
    { Methods & Properties }
    property Data: WideString read Get_Data write Set_Data;
  end;

{ IXMLComputerDataType }

  IXMLComputerDataType = interface(IXMLNode)
    ['{21BD350F-6569-4F7B-BAB2-0B07887289E6}']
    { Property Accessors }
    function Get_CPUSocket: WideString;
    function Get_ProcessorInstalled: WideString;
    function Get_DisplayCard: WideString;
    function Get_GPUInterface: WideString;
    function Get_HardDrives: IXMLHardDrivesType;
    function Get_OperatingSystem: IXMLOperatingSystemType;
    function Get_MemoryType: WideString;
    function Get_NumMemorySlots: Integer;
    function Get_MemoryBanks: IXMLMemoryBanksType;
    function Get_GPUIntf: WideString;
    procedure Set_CPUSocket(Value: WideString);
    procedure Set_ProcessorInstalled(Value: WideString);
    procedure Set_DisplayCard(Value: WideString);
    procedure Set_GPUInterface(Value: WideString);
    procedure Set_MemoryType(Value: WideString);
    procedure Set_NumMemorySlots(Value: Integer);
    procedure Set_GPUIntf(Value: WideString);
    { Methods & Properties }
    property CPUSocket: WideString read Get_CPUSocket write Set_CPUSocket;
    property ProcessorInstalled: WideString read Get_ProcessorInstalled write Set_ProcessorInstalled;
    property DisplayCard: WideString read Get_DisplayCard write Set_DisplayCard;
    property GPUInterface: WideString read Get_GPUInterface write Set_GPUInterface;
    property HardDrives: IXMLHardDrivesType read Get_HardDrives;
    property OperatingSystem: IXMLOperatingSystemType read Get_OperatingSystem;
    property MemoryType: WideString read Get_MemoryType write Set_MemoryType;
    property NumMemorySlots: Integer read Get_NumMemorySlots write Set_NumMemorySlots;
    property MemoryBanks: IXMLMemoryBanksType read Get_MemoryBanks;
    property GPUIntf: WideString read Get_GPUIntf write Set_GPUIntf;
  end;

{ IXMLHardDrivesType }

  IXMLHardDrivesType = interface(IXMLNodeCollection)
    ['{8DF4A8D8-07A8-4C10-ABFF-C3DDE1EC3392}']
    { Property Accessors }
    function Get_HDChannel(Index: Integer): IXMLHDChannelType;
    { Methods & Properties }
    function Add: IXMLHDChannelType;
    function Insert(const Index: Integer): IXMLHDChannelType;
    property HDChannel[Index: Integer]: IXMLHDChannelType read Get_HDChannel; default;
  end;

{ IXMLHDChannelType }

  IXMLHDChannelType = interface(IXMLNode)
    ['{9BAD83C1-1AA4-4F34-8127-30F4EDDBDE00}']
    { Property Accessors }
    function Get_Chtype: WideString;
    function Get_Num: Integer;
    procedure Set_Chtype(Value: WideString);
    procedure Set_Num(Value: Integer);
    { Methods & Properties }
    property Chtype: WideString read Get_Chtype write Set_Chtype;
    property Num: Integer read Get_Num write Set_Num;
  end;

{ IXMLHDChannelTypeList }

  IXMLHDChannelTypeList = interface(IXMLNodeCollection)
    ['{2C462D02-FE36-45A9-B2C2-D9FC07FA2AD7}']
    { Methods & Properties }
    function Add: IXMLHDChannelType;
    function Insert(const Index: Integer): IXMLHDChannelType;
    function Get_Item(Index: Integer): IXMLHDChannelType;
    property Items[Index: Integer]: IXMLHDChannelType read Get_Item; default;
  end;

{ IXMLOperatingSystemType }

  IXMLOperatingSystemType = interface(IXMLNode)
    ['{5E682B1C-FAB6-4DE7-A0A1-6E674CF928F7}']
    { Property Accessors }
    function Get_Platform: WideString;
    procedure Set_Platform(Value: WideString);
    { Methods & Properties }
    property Platform: WideString read Get_Platform write Set_Platform;
  end;

{ IXMLMemoryBanksType }

  IXMLMemoryBanksType = interface(IXMLNodeCollection)
    ['{2A599299-0892-4608-BBE4-1DE65FE56A99}']
    { Property Accessors }
    function Get_Slot(Index: Integer): IXMLSlotType;
    { Methods & Properties }
    function Add: IXMLSlotType;
    function Insert(const Index: Integer): IXMLSlotType;
    property Slot[Index: Integer]: IXMLSlotType read Get_Slot; default;
  end;

{ IXMLSlotType }

  IXMLSlotType = interface(IXMLNode)
    ['{8BA43C1C-CF03-494A-9D77-CEEECD9DE69D}']
    { Property Accessors }
    function Get_Memory_installed: WideString;
    function Get_Num: Integer;
    procedure Set_Memory_installed(Value: WideString);
    procedure Set_Num(Value: Integer);
    { Methods & Properties }
    property Memory_installed: WideString read Get_Memory_installed write Set_Memory_installed;
    property Num: Integer read Get_Num write Set_Num;
  end;

{ IXMLSpeakerDataType }

  IXMLSpeakerDataType = interface(IXMLNode)
    ['{B4F32288-F3FD-49CD-A9EC-A4A328384CA9}']
    { Property Accessors }
    function Get_FrequencyResponse: IXMLFrequencyResponseType;
    function Get_RMSPower: Integer;
    function Get_SpeakerType: WideString;
    function Get_NumSpeakers: WideString;
    function Get_Subwoofer: Boolean;
    function Get_Surround: Boolean;
    procedure Set_RMSPower(Value: Integer);
    procedure Set_SpeakerType(Value: WideString);
    procedure Set_NumSpeakers(Value: WideString);
    procedure Set_Subwoofer(Value: Boolean);
    procedure Set_Surround(Value: Boolean);
    { Methods & Properties }
    property FrequencyResponse: IXMLFrequencyResponseType read Get_FrequencyResponse;
    property RMSPower: Integer read Get_RMSPower write Set_RMSPower;
    property SpeakerType: WideString read Get_SpeakerType write Set_SpeakerType;
    property NumSpeakers: WideString read Get_NumSpeakers write Set_NumSpeakers;
    property Subwoofer: Boolean read Get_Subwoofer write Set_Subwoofer;
    property Surround: Boolean read Get_Surround write Set_Surround;
  end;

{ IXMLFrequencyResponseType }

  IXMLFrequencyResponseType = interface(IXMLNode)
    ['{42018F31-5D70-4FE6-8CE9-26A0783F19E7}']
    { Property Accessors }
    function Get_Low: Integer;
    function Get_High: Integer;
    procedure Set_Low(Value: Integer);
    procedure Set_High(Value: Integer);
    { Methods & Properties }
    property Low: Integer read Get_Low write Set_Low;
    property High: Integer read Get_High write Set_High;
  end;

{ IXMLDisplayCardDataType }

  IXMLDisplayCardDataType = interface(IXMLNode)
    ['{1E1681F7-2DF4-4659-A176-20B6088404C5}']
    { Property Accessors }
    function Get_Interface_: WideString;
    function Get_GraphicsChip: WideString;
    function Get_GPUFreq: Integer;
    function Get_MemoryFreq: Integer;
    function Get_ShaderProcessors: Integer;
    function Get_BusWidth: Integer;
    function Get_MemoryType: WideString;
    function Get_ROPs: Integer;
    function Get_TMUs: Integer;
    function Get_ShaderModel: WideString;
    function Get_DirectXVersion: Integer;
    function Get_ShaderFreq: Integer;
    procedure Set_Interface_(Value: WideString);
    procedure Set_GraphicsChip(Value: WideString);
    procedure Set_GPUFreq(Value: Integer);
    procedure Set_MemoryFreq(Value: Integer);
    procedure Set_ShaderProcessors(Value: Integer);
    procedure Set_BusWidth(Value: Integer);
    procedure Set_MemoryType(Value: WideString);
    procedure Set_ROPs(Value: Integer);
    procedure Set_TMUs(Value: Integer);
    procedure Set_ShaderModel(Value: WideString);
    procedure Set_DirectXVersion(Value: Integer);
    procedure Set_ShaderFreq(Value: Integer);
    { Methods & Properties }
    property Interface_: WideString read Get_Interface_ write Set_Interface_;
    property GraphicsChip: WideString read Get_GraphicsChip write Set_GraphicsChip;
    property GPUFreq: Integer read Get_GPUFreq write Set_GPUFreq;
    property MemoryFreq: Integer read Get_MemoryFreq write Set_MemoryFreq;
    property ShaderProcessors: Integer read Get_ShaderProcessors write Set_ShaderProcessors;
    property BusWidth: Integer read Get_BusWidth write Set_BusWidth;
    property MemoryType: WideString read Get_MemoryType write Set_MemoryType;
    property ROPs: Integer read Get_ROPs write Set_ROPs;
    property TMUs: Integer read Get_TMUs write Set_TMUs;
    property ShaderModel: WideString read Get_ShaderModel write Set_ShaderModel;
    property DirectXVersion: Integer read Get_DirectXVersion write Set_DirectXVersion;
    property ShaderFreq: Integer read Get_ShaderFreq write Set_ShaderFreq;
  end;

{ IXMLSynthDataType }

  IXMLSynthDataType = interface(IXMLNode)
    ['{429509E3-A137-4816-8257-672D4F80486E}']
    { Property Accessors }
    function Get_Monophonic: Boolean;
    function Get_Polyphony: Integer;
    function Get_Filters: IXMLFiltersType;
    function Get_VCOCount: Integer;
    function Get_Keyboard: IXMLKeyboardType;
    function Get_SuitableGenres: WideString;
    function Get_OscPerVoice: Integer;
    function Get_SubOscillators: Integer;
    function Get_MultiTimbral: Integer;
    function Get_LFOCount: Integer;
    function Get_PresetMemory: IXMLPresetMemoryType;
    function Get_Aftertouch: Boolean;
    function Get_VelocitySensitive: Boolean;
    function Get_HasSamples: Boolean;
    function Get_SampleROMSize: Integer;
    function Get_ExpandedROM: Integer;
    function Get_Oscillators: IXMLOscillatorsType;
    procedure Set_Monophonic(Value: Boolean);
    procedure Set_Polyphony(Value: Integer);
    procedure Set_VCOCount(Value: Integer);
    procedure Set_SuitableGenres(Value: WideString);
    procedure Set_OscPerVoice(Value: Integer);
    procedure Set_SubOscillators(Value: Integer);
    procedure Set_MultiTimbral(Value: Integer);
    procedure Set_LFOCount(Value: Integer);
    procedure Set_Aftertouch(Value: Boolean);
    procedure Set_VelocitySensitive(Value: Boolean);
    procedure Set_HasSamples(Value: Boolean);
    procedure Set_SampleROMSize(Value: Integer);
    procedure Set_ExpandedROM(Value: Integer);
    { Methods & Properties }
    property Monophonic: Boolean read Get_Monophonic write Set_Monophonic;
    property Polyphony: Integer read Get_Polyphony write Set_Polyphony;
    property Filters: IXMLFiltersType read Get_Filters;
    property VCOCount: Integer read Get_VCOCount write Set_VCOCount;
    property Keyboard: IXMLKeyboardType read Get_Keyboard;
    property SuitableGenres: WideString read Get_SuitableGenres write Set_SuitableGenres;
    property OscPerVoice: Integer read Get_OscPerVoice write Set_OscPerVoice;
    property SubOscillators: Integer read Get_SubOscillators write Set_SubOscillators;
    property MultiTimbral: Integer read Get_MultiTimbral write Set_MultiTimbral;
    property LFOCount: Integer read Get_LFOCount write Set_LFOCount;
    property PresetMemory: IXMLPresetMemoryType read Get_PresetMemory;
    property Aftertouch: Boolean read Get_Aftertouch write Set_Aftertouch;
    property VelocitySensitive: Boolean read Get_VelocitySensitive write Set_VelocitySensitive;
    property HasSamples: Boolean read Get_HasSamples write Set_HasSamples;
    property SampleROMSize: Integer read Get_SampleROMSize write Set_SampleROMSize;
    property ExpandedROM: Integer read Get_ExpandedROM write Set_ExpandedROM;
    property Oscillators: IXMLOscillatorsType read Get_Oscillators;
  end;

{ IXMLFiltersType }

  IXMLFiltersType = interface(IXMLNodeCollection)
    ['{4DCB0B06-F74F-4C3C-AF4B-9BB3ECF86959}']
    { Property Accessors }
    function Get_Filter(Index: Integer): IXMLFilterType;
    { Methods & Properties }
    function Add: IXMLFilterType;
    function Insert(const Index: Integer): IXMLFilterType;
    property Filter[Index: Integer]: IXMLFilterType read Get_Filter; default;
  end;

{ IXMLFilterType }

  IXMLFilterType = interface(IXMLNode)
    ['{30F422AA-7712-4D3F-97B6-813956CCFFE3}']
    { Property Accessors }
    function Get_Db: Integer;
    function Get_Type_: WideString;
    procedure Set_Db(Value: Integer);
    procedure Set_Type_(Value: WideString);
    { Methods & Properties }
    property Db: Integer read Get_Db write Set_Db;
    property Type_: WideString read Get_Type_ write Set_Type_;
  end;

{ IXMLKeyboardType }

  IXMLKeyboardType = interface(IXMLNode)
    ['{357B3169-721D-499E-AABF-F8F0A461E19F}']
    { Property Accessors }
    function Get_Weighted: WideString;
    procedure Set_Weighted(Value: WideString);
    { Methods & Properties }
    property Weighted: WideString read Get_Weighted write Set_Weighted;
  end;

{ IXMLPresetMemoryType }

  IXMLPresetMemoryType = interface(IXMLNodeCollection)
    ['{D226CD21-810A-4535-97B2-43A5062C4785}']
    { Property Accessors }
    function Get_ProgramBank(Index: Integer): IXMLProgramBankType;
    { Methods & Properties }
    function Add: IXMLProgramBankType;
    function Insert(const Index: Integer): IXMLProgramBankType;
    property ProgramBank[Index: Integer]: IXMLProgramBankType read Get_ProgramBank; default;
  end;

{ IXMLProgramBankType }

  IXMLProgramBankType = interface(IXMLNode)
    ['{307D0BF1-6FD6-48B3-A5F9-DD86E69E3687}']
    { Property Accessors }
    function Get_Type_: WideString;
    procedure Set_Type_(Value: WideString);
    { Methods & Properties }
    property Type_: WideString read Get_Type_ write Set_Type_;
  end;

{ IXMLOscillatorsType }

  IXMLOscillatorsType = interface(IXMLNodeCollection)
    ['{64C1B64B-5A1C-4EBB-82A8-2C46166DED24}']
    { Property Accessors }
    function Get_Osc(Index: Integer): IXMLOscType;
    { Methods & Properties }
    function Add: IXMLOscType;
    function Insert(const Index: Integer): IXMLOscType;
    property Osc[Index: Integer]: IXMLOscType read Get_Osc; default;
  end;

{ IXMLOscType }

  IXMLOscType = interface(IXMLNode)
    ['{81754A71-9398-4DB4-B76A-B8146413A3F9}']
    { Property Accessors }
    function Get_Type_: WideString;
    function Get_Count: Integer;
    procedure Set_Type_(Value: WideString);
    procedure Set_Count(Value: Integer);
    { Methods & Properties }
    property Type_: WideString read Get_Type_ write Set_Type_;
    property Count: Integer read Get_Count write Set_Count;
  end;

{ IXMLHDDataType }

  IXMLHDDataType = interface(IXMLNode)
    ['{1792AA52-041A-42ED-B0A8-F1E720FA30BC}']
    { Property Accessors }
    function Get_StorageCapacity: Integer;
    function Get_Interface_: WideString;
    function Get_External: Boolean;
    function Get_RPM: Integer;
    function Get_CacheSize: Integer;
    function Get_SeekTime: Extended;
    procedure Set_StorageCapacity(Value: Integer);
    procedure Set_Interface_(Value: WideString);
    procedure Set_External(Value: Boolean);
    procedure Set_RPM(Value: Integer);
    procedure Set_CacheSize(Value: Integer);
    procedure Set_SeekTime(Value: Extended);
    { Methods & Properties }
    property StorageCapacity: Integer read Get_StorageCapacity write Set_StorageCapacity;
    property Interface_: WideString read Get_Interface_ write Set_Interface_;
    property External: Boolean read Get_External write Set_External;
    property RPM: Integer read Get_RPM write Set_RPM;
    property CacheSize: Integer read Get_CacheSize write Set_CacheSize;
    property SeekTime: Extended read Get_SeekTime write Set_SeekTime;
  end;

{ IXMLMemoryDataType }

  IXMLMemoryDataType = interface(IXMLNode)
    ['{0391B0FC-51FC-4810-9A22-BEE054468E6E}']
    { Property Accessors }
    function Get_ModuleSize: Integer;
    function Get_Type_: WideString;
    function Get_Speed: Integer;
    function Get_ECC: Boolean;
    function Get_CASLatency: WideString;
    function Get_Latencies: IXMLLatenciesType;
    procedure Set_ModuleSize(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Speed(Value: Integer);
    procedure Set_ECC(Value: Boolean);
    procedure Set_CASLatency(Value: WideString);
    { Methods & Properties }
    property ModuleSize: Integer read Get_ModuleSize write Set_ModuleSize;
    property Type_: WideString read Get_Type_ write Set_Type_;
    property Speed: Integer read Get_Speed write Set_Speed;
    property ECC: Boolean read Get_ECC write Set_ECC;
    property CASLatency: WideString read Get_CASLatency write Set_CASLatency;
    property Latencies: IXMLLatenciesType read Get_Latencies;
  end;

{ IXMLLatenciesType }

  IXMLLatenciesType = interface(IXMLNode)
    ['{A78FC796-0BA6-45EF-B8AB-6DBE8174228E}']
    { Property Accessors }
    function Get_TCL: Integer;
    function Get_Trcd: Integer;
    function Get_Trp: Integer;
    function Get_Tras: Integer;
    procedure Set_TCL(Value: Integer);
    procedure Set_Trcd(Value: Integer);
    procedure Set_Trp(Value: Integer);
    procedure Set_Tras(Value: Integer);
    { Methods & Properties }
    property TCL: Integer read Get_TCL write Set_TCL;
    property Trcd: Integer read Get_Trcd write Set_Trcd;
    property Trp: Integer read Get_Trp write Set_Trp;
    property Tras: Integer read Get_Tras write Set_Tras;
  end;

{ IXMLCategorizationType }

  IXMLCategorizationType = interface(IXMLNode)
    ['{CB84A584-722D-493A-B9DF-B3A22AFEFDB0}']
    { Property Accessors }
    function Get_MainCategory: WideString;
    function Get_SubCategory: WideString;
    procedure Set_MainCategory(Value: WideString);
    procedure Set_SubCategory(Value: WideString);
    { Methods & Properties }
    property MainCategory: WideString read Get_MainCategory write Set_MainCategory;
    property SubCategory: WideString read Get_SubCategory write Set_SubCategory;
  end;

{ IXMLIOConnectorsType }

  IXMLIOConnectorsType = interface(IXMLNodeCollection)
    ['{36753734-B830-4184-A4FD-99367BFA0669}']
    { Property Accessors }
    function Get_Connector(Index: Integer): IXMLConnectorType;
    { Methods & Properties }
    function Add: IXMLConnectorType;
    function Insert(const Index: Integer): IXMLConnectorType;
    property Connector[Index: Integer]: IXMLConnectorType read Get_Connector; default;
  end;

{ IXMLConnectorType }

  IXMLConnectorType = interface(IXMLNode)
    ['{E166036B-A577-4ADD-B519-799182462068}']
    { Property Accessors }
    function Get_Id: WideString;
    function Get_Direction: WideString;
    function Get_Interface_: WideString;
    procedure Set_Id(Value: WideString);
    procedure Set_Direction(Value: WideString);
    procedure Set_Interface_(Value: WideString);
    { Methods & Properties }
    property Id: WideString read Get_Id write Set_Id;
    property Direction: WideString read Get_Direction write Set_Direction;
    property Interface_: WideString read Get_Interface_ write Set_Interface_;
  end;

{ IXMLAttachedHardwareType }

  IXMLAttachedHardwareType = interface(IXMLNodeCollection)
    ['{39AAC557-C89C-4EEF-99EE-8E5B183B9C9D}']
    { Property Accessors }
    function Get_Attachment(Index: Integer): IXMLAttachmentType;
    { Methods & Properties }
    function Add: IXMLAttachmentType;
    function Insert(const Index: Integer): IXMLAttachmentType;
    property Attachment[Index: Integer]: IXMLAttachmentType read Get_Attachment; default;
  end;

{ IXMLAttachmentType }

  IXMLAttachmentType = interface(IXMLNode)
    ['{9F537472-781E-4447-B903-E37B89A05224}']
    { Property Accessors }
    function Get_Attached_input: WideString;
    procedure Set_Attached_input(Value: WideString);
    { Methods & Properties }
    property Attached_input: WideString read Get_Attached_input write Set_Attached_input;
  end;

{ Forward Decls }

  TXMLEquipmentDBType = class;
  TXMLGearItemType = class;
  TXMLPriceType = class;
  TXMLPriceChangesType = class;
  TXMLYearType = class;
  TXMLEquipmentFlagsType = class;
  TXMLProcessorDataType = class;
  TXMLTechnologiesType = class;
  TXMLComputerDataType = class;
  TXMLHardDrivesType = class;
  TXMLHDChannelType = class;
  TXMLHDChannelTypeList = class;
  TXMLOperatingSystemType = class;
  TXMLMemoryBanksType = class;
  TXMLSlotType = class;
  TXMLSpeakerDataType = class;
  TXMLFrequencyResponseType = class;
  TXMLDisplayCardDataType = class;
  TXMLSynthDataType = class;
  TXMLFiltersType = class;
  TXMLFilterType = class;
  TXMLKeyboardType = class;
  TXMLPresetMemoryType = class;
  TXMLProgramBankType = class;
  TXMLOscillatorsType = class;
  TXMLOscType = class;
  TXMLHDDataType = class;
  TXMLMemoryDataType = class;
  TXMLLatenciesType = class;
  TXMLCategorizationType = class;
  TXMLIOConnectorsType = class;
  TXMLConnectorType = class;
  TXMLAttachedHardwareType = class;
  TXMLAttachmentType = class;

{ TXMLEquipmentDBType }

  TXMLEquipmentDBType = class(TXMLNodeCollection, IXMLEquipmentDBType)
  protected
    { IXMLEquipmentDBType }
    function Get_GearItem(Index: Integer): IXMLGearItemType;
    function Add: IXMLGearItemType;
    function Insert(const Index: Integer): IXMLGearItemType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGearItemType }

  TXMLGearItemType = class(TXMLNode, IXMLGearItemType)
  protected
    { IXMLGearItemType }
    function Get_Name: WideString;
    function Get_Price: IXMLPriceType;
    function Get_ManufacturingStart: Integer;
    function Get_ProductImage: WideString;
    function Get_ManufacturingEnd: Integer;
    function Get_SynthesisType: WideString;
    function Get_HasIOConnectors: Boolean;
    function Get_EquipmentFlags: IXMLEquipmentFlagsType;
    function Get_HasAttachedHardware: Boolean;
    function Get_ProcessorData: IXMLProcessorDataType;
    function Get_ComputerData: IXMLComputerDataType;
    function Get_SpeakerData: IXMLSpeakerDataType;
    function Get_DisplayCardData: IXMLDisplayCardDataType;
    function Get_SynthData: IXMLSynthDataType;
    function Get_HDData: IXMLHDDataType;
    function Get_MemoryData: IXMLMemoryDataType;
    function Get_Manufacturer: WideString;
    function Get_Categorization: IXMLCategorizationType;
    function Get_IOConnectors: IXMLIOConnectorsType;
    function Get_AttachedHardware: IXMLAttachedHardwareType;
    function Get_Description: WideString;
    function Get_PurchaseDiaryAction: WideString;
    procedure Set_Name(Value: WideString);
    procedure Set_ManufacturingStart(Value: Integer);
    procedure Set_ProductImage(Value: WideString);
    procedure Set_ManufacturingEnd(Value: Integer);
    procedure Set_SynthesisType(Value: WideString);
    procedure Set_HasIOConnectors(Value: Boolean);
    procedure Set_HasAttachedHardware(Value: Boolean);
    procedure Set_Manufacturer(Value: WideString);
    procedure Set_Description(Value: WideString);
    procedure Set_PurchaseDiaryAction(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLPriceType }

  TXMLPriceType = class(TXMLNode, IXMLPriceType)
  protected
    { IXMLPriceType }
    function Get_BasicPrice: Integer;
    function Get_DynamicPrice: Boolean;
    function Get_PriceChanges: IXMLPriceChangesType;
    procedure Set_BasicPrice(Value: Integer);
    procedure Set_DynamicPrice(Value: Boolean);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLPriceChangesType }

  TXMLPriceChangesType = class(TXMLNodeCollection, IXMLPriceChangesType)
  protected
    { IXMLPriceChangesType }
    function Get_Year(Index: Integer): IXMLYearType;
    function Add: IXMLYearType;
    function Insert(const Index: Integer): IXMLYearType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLYearType }

  TXMLYearType = class(TXMLNode, IXMLYearType)
  protected
    { IXMLYearType }
    function Get_Value: Integer;
    procedure Set_Value(Value: Integer);
  end;

{ TXMLEquipmentFlagsType }

  TXMLEquipmentFlagsType = class(TXMLNode, IXMLEquipmentFlagsType)
  protected
    { IXMLEquipmentFlagsType }
    function Get_HasKeyboard: Boolean;
    function Get_Synth: Boolean;
    function Get_Effect: Boolean;
    function Get_Computer: Boolean;
    function Get_Sequencer: Boolean;
    function Get_Workstation: Boolean;
    function Get_DrumMachine: Boolean;
    function Get_Sampler: Boolean;
    function Get_MidiController: Boolean;
    function Get_MidiCable: Boolean;
    function Get_PCISoundCard: Boolean;
    function Get_USBSoundCard: Boolean;
    function Get_HardDrive: Boolean;
    function Get_Processor: Boolean;
    function Get_MemoryModule: Boolean;
    function Get_DJMidiController: Boolean;
    function Get_VinylTurntable: Boolean;
    function Get_CDTurntable: Boolean;
    function Get_DigitalTurntable: Boolean;
    function Get_PowerSupply: Boolean;
    function Get_StereoAudioCable: Boolean;
    function Get_XLRAudioCable: Boolean;
    function Get_Microphone: Boolean;
    function Get_Speaker: Boolean;
    function Get_Amplifier: Boolean;
    function Get_DisplayCard: Boolean;
    function Get_Mixer: Boolean;
    procedure Set_HasKeyboard(Value: Boolean);
    procedure Set_Synth(Value: Boolean);
    procedure Set_Effect(Value: Boolean);
    procedure Set_Computer(Value: Boolean);
    procedure Set_Sequencer(Value: Boolean);
    procedure Set_Workstation(Value: Boolean);
    procedure Set_DrumMachine(Value: Boolean);
    procedure Set_Sampler(Value: Boolean);
    procedure Set_MidiController(Value: Boolean);
    procedure Set_MidiCable(Value: Boolean);
    procedure Set_PCISoundCard(Value: Boolean);
    procedure Set_USBSoundCard(Value: Boolean);
    procedure Set_HardDrive(Value: Boolean);
    procedure Set_Processor(Value: Boolean);
    procedure Set_MemoryModule(Value: Boolean);
    procedure Set_DJMidiController(Value: Boolean);
    procedure Set_VinylTurntable(Value: Boolean);
    procedure Set_CDTurntable(Value: Boolean);
    procedure Set_DigitalTurntable(Value: Boolean);
    procedure Set_PowerSupply(Value: Boolean);
    procedure Set_StereoAudioCable(Value: Boolean);
    procedure Set_XLRAudioCable(Value: Boolean);
    procedure Set_Microphone(Value: Boolean);
    procedure Set_Speaker(Value: Boolean);
    procedure Set_Amplifier(Value: Boolean);
    procedure Set_DisplayCard(Value: Boolean);
    procedure Set_Mixer(Value: Boolean);
  end;

{ TXMLProcessorDataType }

  TXMLProcessorDataType = class(TXMLNode, IXMLProcessorDataType)
  protected
    { IXMLProcessorDataType }
    function Get_Speed: Integer;
    function Get_TurboClock: Integer;
    function Get_NumCores: Integer;
    function Get_NumThreads: Integer;
    function Get_L1CacheCode: Integer;
    function Get_L1CacheData: Integer;
    function Get_L2Cache: Integer;
    function Get_L3Cache: Integer;
    function Get_CPUTest1MinFPS: Integer;
    function Get_CPUTest2MinFPS: Integer;
    function Get_CPUTest1MaxFPS: Integer;
    function Get_CPUTest2MaxFPS: Integer;
    function Get_Overclockable: Boolean;
    function Get_Socket: WideString;
    function Get_Technologies: IXMLTechnologiesType;
    procedure Set_Speed(Value: Integer);
    procedure Set_TurboClock(Value: Integer);
    procedure Set_NumCores(Value: Integer);
    procedure Set_NumThreads(Value: Integer);
    procedure Set_L1CacheCode(Value: Integer);
    procedure Set_L1CacheData(Value: Integer);
    procedure Set_L2Cache(Value: Integer);
    procedure Set_L3Cache(Value: Integer);
    procedure Set_CPUTest1MinFPS(Value: Integer);
    procedure Set_CPUTest2MinFPS(Value: Integer);
    procedure Set_CPUTest1MaxFPS(Value: Integer);
    procedure Set_CPUTest2MaxFPS(Value: Integer);
    procedure Set_Overclockable(Value: Boolean);
    procedure Set_Socket(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLTechnologiesType }

  TXMLTechnologiesType = class(TXMLNode, IXMLTechnologiesType)
  protected
    { IXMLTechnologiesType }
    function Get_Data: WideString;
    procedure Set_Data(Value: WideString);
  end;

{ TXMLComputerDataType }

  TXMLComputerDataType = class(TXMLNode, IXMLComputerDataType)
  protected
    { IXMLComputerDataType }
    function Get_CPUSocket: WideString;
    function Get_ProcessorInstalled: WideString;
    function Get_DisplayCard: WideString;
    function Get_GPUInterface: WideString;
    function Get_HardDrives: IXMLHardDrivesType;
    function Get_OperatingSystem: IXMLOperatingSystemType;
    function Get_MemoryType: WideString;
    function Get_NumMemorySlots: Integer;
    function Get_MemoryBanks: IXMLMemoryBanksType;
    function Get_GPUIntf: WideString;
    procedure Set_CPUSocket(Value: WideString);
    procedure Set_ProcessorInstalled(Value: WideString);
    procedure Set_DisplayCard(Value: WideString);
    procedure Set_GPUInterface(Value: WideString);
    procedure Set_MemoryType(Value: WideString);
    procedure Set_NumMemorySlots(Value: Integer);
    procedure Set_GPUIntf(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLHardDrivesType }

  TXMLHardDrivesType = class(TXMLNodeCollection, IXMLHardDrivesType)
  protected
    { IXMLHardDrivesType }
    function Get_HDChannel(Index: Integer): IXMLHDChannelType;
    function Add: IXMLHDChannelType;
    function Insert(const Index: Integer): IXMLHDChannelType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLHDChannelType }

  TXMLHDChannelType = class(TXMLNode, IXMLHDChannelType)
  protected
    { IXMLHDChannelType }
    function Get_Chtype: WideString;
    function Get_Num: Integer;
    procedure Set_Chtype(Value: WideString);
    procedure Set_Num(Value: Integer);
  end;

{ TXMLHDChannelTypeList }

  TXMLHDChannelTypeList = class(TXMLNodeCollection, IXMLHDChannelTypeList)
  protected
    { IXMLHDChannelTypeList }
    function Add: IXMLHDChannelType;
    function Insert(const Index: Integer): IXMLHDChannelType;
    function Get_Item(Index: Integer): IXMLHDChannelType;
  end;

{ TXMLOperatingSystemType }

  TXMLOperatingSystemType = class(TXMLNode, IXMLOperatingSystemType)
  protected
    { IXMLOperatingSystemType }
    function Get_Platform: WideString;
    procedure Set_Platform(Value: WideString);
  end;

{ TXMLMemoryBanksType }

  TXMLMemoryBanksType = class(TXMLNodeCollection, IXMLMemoryBanksType)
  protected
    { IXMLMemoryBanksType }
    function Get_Slot(Index: Integer): IXMLSlotType;
    function Add: IXMLSlotType;
    function Insert(const Index: Integer): IXMLSlotType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSlotType }

  TXMLSlotType = class(TXMLNode, IXMLSlotType)
  protected
    { IXMLSlotType }
    function Get_Memory_installed: WideString;
    function Get_Num: Integer;
    procedure Set_Memory_installed(Value: WideString);
    procedure Set_Num(Value: Integer);
  end;

{ TXMLSpeakerDataType }

  TXMLSpeakerDataType = class(TXMLNode, IXMLSpeakerDataType)
  protected
    { IXMLSpeakerDataType }
    function Get_FrequencyResponse: IXMLFrequencyResponseType;
    function Get_RMSPower: Integer;
    function Get_SpeakerType: WideString;
    function Get_NumSpeakers: WideString;
    function Get_Subwoofer: Boolean;
    function Get_Surround: Boolean;
    procedure Set_RMSPower(Value: Integer);
    procedure Set_SpeakerType(Value: WideString);
    procedure Set_NumSpeakers(Value: WideString);
    procedure Set_Subwoofer(Value: Boolean);
    procedure Set_Surround(Value: Boolean);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFrequencyResponseType }

  TXMLFrequencyResponseType = class(TXMLNode, IXMLFrequencyResponseType)
  protected
    { IXMLFrequencyResponseType }
    function Get_Low: Integer;
    function Get_High: Integer;
    procedure Set_Low(Value: Integer);
    procedure Set_High(Value: Integer);
  end;

{ TXMLDisplayCardDataType }

  TXMLDisplayCardDataType = class(TXMLNode, IXMLDisplayCardDataType)
  protected
    { IXMLDisplayCardDataType }
    function Get_Interface_: WideString;
    function Get_GraphicsChip: WideString;
    function Get_GPUFreq: Integer;
    function Get_MemoryFreq: Integer;
    function Get_ShaderProcessors: Integer;
    function Get_BusWidth: Integer;
    function Get_MemoryType: WideString;
    function Get_ROPs: Integer;
    function Get_TMUs: Integer;
    function Get_ShaderModel: WideString;
    function Get_DirectXVersion: Integer;
    function Get_ShaderFreq: Integer;
    procedure Set_Interface_(Value: WideString);
    procedure Set_GraphicsChip(Value: WideString);
    procedure Set_GPUFreq(Value: Integer);
    procedure Set_MemoryFreq(Value: Integer);
    procedure Set_ShaderProcessors(Value: Integer);
    procedure Set_BusWidth(Value: Integer);
    procedure Set_MemoryType(Value: WideString);
    procedure Set_ROPs(Value: Integer);
    procedure Set_TMUs(Value: Integer);
    procedure Set_ShaderModel(Value: WideString);
    procedure Set_DirectXVersion(Value: Integer);
    procedure Set_ShaderFreq(Value: Integer);
  end;

{ TXMLSynthDataType }

  TXMLSynthDataType = class(TXMLNode, IXMLSynthDataType)
  protected
    { IXMLSynthDataType }
    function Get_Monophonic: Boolean;
    function Get_Polyphony: Integer;
    function Get_Filters: IXMLFiltersType;
    function Get_VCOCount: Integer;
    function Get_Keyboard: IXMLKeyboardType;
    function Get_SuitableGenres: WideString;
    function Get_OscPerVoice: Integer;
    function Get_SubOscillators: Integer;
    function Get_MultiTimbral: Integer;
    function Get_LFOCount: Integer;
    function Get_PresetMemory: IXMLPresetMemoryType;
    function Get_Aftertouch: Boolean;
    function Get_VelocitySensitive: Boolean;
    function Get_HasSamples: Boolean;
    function Get_SampleROMSize: Integer;
    function Get_ExpandedROM: Integer;
    function Get_Oscillators: IXMLOscillatorsType;
    procedure Set_Monophonic(Value: Boolean);
    procedure Set_Polyphony(Value: Integer);
    procedure Set_VCOCount(Value: Integer);
    procedure Set_SuitableGenres(Value: WideString);
    procedure Set_OscPerVoice(Value: Integer);
    procedure Set_SubOscillators(Value: Integer);
    procedure Set_MultiTimbral(Value: Integer);
    procedure Set_LFOCount(Value: Integer);
    procedure Set_Aftertouch(Value: Boolean);
    procedure Set_VelocitySensitive(Value: Boolean);
    procedure Set_HasSamples(Value: Boolean);
    procedure Set_SampleROMSize(Value: Integer);
    procedure Set_ExpandedROM(Value: Integer);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFiltersType }

  TXMLFiltersType = class(TXMLNodeCollection, IXMLFiltersType)
  protected
    { IXMLFiltersType }
    function Get_Filter(Index: Integer): IXMLFilterType;
    function Add: IXMLFilterType;
    function Insert(const Index: Integer): IXMLFilterType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFilterType }

  TXMLFilterType = class(TXMLNode, IXMLFilterType)
  protected
    { IXMLFilterType }
    function Get_Db: Integer;
    function Get_Type_: WideString;
    procedure Set_Db(Value: Integer);
    procedure Set_Type_(Value: WideString);
  end;

{ TXMLKeyboardType }

  TXMLKeyboardType = class(TXMLNode, IXMLKeyboardType)
  protected
    { IXMLKeyboardType }
    function Get_Weighted: WideString;
    procedure Set_Weighted(Value: WideString);
  end;

{ TXMLPresetMemoryType }

  TXMLPresetMemoryType = class(TXMLNodeCollection, IXMLPresetMemoryType)
  protected
    { IXMLPresetMemoryType }
    function Get_ProgramBank(Index: Integer): IXMLProgramBankType;
    function Add: IXMLProgramBankType;
    function Insert(const Index: Integer): IXMLProgramBankType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLProgramBankType }

  TXMLProgramBankType = class(TXMLNode, IXMLProgramBankType)
  protected
    { IXMLProgramBankType }
    function Get_Type_: WideString;
    procedure Set_Type_(Value: WideString);
  end;

{ TXMLOscillatorsType }

  TXMLOscillatorsType = class(TXMLNodeCollection, IXMLOscillatorsType)
  protected
    { IXMLOscillatorsType }
    function Get_Osc(Index: Integer): IXMLOscType;
    function Add: IXMLOscType;
    function Insert(const Index: Integer): IXMLOscType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLOscType }

  TXMLOscType = class(TXMLNode, IXMLOscType)
  protected
    { IXMLOscType }
    function Get_Type_: WideString;
    function Get_Count: Integer;
    procedure Set_Type_(Value: WideString);
    procedure Set_Count(Value: Integer);
  end;

{ TXMLHDDataType }

  TXMLHDDataType = class(TXMLNode, IXMLHDDataType)
  protected
    { IXMLHDDataType }
    function Get_StorageCapacity: Integer;
    function Get_Interface_: WideString;
    function Get_External: Boolean;
    function Get_RPM: Integer;
    function Get_CacheSize: Integer;
    function Get_SeekTime: Extended;
    procedure Set_StorageCapacity(Value: Integer);
    procedure Set_Interface_(Value: WideString);
    procedure Set_External(Value: Boolean);
    procedure Set_RPM(Value: Integer);
    procedure Set_CacheSize(Value: Integer);
    procedure Set_SeekTime(Value: Extended);
  end;

{ TXMLMemoryDataType }

  TXMLMemoryDataType = class(TXMLNode, IXMLMemoryDataType)
  protected
    { IXMLMemoryDataType }
    function Get_ModuleSize: Integer;
    function Get_Type_: WideString;
    function Get_Speed: Integer;
    function Get_ECC: Boolean;
    function Get_CASLatency: WideString;
    function Get_Latencies: IXMLLatenciesType;
    procedure Set_ModuleSize(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Speed(Value: Integer);
    procedure Set_ECC(Value: Boolean);
    procedure Set_CASLatency(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLatenciesType }

  TXMLLatenciesType = class(TXMLNode, IXMLLatenciesType)
  protected
    { IXMLLatenciesType }
    function Get_TCL: Integer;
    function Get_Trcd: Integer;
    function Get_Trp: Integer;
    function Get_Tras: Integer;
    procedure Set_TCL(Value: Integer);
    procedure Set_Trcd(Value: Integer);
    procedure Set_Trp(Value: Integer);
    procedure Set_Tras(Value: Integer);
  end;

{ TXMLCategorizationType }

  TXMLCategorizationType = class(TXMLNode, IXMLCategorizationType)
  protected
    { IXMLCategorizationType }
    function Get_MainCategory: WideString;
    function Get_SubCategory: WideString;
    procedure Set_MainCategory(Value: WideString);
    procedure Set_SubCategory(Value: WideString);
  end;

{ TXMLIOConnectorsType }

  TXMLIOConnectorsType = class(TXMLNodeCollection, IXMLIOConnectorsType)
  protected
    { IXMLIOConnectorsType }
    function Get_Connector(Index: Integer): IXMLConnectorType;
    function Add: IXMLConnectorType;
    function Insert(const Index: Integer): IXMLConnectorType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLConnectorType }

  TXMLConnectorType = class(TXMLNode, IXMLConnectorType)
  protected
    { IXMLConnectorType }
    function Get_Id: WideString;
    function Get_Direction: WideString;
    function Get_Interface_: WideString;
    procedure Set_Id(Value: WideString);
    procedure Set_Direction(Value: WideString);
    procedure Set_Interface_(Value: WideString);
  end;

{ TXMLAttachedHardwareType }

  TXMLAttachedHardwareType = class(TXMLNodeCollection, IXMLAttachedHardwareType)
  protected
    { IXMLAttachedHardwareType }
    function Get_Attachment(Index: Integer): IXMLAttachmentType;
    function Add: IXMLAttachmentType;
    function Insert(const Index: Integer): IXMLAttachmentType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAttachmentType }

  TXMLAttachmentType = class(TXMLNode, IXMLAttachmentType)
  protected
    { IXMLAttachmentType }
    function Get_Attached_input: WideString;
    procedure Set_Attached_input(Value: WideString);
  end;

{ Global Functions }

function GetEquipmentDB(Doc: IXMLDocument): IXMLEquipmentDBType;
function LoadEquipmentDB(const FileName: WideString): IXMLEquipmentDBType;
function NewEquipmentDB: IXMLEquipmentDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetEquipmentDB(Doc: IXMLDocument): IXMLEquipmentDBType;
begin
  Result := Doc.GetDocBinding('EquipmentDB', TXMLEquipmentDBType, TargetNamespace) as IXMLEquipmentDBType;
end;

function LoadEquipmentDB(const FileName: WideString): IXMLEquipmentDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('EquipmentDB', TXMLEquipmentDBType, TargetNamespace) as IXMLEquipmentDBType;
end;

function NewEquipmentDB: IXMLEquipmentDBType;
begin
  Result := NewXMLDocument.GetDocBinding('EquipmentDB', TXMLEquipmentDBType, TargetNamespace) as IXMLEquipmentDBType;
end;

{ TXMLEquipmentDBType }

procedure TXMLEquipmentDBType.AfterConstruction;
begin
  RegisterChildNode('GearItem', TXMLGearItemType);
  ItemTag := 'GearItem';
  ItemInterface := IXMLGearItemType;
  inherited;
end;

function TXMLEquipmentDBType.Get_GearItem(Index: Integer): IXMLGearItemType;
begin
  Result := List[Index] as IXMLGearItemType;
end;

function TXMLEquipmentDBType.Add: IXMLGearItemType;
begin
  Result := AddItem(-1) as IXMLGearItemType;
end;

function TXMLEquipmentDBType.Insert(const Index: Integer): IXMLGearItemType;
begin
  Result := AddItem(Index) as IXMLGearItemType;
end;

{ TXMLGearItemType }

procedure TXMLGearItemType.AfterConstruction;
begin
  RegisterChildNode('Price', TXMLPriceType);
  RegisterChildNode('EquipmentFlags', TXMLEquipmentFlagsType);
  RegisterChildNode('ProcessorData', TXMLProcessorDataType);
  RegisterChildNode('ComputerData', TXMLComputerDataType);
  RegisterChildNode('SpeakerData', TXMLSpeakerDataType);
  RegisterChildNode('DisplayCardData', TXMLDisplayCardDataType);
  RegisterChildNode('SynthData', TXMLSynthDataType);
  RegisterChildNode('HDData', TXMLHDDataType);
  RegisterChildNode('MemoryData', TXMLMemoryDataType);
  RegisterChildNode('Categorization', TXMLCategorizationType);
  RegisterChildNode('IOConnectors', TXMLIOConnectorsType);
  RegisterChildNode('AttachedHardware', TXMLAttachedHardwareType);
  inherited;
end;

function TXMLGearItemType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLGearItemType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLGearItemType.Get_Price: IXMLPriceType;
begin
  Result := ChildNodes['Price'] as IXMLPriceType;
end;

function TXMLGearItemType.Get_ManufacturingStart: Integer;
begin
  Result := ChildNodes['ManufacturingStart'].NodeValue;
end;

procedure TXMLGearItemType.Set_ManufacturingStart(Value: Integer);
begin
  ChildNodes['ManufacturingStart'].NodeValue := Value;
end;

function TXMLGearItemType.Get_ProductImage: WideString;
begin
  Result := ChildNodes['ProductImage'].Text;
end;

procedure TXMLGearItemType.Set_ProductImage(Value: WideString);
begin
  ChildNodes['ProductImage'].NodeValue := Value;
end;

function TXMLGearItemType.Get_ManufacturingEnd: Integer;
begin
  Result := ChildNodes['ManufacturingEnd'].NodeValue;
end;

procedure TXMLGearItemType.Set_ManufacturingEnd(Value: Integer);
begin
  ChildNodes['ManufacturingEnd'].NodeValue := Value;
end;

function TXMLGearItemType.Get_SynthesisType: WideString;
begin
  Result := ChildNodes['SynthesisType'].Text;
end;

procedure TXMLGearItemType.Set_SynthesisType(Value: WideString);
begin
  ChildNodes['SynthesisType'].NodeValue := Value;
end;

function TXMLGearItemType.Get_HasIOConnectors: Boolean;
begin
  Result := ChildNodes['HasIOConnectors'].NodeValue;
end;

procedure TXMLGearItemType.Set_HasIOConnectors(Value: Boolean);
begin
  ChildNodes['HasIOConnectors'].NodeValue := Value;
end;

function TXMLGearItemType.Get_EquipmentFlags: IXMLEquipmentFlagsType;
begin
  Result := ChildNodes['EquipmentFlags'] as IXMLEquipmentFlagsType;
end;

function TXMLGearItemType.Get_HasAttachedHardware: Boolean;
begin
  Result := ChildNodes['HasAttachedHardware'].NodeValue;
end;

procedure TXMLGearItemType.Set_HasAttachedHardware(Value: Boolean);
begin
  ChildNodes['HasAttachedHardware'].NodeValue := Value;
end;

function TXMLGearItemType.Get_ProcessorData: IXMLProcessorDataType;
begin
  Result := ChildNodes['ProcessorData'] as IXMLProcessorDataType;
end;

function TXMLGearItemType.Get_ComputerData: IXMLComputerDataType;
begin
  Result := ChildNodes['ComputerData'] as IXMLComputerDataType;
end;

function TXMLGearItemType.Get_SpeakerData: IXMLSpeakerDataType;
begin
  Result := ChildNodes['SpeakerData'] as IXMLSpeakerDataType;
end;

function TXMLGearItemType.Get_DisplayCardData: IXMLDisplayCardDataType;
begin
  Result := ChildNodes['DisplayCardData'] as IXMLDisplayCardDataType;
end;

function TXMLGearItemType.Get_SynthData: IXMLSynthDataType;
begin
  Result := ChildNodes['SynthData'] as IXMLSynthDataType;
end;

function TXMLGearItemType.Get_HDData: IXMLHDDataType;
begin
  Result := ChildNodes['HDData'] as IXMLHDDataType;
end;

function TXMLGearItemType.Get_MemoryData: IXMLMemoryDataType;
begin
  Result := ChildNodes['MemoryData'] as IXMLMemoryDataType;
end;

function TXMLGearItemType.Get_Manufacturer: WideString;
begin
  Result := ChildNodes['Manufacturer'].Text;
end;

procedure TXMLGearItemType.Set_Manufacturer(Value: WideString);
begin
  ChildNodes['Manufacturer'].NodeValue := Value;
end;

function TXMLGearItemType.Get_Categorization: IXMLCategorizationType;
begin
  Result := ChildNodes['Categorization'] as IXMLCategorizationType;
end;

function TXMLGearItemType.Get_IOConnectors: IXMLIOConnectorsType;
begin
  Result := ChildNodes['IOConnectors'] as IXMLIOConnectorsType;
end;

function TXMLGearItemType.Get_AttachedHardware: IXMLAttachedHardwareType;
begin
  Result := ChildNodes['AttachedHardware'] as IXMLAttachedHardwareType;
end;

function TXMLGearItemType.Get_Description: WideString;
begin
  Result := ChildNodes['Description'].Text;
end;

procedure TXMLGearItemType.Set_Description(Value: WideString);
begin
  ChildNodes['Description'].NodeValue := Value;
end;

function TXMLGearItemType.Get_PurchaseDiaryAction: WideString;
begin
  Result := ChildNodes['PurchaseDiaryAction'].Text;
end;

procedure TXMLGearItemType.Set_PurchaseDiaryAction(Value: WideString);
begin
  ChildNodes['PurchaseDiaryAction'].NodeValue := Value;
end;

{ TXMLPriceType }

procedure TXMLPriceType.AfterConstruction;
begin
  RegisterChildNode('PriceChanges', TXMLPriceChangesType);
  inherited;
end;

function TXMLPriceType.Get_BasicPrice: Integer;
begin
  Result := ChildNodes['BasicPrice'].NodeValue;
end;

procedure TXMLPriceType.Set_BasicPrice(Value: Integer);
begin
  ChildNodes['BasicPrice'].NodeValue := Value;
end;

function TXMLPriceType.Get_DynamicPrice: Boolean;
begin
  Result := ChildNodes['DynamicPrice'].NodeValue;
end;

procedure TXMLPriceType.Set_DynamicPrice(Value: Boolean);
begin
  ChildNodes['DynamicPrice'].NodeValue := Value;
end;

function TXMLPriceType.Get_PriceChanges: IXMLPriceChangesType;
begin
  Result := ChildNodes['PriceChanges'] as IXMLPriceChangesType;
end;

{ TXMLPriceChangesType }

procedure TXMLPriceChangesType.AfterConstruction;
begin
  RegisterChildNode('Year', TXMLYearType);
  ItemTag := 'Year';
  ItemInterface := IXMLYearType;
  inherited;
end;

function TXMLPriceChangesType.Get_Year(Index: Integer): IXMLYearType;
begin
  Result := List[Index] as IXMLYearType;
end;

function TXMLPriceChangesType.Add: IXMLYearType;
begin
  Result := AddItem(-1) as IXMLYearType;
end;

function TXMLPriceChangesType.Insert(const Index: Integer): IXMLYearType;
begin
  Result := AddItem(Index) as IXMLYearType;
end;

{ TXMLYearType }

function TXMLYearType.Get_Value: Integer;
begin
  Result := AttributeNodes['value'].NodeValue;
end;

procedure TXMLYearType.Set_Value(Value: Integer);
begin
  SetAttribute('value', Value);
end;

{ TXMLEquipmentFlagsType }

function TXMLEquipmentFlagsType.Get_HasKeyboard: Boolean;
begin
  Result := ChildNodes['HasKeyboard'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_HasKeyboard(Value: Boolean);
begin
  ChildNodes['HasKeyboard'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Synth: Boolean;
begin
  Result := ChildNodes['Synth'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Synth(Value: Boolean);
begin
  ChildNodes['Synth'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Effect: Boolean;
begin
  Result := ChildNodes['Effect'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Effect(Value: Boolean);
begin
  ChildNodes['Effect'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Computer: Boolean;
begin
  Result := ChildNodes['Computer'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Computer(Value: Boolean);
begin
  ChildNodes['Computer'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Sequencer: Boolean;
begin
  Result := ChildNodes['Sequencer'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Sequencer(Value: Boolean);
begin
  ChildNodes['Sequencer'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Workstation: Boolean;
begin
  Result := ChildNodes['Workstation'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Workstation(Value: Boolean);
begin
  ChildNodes['Workstation'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_DrumMachine: Boolean;
begin
  Result := ChildNodes['DrumMachine'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_DrumMachine(Value: Boolean);
begin
  ChildNodes['DrumMachine'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Sampler: Boolean;
begin
  Result := ChildNodes['Sampler'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Sampler(Value: Boolean);
begin
  ChildNodes['Sampler'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_MidiController: Boolean;
begin
  Result := ChildNodes['MidiController'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_MidiController(Value: Boolean);
begin
  ChildNodes['MidiController'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_MidiCable: Boolean;
begin
  Result := ChildNodes['MidiCable'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_MidiCable(Value: Boolean);
begin
  ChildNodes['MidiCable'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_PCISoundCard: Boolean;
begin
  Result := ChildNodes['PCISoundCard'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_PCISoundCard(Value: Boolean);
begin
  ChildNodes['PCISoundCard'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_USBSoundCard: Boolean;
begin
  Result := ChildNodes['USBSoundCard'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_USBSoundCard(Value: Boolean);
begin
  ChildNodes['USBSoundCard'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_HardDrive: Boolean;
begin
  Result := ChildNodes['HardDrive'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_HardDrive(Value: Boolean);
begin
  ChildNodes['HardDrive'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Processor: Boolean;
begin
  Result := ChildNodes['Processor'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Processor(Value: Boolean);
begin
  ChildNodes['Processor'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_MemoryModule: Boolean;
begin
  Result := ChildNodes['MemoryModule'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_MemoryModule(Value: Boolean);
begin
  ChildNodes['MemoryModule'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_DJMidiController: Boolean;
begin
  Result := ChildNodes['DJMidiController'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_DJMidiController(Value: Boolean);
begin
  ChildNodes['DJMidiController'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_VinylTurntable: Boolean;
begin
  Result := ChildNodes['VinylTurntable'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_VinylTurntable(Value: Boolean);
begin
  ChildNodes['VinylTurntable'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_CDTurntable: Boolean;
begin
  Result := ChildNodes['CDTurntable'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_CDTurntable(Value: Boolean);
begin
  ChildNodes['CDTurntable'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_DigitalTurntable: Boolean;
begin
  Result := ChildNodes['DigitalTurntable'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_DigitalTurntable(Value: Boolean);
begin
  ChildNodes['DigitalTurntable'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_PowerSupply: Boolean;
begin
  Result := ChildNodes['PowerSupply'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_PowerSupply(Value: Boolean);
begin
  ChildNodes['PowerSupply'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_StereoAudioCable: Boolean;
begin
  Result := ChildNodes['StereoAudioCable'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_StereoAudioCable(Value: Boolean);
begin
  ChildNodes['StereoAudioCable'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_XLRAudioCable: Boolean;
begin
  Result := ChildNodes['XLRAudioCable'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_XLRAudioCable(Value: Boolean);
begin
  ChildNodes['XLRAudioCable'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Microphone: Boolean;
begin
  Result := ChildNodes['Microphone'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Microphone(Value: Boolean);
begin
  ChildNodes['Microphone'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Speaker: Boolean;
begin
  Result := ChildNodes['Speaker'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Speaker(Value: Boolean);
begin
  ChildNodes['Speaker'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Amplifier: Boolean;
begin
  Result := ChildNodes['Amplifier'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Amplifier(Value: Boolean);
begin
  ChildNodes['Amplifier'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_DisplayCard: Boolean;
begin
  Result := ChildNodes['DisplayCard'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_DisplayCard(Value: Boolean);
begin
  ChildNodes['DisplayCard'].NodeValue := Value;
end;

function TXMLEquipmentFlagsType.Get_Mixer: Boolean;
begin
  Result := ChildNodes['Mixer'].NodeValue;
end;

procedure TXMLEquipmentFlagsType.Set_Mixer(Value: Boolean);
begin
  ChildNodes['Mixer'].NodeValue := Value;
end;

{ TXMLProcessorDataType }

procedure TXMLProcessorDataType.AfterConstruction;
begin
  RegisterChildNode('Technologies', TXMLTechnologiesType);
  inherited;
end;

function TXMLProcessorDataType.Get_Speed: Integer;
begin
  Result := ChildNodes['Speed'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_Speed(Value: Integer);
begin
  ChildNodes['Speed'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_TurboClock: Integer;
begin
  Result := ChildNodes['TurboClock'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_TurboClock(Value: Integer);
begin
  ChildNodes['TurboClock'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_NumCores: Integer;
begin
  Result := ChildNodes['NumCores'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_NumCores(Value: Integer);
begin
  ChildNodes['NumCores'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_NumThreads: Integer;
begin
  Result := ChildNodes['NumThreads'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_NumThreads(Value: Integer);
begin
  ChildNodes['NumThreads'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_L1CacheCode: Integer;
begin
  Result := ChildNodes['L1CacheCode'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_L1CacheCode(Value: Integer);
begin
  ChildNodes['L1CacheCode'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_L1CacheData: Integer;
begin
  Result := ChildNodes['L1CacheData'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_L1CacheData(Value: Integer);
begin
  ChildNodes['L1CacheData'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_L2Cache: Integer;
begin
  Result := ChildNodes['L2Cache'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_L2Cache(Value: Integer);
begin
  ChildNodes['L2Cache'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_L3Cache: Integer;
begin
  Result := ChildNodes['L3Cache'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_L3Cache(Value: Integer);
begin
  ChildNodes['L3Cache'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_CPUTest1MinFPS: Integer;
begin
  Result := ChildNodes['CPUTest1MinFPS'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_CPUTest1MinFPS(Value: Integer);
begin
  ChildNodes['CPUTest1MinFPS'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_CPUTest2MinFPS: Integer;
begin
  Result := ChildNodes['CPUTest2MinFPS'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_CPUTest2MinFPS(Value: Integer);
begin
  ChildNodes['CPUTest2MinFPS'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_CPUTest1MaxFPS: Integer;
begin
  Result := ChildNodes['CPUTest1MaxFPS'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_CPUTest1MaxFPS(Value: Integer);
begin
  ChildNodes['CPUTest1MaxFPS'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_CPUTest2MaxFPS: Integer;
begin
  Result := ChildNodes['CPUTest2MaxFPS'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_CPUTest2MaxFPS(Value: Integer);
begin
  ChildNodes['CPUTest2MaxFPS'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_Overclockable: Boolean;
begin
  Result := ChildNodes['Overclockable'].NodeValue;
end;

procedure TXMLProcessorDataType.Set_Overclockable(Value: Boolean);
begin
  ChildNodes['Overclockable'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_Socket: WideString;
begin
  Result := ChildNodes['Socket'].Text;
end;

procedure TXMLProcessorDataType.Set_Socket(Value: WideString);
begin
  ChildNodes['Socket'].NodeValue := Value;
end;

function TXMLProcessorDataType.Get_Technologies: IXMLTechnologiesType;
begin
  Result := ChildNodes['Technologies'] as IXMLTechnologiesType;
end;

{ TXMLTechnologiesType }

function TXMLTechnologiesType.Get_Data: WideString;
begin
  Result := AttributeNodes['data'].Text;
end;

procedure TXMLTechnologiesType.Set_Data(Value: WideString);
begin
  SetAttribute('data', Value);
end;

{ TXMLComputerDataType }

procedure TXMLComputerDataType.AfterConstruction;
begin
  RegisterChildNode('HardDrives', TXMLHardDrivesType);
  RegisterChildNode('OperatingSystem', TXMLOperatingSystemType);
  RegisterChildNode('MemoryBanks', TXMLMemoryBanksType);
  inherited;
end;

function TXMLComputerDataType.Get_CPUSocket: WideString;
begin
  Result := ChildNodes['CPUSocket'].Text;
end;

procedure TXMLComputerDataType.Set_CPUSocket(Value: WideString);
begin
  ChildNodes['CPUSocket'].NodeValue := Value;
end;

function TXMLComputerDataType.Get_ProcessorInstalled: WideString;
begin
  Result := ChildNodes['ProcessorInstalled'].Text;
end;

procedure TXMLComputerDataType.Set_ProcessorInstalled(Value: WideString);
begin
  ChildNodes['ProcessorInstalled'].NodeValue := Value;
end;

function TXMLComputerDataType.Get_DisplayCard: WideString;
begin
  Result := ChildNodes['DisplayCard'].Text;
end;

procedure TXMLComputerDataType.Set_DisplayCard(Value: WideString);
begin
  ChildNodes['DisplayCard'].NodeValue := Value;
end;

function TXMLComputerDataType.Get_GPUInterface: WideString;
begin
  Result := ChildNodes['GPUInterface'].Text;
end;

procedure TXMLComputerDataType.Set_GPUInterface(Value: WideString);
begin
  ChildNodes['GPUInterface'].NodeValue := Value;
end;

function TXMLComputerDataType.Get_HardDrives: IXMLHardDrivesType;
begin
  Result := ChildNodes['HardDrives'] as IXMLHardDrivesType;
end;

function TXMLComputerDataType.Get_OperatingSystem: IXMLOperatingSystemType;
begin
  Result := ChildNodes['OperatingSystem'] as IXMLOperatingSystemType;
end;

function TXMLComputerDataType.Get_MemoryType: WideString;
begin
  Result := ChildNodes['MemoryType'].Text;
end;

procedure TXMLComputerDataType.Set_MemoryType(Value: WideString);
begin
  ChildNodes['MemoryType'].NodeValue := Value;
end;

function TXMLComputerDataType.Get_NumMemorySlots: Integer;
begin
  Result := ChildNodes['NumMemorySlots'].NodeValue;
end;

procedure TXMLComputerDataType.Set_NumMemorySlots(Value: Integer);
begin
  ChildNodes['NumMemorySlots'].NodeValue := Value;
end;

function TXMLComputerDataType.Get_MemoryBanks: IXMLMemoryBanksType;
begin
  Result := ChildNodes['MemoryBanks'] as IXMLMemoryBanksType;
end;

function TXMLComputerDataType.Get_GPUIntf: WideString;
begin
  Result := ChildNodes['GPUIntf'].Text;
end;

procedure TXMLComputerDataType.Set_GPUIntf(Value: WideString);
begin
  ChildNodes['GPUIntf'].NodeValue := Value;
end;

{ TXMLHardDrivesType }

procedure TXMLHardDrivesType.AfterConstruction;
begin
  RegisterChildNode('HDChannel', TXMLHDChannelType);
  ItemTag := 'HDChannel';
  ItemInterface := IXMLHDChannelType;
  inherited;
end;

function TXMLHardDrivesType.Get_HDChannel(Index: Integer): IXMLHDChannelType;
begin
  Result := List[Index] as IXMLHDChannelType;
end;

function TXMLHardDrivesType.Add: IXMLHDChannelType;
begin
  Result := AddItem(-1) as IXMLHDChannelType;
end;

function TXMLHardDrivesType.Insert(const Index: Integer): IXMLHDChannelType;
begin
  Result := AddItem(Index) as IXMLHDChannelType;
end;

{ TXMLHDChannelType }

function TXMLHDChannelType.Get_Chtype: WideString;
begin
  Result := AttributeNodes['chtype'].Text;
end;

procedure TXMLHDChannelType.Set_Chtype(Value: WideString);
begin
  SetAttribute('chtype', Value);
end;

function TXMLHDChannelType.Get_Num: Integer;
begin
  Result := AttributeNodes['num'].NodeValue;
end;

procedure TXMLHDChannelType.Set_Num(Value: Integer);
begin
  SetAttribute('num', Value);
end;

{ TXMLHDChannelTypeList }

function TXMLHDChannelTypeList.Add: IXMLHDChannelType;
begin
  Result := AddItem(-1) as IXMLHDChannelType;
end;

function TXMLHDChannelTypeList.Insert(const Index: Integer): IXMLHDChannelType;
begin
  Result := AddItem(Index) as IXMLHDChannelType;
end;
function TXMLHDChannelTypeList.Get_Item(Index: Integer): IXMLHDChannelType;
begin
  Result := List[Index] as IXMLHDChannelType;
end;

{ TXMLOperatingSystemType }

function TXMLOperatingSystemType.Get_Platform: WideString;
begin
  Result := AttributeNodes['platform'].Text;
end;

procedure TXMLOperatingSystemType.Set_Platform(Value: WideString);
begin
  SetAttribute('platform', Value);
end;

{ TXMLMemoryBanksType }

procedure TXMLMemoryBanksType.AfterConstruction;
begin
  RegisterChildNode('Slot', TXMLSlotType);
  ItemTag := 'Slot';
  ItemInterface := IXMLSlotType;
  inherited;
end;

function TXMLMemoryBanksType.Get_Slot(Index: Integer): IXMLSlotType;
begin
  Result := List[Index] as IXMLSlotType;
end;

function TXMLMemoryBanksType.Add: IXMLSlotType;
begin
  Result := AddItem(-1) as IXMLSlotType;
end;

function TXMLMemoryBanksType.Insert(const Index: Integer): IXMLSlotType;
begin
  Result := AddItem(Index) as IXMLSlotType;
end;

{ TXMLSlotType }

function TXMLSlotType.Get_Memory_installed: WideString;
begin
  Result := AttributeNodes['memory_installed'].Text;
end;

procedure TXMLSlotType.Set_Memory_installed(Value: WideString);
begin
  SetAttribute('memory_installed', Value);
end;

function TXMLSlotType.Get_Num: Integer;
begin
  Result := AttributeNodes['num'].NodeValue;
end;

procedure TXMLSlotType.Set_Num(Value: Integer);
begin
  SetAttribute('num', Value);
end;

{ TXMLSpeakerDataType }

procedure TXMLSpeakerDataType.AfterConstruction;
begin
  RegisterChildNode('FrequencyResponse', TXMLFrequencyResponseType);
  inherited;
end;

function TXMLSpeakerDataType.Get_FrequencyResponse: IXMLFrequencyResponseType;
begin
  Result := ChildNodes['FrequencyResponse'] as IXMLFrequencyResponseType;
end;

function TXMLSpeakerDataType.Get_RMSPower: Integer;
begin
  Result := ChildNodes['RMSPower'].NodeValue;
end;

procedure TXMLSpeakerDataType.Set_RMSPower(Value: Integer);
begin
  ChildNodes['RMSPower'].NodeValue := Value;
end;

function TXMLSpeakerDataType.Get_SpeakerType: WideString;
begin
  Result := ChildNodes['SpeakerType'].Text;
end;

procedure TXMLSpeakerDataType.Set_SpeakerType(Value: WideString);
begin
  ChildNodes['SpeakerType'].NodeValue := Value;
end;

function TXMLSpeakerDataType.Get_NumSpeakers: WideString;
begin
  Result := ChildNodes['NumSpeakers'].Text;
end;

procedure TXMLSpeakerDataType.Set_NumSpeakers(Value: WideString);
begin
  ChildNodes['NumSpeakers'].NodeValue := Value;
end;

function TXMLSpeakerDataType.Get_Subwoofer: Boolean;
begin
  Result := ChildNodes['Subwoofer'].NodeValue;
end;

procedure TXMLSpeakerDataType.Set_Subwoofer(Value: Boolean);
begin
  ChildNodes['Subwoofer'].NodeValue := Value;
end;

function TXMLSpeakerDataType.Get_Surround: Boolean;
begin
  Result := ChildNodes['Surround'].NodeValue;
end;

procedure TXMLSpeakerDataType.Set_Surround(Value: Boolean);
begin
  ChildNodes['Surround'].NodeValue := Value;
end;

{ TXMLFrequencyResponseType }

function TXMLFrequencyResponseType.Get_Low: Integer;
begin
  Result := AttributeNodes['low'].NodeValue;
end;

procedure TXMLFrequencyResponseType.Set_Low(Value: Integer);
begin
  SetAttribute('low', Value);
end;

function TXMLFrequencyResponseType.Get_High: Integer;
begin
  Result := AttributeNodes['high'].NodeValue;
end;

procedure TXMLFrequencyResponseType.Set_High(Value: Integer);
begin
  SetAttribute('high', Value);
end;

{ TXMLDisplayCardDataType }

function TXMLDisplayCardDataType.Get_Interface_: WideString;
begin
  Result := ChildNodes['Interface'].Text;
end;

procedure TXMLDisplayCardDataType.Set_Interface_(Value: WideString);
begin
  ChildNodes['Interface'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_GraphicsChip: WideString;
begin
  Result := ChildNodes['GraphicsChip'].Text;
end;

procedure TXMLDisplayCardDataType.Set_GraphicsChip(Value: WideString);
begin
  ChildNodes['GraphicsChip'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_GPUFreq: Integer;
begin
  Result := ChildNodes['GPUFreq'].NodeValue;
end;

procedure TXMLDisplayCardDataType.Set_GPUFreq(Value: Integer);
begin
  ChildNodes['GPUFreq'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_MemoryFreq: Integer;
begin
  Result := ChildNodes['MemoryFreq'].NodeValue;
end;

procedure TXMLDisplayCardDataType.Set_MemoryFreq(Value: Integer);
begin
  ChildNodes['MemoryFreq'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_ShaderProcessors: Integer;
begin
  Result := ChildNodes['ShaderProcessors'].NodeValue;
end;

procedure TXMLDisplayCardDataType.Set_ShaderProcessors(Value: Integer);
begin
  ChildNodes['ShaderProcessors'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_BusWidth: Integer;
begin
  Result := ChildNodes['BusWidth'].NodeValue;
end;

procedure TXMLDisplayCardDataType.Set_BusWidth(Value: Integer);
begin
  ChildNodes['BusWidth'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_MemoryType: WideString;
begin
  Result := ChildNodes['MemoryType'].Text;
end;

procedure TXMLDisplayCardDataType.Set_MemoryType(Value: WideString);
begin
  ChildNodes['MemoryType'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_ROPs: Integer;
begin
  Result := ChildNodes['ROPs'].NodeValue;
end;

procedure TXMLDisplayCardDataType.Set_ROPs(Value: Integer);
begin
  ChildNodes['ROPs'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_TMUs: Integer;
begin
  Result := ChildNodes['TMUs'].NodeValue;
end;

procedure TXMLDisplayCardDataType.Set_TMUs(Value: Integer);
begin
  ChildNodes['TMUs'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_ShaderModel: WideString;
begin
  Result := ChildNodes['ShaderModel'].Text;
end;

procedure TXMLDisplayCardDataType.Set_ShaderModel(Value: WideString);
begin
  ChildNodes['ShaderModel'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_DirectXVersion: Integer;
begin
  Result := ChildNodes['DirectXVersion'].NodeValue;
end;

procedure TXMLDisplayCardDataType.Set_DirectXVersion(Value: Integer);
begin
  ChildNodes['DirectXVersion'].NodeValue := Value;
end;

function TXMLDisplayCardDataType.Get_ShaderFreq: Integer;
begin
  Result := ChildNodes['ShaderFreq'].NodeValue;
end;

procedure TXMLDisplayCardDataType.Set_ShaderFreq(Value: Integer);
begin
  ChildNodes['ShaderFreq'].NodeValue := Value;
end;

{ TXMLSynthDataType }

procedure TXMLSynthDataType.AfterConstruction;
begin
  RegisterChildNode('Filters', TXMLFiltersType);
  RegisterChildNode('Keyboard', TXMLKeyboardType);
  RegisterChildNode('PresetMemory', TXMLPresetMemoryType);
  RegisterChildNode('Oscillators', TXMLOscillatorsType);
  inherited;
end;

function TXMLSynthDataType.Get_Monophonic: Boolean;
begin
  Result := ChildNodes['Monophonic'].NodeValue;
end;

procedure TXMLSynthDataType.Set_Monophonic(Value: Boolean);
begin
  ChildNodes['Monophonic'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_Polyphony: Integer;
begin
  Result := ChildNodes['Polyphony'].NodeValue;
end;

procedure TXMLSynthDataType.Set_Polyphony(Value: Integer);
begin
  ChildNodes['Polyphony'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_Filters: IXMLFiltersType;
begin
  Result := ChildNodes['Filters'] as IXMLFiltersType;
end;

function TXMLSynthDataType.Get_VCOCount: Integer;
begin
  Result := ChildNodes['VCOCount'].NodeValue;
end;

procedure TXMLSynthDataType.Set_VCOCount(Value: Integer);
begin
  ChildNodes['VCOCount'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_Keyboard: IXMLKeyboardType;
begin
  Result := ChildNodes['Keyboard'] as IXMLKeyboardType;
end;

function TXMLSynthDataType.Get_SuitableGenres: WideString;
begin
  Result := ChildNodes['SuitableGenres'].Text;
end;

procedure TXMLSynthDataType.Set_SuitableGenres(Value: WideString);
begin
  ChildNodes['SuitableGenres'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_OscPerVoice: Integer;
begin
  Result := ChildNodes['OscPerVoice'].NodeValue;
end;

procedure TXMLSynthDataType.Set_OscPerVoice(Value: Integer);
begin
  ChildNodes['OscPerVoice'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_SubOscillators: Integer;
begin
  Result := ChildNodes['SubOscillators'].NodeValue;
end;

procedure TXMLSynthDataType.Set_SubOscillators(Value: Integer);
begin
  ChildNodes['SubOscillators'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_MultiTimbral: Integer;
begin
  Result := ChildNodes['MultiTimbral'].NodeValue;
end;

procedure TXMLSynthDataType.Set_MultiTimbral(Value: Integer);
begin
  ChildNodes['MultiTimbral'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_LFOCount: Integer;
begin
  Result := ChildNodes['LFOCount'].NodeValue;
end;

procedure TXMLSynthDataType.Set_LFOCount(Value: Integer);
begin
  ChildNodes['LFOCount'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_PresetMemory: IXMLPresetMemoryType;
begin
  Result := ChildNodes['PresetMemory'] as IXMLPresetMemoryType;
end;

function TXMLSynthDataType.Get_Aftertouch: Boolean;
begin
  Result := ChildNodes['Aftertouch'].NodeValue;
end;

procedure TXMLSynthDataType.Set_Aftertouch(Value: Boolean);
begin
  ChildNodes['Aftertouch'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_VelocitySensitive: Boolean;
begin
  Result := ChildNodes['VelocitySensitive'].NodeValue;
end;

procedure TXMLSynthDataType.Set_VelocitySensitive(Value: Boolean);
begin
  ChildNodes['VelocitySensitive'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_HasSamples: Boolean;
begin
  Result := ChildNodes['HasSamples'].NodeValue;
end;

procedure TXMLSynthDataType.Set_HasSamples(Value: Boolean);
begin
  ChildNodes['HasSamples'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_SampleROMSize: Integer;
begin
  Result := ChildNodes['SampleROMSize'].NodeValue;
end;

procedure TXMLSynthDataType.Set_SampleROMSize(Value: Integer);
begin
  ChildNodes['SampleROMSize'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_ExpandedROM: Integer;
begin
  Result := ChildNodes['ExpandedROM'].NodeValue;
end;

procedure TXMLSynthDataType.Set_ExpandedROM(Value: Integer);
begin
  ChildNodes['ExpandedROM'].NodeValue := Value;
end;

function TXMLSynthDataType.Get_Oscillators: IXMLOscillatorsType;
begin
  Result := ChildNodes['Oscillators'] as IXMLOscillatorsType;
end;

{ TXMLFiltersType }

procedure TXMLFiltersType.AfterConstruction;
begin
  RegisterChildNode('Filter', TXMLFilterType);
  ItemTag := 'Filter';
  ItemInterface := IXMLFilterType;
  inherited;
end;

function TXMLFiltersType.Get_Filter(Index: Integer): IXMLFilterType;
begin
  Result := List[Index] as IXMLFilterType;
end;

function TXMLFiltersType.Add: IXMLFilterType;
begin
  Result := AddItem(-1) as IXMLFilterType;
end;

function TXMLFiltersType.Insert(const Index: Integer): IXMLFilterType;
begin
  Result := AddItem(Index) as IXMLFilterType;
end;

{ TXMLFilterType }

function TXMLFilterType.Get_Db: Integer;
begin
  Result := AttributeNodes['db'].NodeValue;
end;

procedure TXMLFilterType.Set_Db(Value: Integer);
begin
  SetAttribute('db', Value);
end;

function TXMLFilterType.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLFilterType.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

{ TXMLKeyboardType }

function TXMLKeyboardType.Get_Weighted: WideString;
begin
  Result := AttributeNodes['weighted'].Text;
end;

procedure TXMLKeyboardType.Set_Weighted(Value: WideString);
begin
  SetAttribute('weighted', Value);
end;

{ TXMLPresetMemoryType }

procedure TXMLPresetMemoryType.AfterConstruction;
begin
  RegisterChildNode('ProgramBank', TXMLProgramBankType);
  ItemTag := 'ProgramBank';
  ItemInterface := IXMLProgramBankType;
  inherited;
end;

function TXMLPresetMemoryType.Get_ProgramBank(Index: Integer): IXMLProgramBankType;
begin
  Result := List[Index] as IXMLProgramBankType;
end;

function TXMLPresetMemoryType.Add: IXMLProgramBankType;
begin
  Result := AddItem(-1) as IXMLProgramBankType;
end;

function TXMLPresetMemoryType.Insert(const Index: Integer): IXMLProgramBankType;
begin
  Result := AddItem(Index) as IXMLProgramBankType;
end;

{ TXMLProgramBankType }

function TXMLProgramBankType.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLProgramBankType.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

{ TXMLOscillatorsType }

procedure TXMLOscillatorsType.AfterConstruction;
begin
  RegisterChildNode('Osc', TXMLOscType);
  ItemTag := 'Osc';
  ItemInterface := IXMLOscType;
  inherited;
end;

function TXMLOscillatorsType.Get_Osc(Index: Integer): IXMLOscType;
begin
  Result := List[Index] as IXMLOscType;
end;

function TXMLOscillatorsType.Add: IXMLOscType;
begin
  Result := AddItem(-1) as IXMLOscType;
end;

function TXMLOscillatorsType.Insert(const Index: Integer): IXMLOscType;
begin
  Result := AddItem(Index) as IXMLOscType;
end;

{ TXMLOscType }

function TXMLOscType.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLOscType.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

function TXMLOscType.Get_Count: Integer;
begin
  Result := AttributeNodes['count'].NodeValue;
end;

procedure TXMLOscType.Set_Count(Value: Integer);
begin
  SetAttribute('count', Value);
end;

{ TXMLHDDataType }

function TXMLHDDataType.Get_StorageCapacity: Integer;
begin
  Result := ChildNodes['StorageCapacity'].NodeValue;
end;

procedure TXMLHDDataType.Set_StorageCapacity(Value: Integer);
begin
  ChildNodes['StorageCapacity'].NodeValue := Value;
end;

function TXMLHDDataType.Get_Interface_: WideString;
begin
  Result := ChildNodes['Interface'].Text;
end;

procedure TXMLHDDataType.Set_Interface_(Value: WideString);
begin
  ChildNodes['Interface'].NodeValue := Value;
end;

function TXMLHDDataType.Get_External: Boolean;
begin
  Result := ChildNodes['External'].NodeValue;
end;

procedure TXMLHDDataType.Set_External(Value: Boolean);
begin
  ChildNodes['External'].NodeValue := Value;
end;

function TXMLHDDataType.Get_RPM: Integer;
begin
  Result := ChildNodes['RPM'].NodeValue;
end;

procedure TXMLHDDataType.Set_RPM(Value: Integer);
begin
  ChildNodes['RPM'].NodeValue := Value;
end;

function TXMLHDDataType.Get_CacheSize: Integer;
begin
  Result := ChildNodes['CacheSize'].NodeValue;
end;

procedure TXMLHDDataType.Set_CacheSize(Value: Integer);
begin
  ChildNodes['CacheSize'].NodeValue := Value;
end;

function TXMLHDDataType.Get_SeekTime: Extended;
begin
  Result := ChildNodes['SeekTime'].NodeValue;
end;

procedure TXMLHDDataType.Set_SeekTime(Value: Extended);
begin
  ChildNodes['SeekTime'].NodeValue := Value;
end;

{ TXMLMemoryDataType }

procedure TXMLMemoryDataType.AfterConstruction;
begin
  RegisterChildNode('Latencies', TXMLLatenciesType);
  inherited;
end;

function TXMLMemoryDataType.Get_ModuleSize: Integer;
begin
  Result := ChildNodes['ModuleSize'].NodeValue;
end;

procedure TXMLMemoryDataType.Set_ModuleSize(Value: Integer);
begin
  ChildNodes['ModuleSize'].NodeValue := Value;
end;

function TXMLMemoryDataType.Get_Type_: WideString;
begin
  Result := ChildNodes['Type'].Text;
end;

procedure TXMLMemoryDataType.Set_Type_(Value: WideString);
begin
  ChildNodes['Type'].NodeValue := Value;
end;

function TXMLMemoryDataType.Get_Speed: Integer;
begin
  Result := ChildNodes['Speed'].NodeValue;
end;

procedure TXMLMemoryDataType.Set_Speed(Value: Integer);
begin
  ChildNodes['Speed'].NodeValue := Value;
end;

function TXMLMemoryDataType.Get_ECC: Boolean;
begin
  Result := ChildNodes['ECC'].NodeValue;
end;

procedure TXMLMemoryDataType.Set_ECC(Value: Boolean);
begin
  ChildNodes['ECC'].NodeValue := Value;
end;

function TXMLMemoryDataType.Get_CASLatency: WideString;
begin
  Result := ChildNodes['CASLatency'].Text;
end;

procedure TXMLMemoryDataType.Set_CASLatency(Value: WideString);
begin
  ChildNodes['CASLatency'].NodeValue := Value;
end;

function TXMLMemoryDataType.Get_Latencies: IXMLLatenciesType;
begin
  Result := ChildNodes['Latencies'] as IXMLLatenciesType;
end;

{ TXMLLatenciesType }

function TXMLLatenciesType.Get_TCL: Integer;
begin
  Result := AttributeNodes['TCL'].NodeValue;
end;

procedure TXMLLatenciesType.Set_TCL(Value: Integer);
begin
  SetAttribute('TCL', Value);
end;

function TXMLLatenciesType.Get_Trcd: Integer;
begin
  Result := AttributeNodes['Trcd'].NodeValue;
end;

procedure TXMLLatenciesType.Set_Trcd(Value: Integer);
begin
  SetAttribute('Trcd', Value);
end;

function TXMLLatenciesType.Get_Trp: Integer;
begin
  Result := AttributeNodes['Trp'].NodeValue;
end;

procedure TXMLLatenciesType.Set_Trp(Value: Integer);
begin
  SetAttribute('Trp', Value);
end;

function TXMLLatenciesType.Get_Tras: Integer;
begin
  Result := AttributeNodes['Tras'].NodeValue;
end;

procedure TXMLLatenciesType.Set_Tras(Value: Integer);
begin
  SetAttribute('Tras', Value);
end;

{ TXMLCategorizationType }

function TXMLCategorizationType.Get_MainCategory: WideString;
begin
  Result := ChildNodes['MainCategory'].Text;
end;

procedure TXMLCategorizationType.Set_MainCategory(Value: WideString);
begin
  ChildNodes['MainCategory'].NodeValue := Value;
end;

function TXMLCategorizationType.Get_SubCategory: WideString;
begin
  Result := ChildNodes['SubCategory'].Text;
end;

procedure TXMLCategorizationType.Set_SubCategory(Value: WideString);
begin
  ChildNodes['SubCategory'].NodeValue := Value;
end;

{ TXMLIOConnectorsType }

procedure TXMLIOConnectorsType.AfterConstruction;
begin
  RegisterChildNode('Connector', TXMLConnectorType);
  ItemTag := 'Connector';
  ItemInterface := IXMLConnectorType;
  inherited;
end;

function TXMLIOConnectorsType.Get_Connector(Index: Integer): IXMLConnectorType;
begin
  Result := List[Index] as IXMLConnectorType;
end;

function TXMLIOConnectorsType.Add: IXMLConnectorType;
begin
  Result := AddItem(-1) as IXMLConnectorType;
end;

function TXMLIOConnectorsType.Insert(const Index: Integer): IXMLConnectorType;
begin
  Result := AddItem(Index) as IXMLConnectorType;
end;

{ TXMLConnectorType }

function TXMLConnectorType.Get_Id: WideString;
begin
  Result := AttributeNodes['id'].Text;
end;

procedure TXMLConnectorType.Set_Id(Value: WideString);
begin
  SetAttribute('id', Value);
end;

function TXMLConnectorType.Get_Direction: WideString;
begin
  Result := AttributeNodes['direction'].Text;
end;

procedure TXMLConnectorType.Set_Direction(Value: WideString);
begin
  SetAttribute('direction', Value);
end;

function TXMLConnectorType.Get_Interface_: WideString;
begin
  Result := AttributeNodes['interface'].Text;
end;

procedure TXMLConnectorType.Set_Interface_(Value: WideString);
begin
  SetAttribute('interface', Value);
end;

{ TXMLAttachedHardwareType }

procedure TXMLAttachedHardwareType.AfterConstruction;
begin
  RegisterChildNode('Attachment', TXMLAttachmentType);
  ItemTag := 'Attachment';
  ItemInterface := IXMLAttachmentType;
  inherited;
end;

function TXMLAttachedHardwareType.Get_Attachment(Index: Integer): IXMLAttachmentType;
begin
  Result := List[Index] as IXMLAttachmentType;
end;

function TXMLAttachedHardwareType.Add: IXMLAttachmentType;
begin
  Result := AddItem(-1) as IXMLAttachmentType;
end;

function TXMLAttachedHardwareType.Insert(const Index: Integer): IXMLAttachmentType;
begin
  Result := AddItem(Index) as IXMLAttachmentType;
end;

{ TXMLAttachmentType }

function TXMLAttachmentType.Get_Attached_input: WideString;
begin
  Result := AttributeNodes['attached_input'].Text;
end;

procedure TXMLAttachmentType.Set_Attached_input(Value: WideString);
begin
  SetAttribute('attached_input', Value);
end;

end. 