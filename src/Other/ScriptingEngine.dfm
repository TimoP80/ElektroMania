object ScriptEngine: TScriptEngine
  OldCreateOrder = False
  Height = 293
  Width = 296
  object DelphiWebScriptII1: TDelphiWebScript
    Config.CompilerOptions = []
    Left = 40
    Top = 40
  end
  object dws2Unit1: TdwsUnit
    Script = DelphiWebScriptII1
    Functions = <
      item
        Name = 'GetHelpString'
        Parameters = <
          item
            Name = 'lookup_id'
            DataType = 'String'
          end>
        ResultType = 'String'
        OnEval = dws2Unit1FunctionsGetHelpStringEval
      end
      item
        Name = 'AddIOConnector'
        Parameters = <
          item
            Name = 'Name'
            DataType = 'String'
          end
          item
            Name = 'Direction'
            DataType = 'String'
          end
          item
            Name = 'Intrface'
            DataType = 'String'
          end
          item
            Name = 'Device'
            DataType = 'String'
          end
          item
            Name = 'Id'
            DataType = 'String'
          end>
        OnEval = dws2Unit1FunctionsAddIOConnectorEval
      end
      item
        Name = 'GetSelectedDeviceName'
        ResultType = 'String'
        OnEval = dws2Unit1FunctionsGetSelectedDeviceNameEval
      end
      item
        Name = 'RefreshConnectors'
        OnEval = dws2Unit1FunctionsRefreshConnectorsEval
      end
      item
        Name = 'ClearConnectors'
        Parameters = <
          item
            Name = 'Device'
            DataType = 'String'
          end>
        OnEval = dws2Unit1FunctionsClearConnectorsEval
      end
      item
        Name = 'AddCountry'
        Parameters = <
          item
            Name = 'Name'
            DataType = 'String'
          end
          item
            Name = 'shortcode'
            DataType = 'String'
          end
          item
            Name = 'lastnamesid'
            DataType = 'String'
          end
          item
            Name = 'countryid'
            DataType = 'String'
          end
          item
            Name = 'has_states'
            DataType = 'Integer'
          end>
      end
      item
        Name = 'AddCity'
        Parameters = <
          item
            Name = 'ID'
            DataType = 'String'
          end
          item
            Name = 'Name'
            DataType = 'String'
          end
          item
            Name = 'Population'
            DataType = 'Integer'
          end
          item
            Name = 'State'
            DataType = 'String'
          end>
        OnEval = dws2Unit1FunctionsAddCityEval
      end
      item
        Name = 'GetSelectedCountryName'
        OnEval = dws2Unit1FunctionsGetSelectedCountryNameEval
      end
      item
        Name = 'Editor_RefreshCities'
        OnEval = dws2Unit1FunctionsEditor_RefreshCitiesEval
      end
      item
        Name = 'SelectCountry'
        Parameters = <
          item
            Name = 'Name'
            DataType = 'String'
          end>
        ResultType = 'Boolean'
        OnEval = dws2Unit1FunctionsSelectCountryEval
      end
      item
        Name = 'Editor_ClearCityList'
        OnEval = dws2Unit1FunctionsEditor_ClearCityListEval
      end
      item
        Name = 'Editor_GetRecordLabelCount'
        ResultType = 'Integer'
        OnEval = dws2Unit1FunctionsEditor_GetRecordLabelCountEval
      end
      item
        Name = 'Editor_GetRecordLabelInfo'
        Parameters = <
          item
            Name = 'Index'
            DataType = 'Integer'
          end>
        ResultType = 'TRecordLabelInfo'
        OnEval = dws2Unit1FunctionsGetRecordLabelInfoEval
      end
      item
        Name = 'DebugMessage'
        Parameters = <
          item
            Name = 'str'
            DataType = 'String'
          end>
        OnEval = dws2Unit1FunctionsDebugMessageEval
      end
      item
        Name = 'DisplayDebugScreen'
        OnEval = dws2Unit1FunctionsDisplayDebugScreenEval
      end
      item
        Name = 'ScriptEditor_AddComment'
        Parameters = <
          item
            Name = 'str'
            DataType = 'String'
          end>
        OnEval = dws2Unit1FunctionsScriptEditor_AddCommentEval
      end
      item
        Name = 'ScriptEditor_AddLine'
        Parameters = <
          item
            Name = 'str'
            DataType = 'String'
          end>
        OnEval = dws2Unit1FunctionsScriptEditor_AddLineEval
      end
      item
        Name = 'Game_GetRecordLabelCount'
        ResultType = 'Integer'
        OnEval = dws2Unit1FunctionsGame_GetRecordLabelCountEval
      end
      item
        Name = 'Game_GetRecordLabelInfo'
        Parameters = <
          item
            Name = 'Index'
            DataType = 'Integer'
          end>
        ResultType = 'TRecordLabelInfo'
        OnEval = dws2Unit1FunctionsGame_GetRecordLabelInfoEval
      end
      item
        Name = 'Editor_SetRecordLabelInfo'
        Parameters = <
          item
            Name = 'Data'
            DataType = 'TRecordLabelInfo'
          end
          item
            Name = 'Index'
            DataType = 'Integer'
          end>
        OnEval = dws2Unit1FunctionsEditor_SetRecordLabelInfoEval
      end
      item
        Name = 'Band_CurrentScriptExecutor'
        ResultType = 'TBandInfo'
        OnEval = dws2Unit1FunctionsBand_CurrentScriptExecutorEval
      end
      item
        Name = 'Game_UseSongGenerator'
        Parameters = <
          item
            Name = 'id'
            DataType = 'String'
          end>
        ResultType = 'String'
        OnEval = dws2Unit1FunctionsGame_UseSongGeneratorEval
      end
      item
        Name = 'Game_GenerateDefaultTrackname'
        Parameters = <
          item
            Name = 'genre'
            DataType = 'String'
          end>
        ResultType = 'String'
        OnEval = dws2Unit1FunctionsGame_GenerateDefaultTracknameEval
      end
      item
        Name = 'CurrentAI_GenerateSingle'
        Parameters = <
          item
            Name = 'numdays'
            DataType = 'Integer'
            HasDefaultValue = True
            DefaultValue = 1
          end>
        ResultType = 'TReleaseInfo'
        OnEval = dws2Unit1FunctionsCurrentAI_GenerateSingleEval
      end
      item
        Name = 'CurrentAI_GenerateAlbum'
        Parameters = <
          item
            Name = 'numdays'
            DataType = 'Integer'
            HasDefaultValue = True
            DefaultValue = 1
          end>
        OnEval = dws2Unit1FunctionsCurrentAI_GenerateAlbumEval
      end
      item
        Name = 'CurrentAI_NumReleasesOnQueue'
        ResultType = 'Integer'
        OnEval = dws2Unit1FunctionsNumReleasesOnQueueEval
      end
      item
        Name = 'GetStaticTextString'
        Parameters = <
          item
            Name = 'text_id'
            DataType = 'String'
          end
          item
            Name = 'textdb_name'
            DataType = 'String'
          end>
        ResultType = 'String'
        OnEval = dws2Unit1FunctionsGetStaticTextStringEval
      end
      item
        Name = 'ReplaceString'
        Parameters = <
          item
            Name = 'stringsrc'
            DataType = 'String'
          end
          item
            Name = 'find'
            DataType = 'String'
          end
          item
            Name = 'replace'
            DataType = 'String'
          end>
        ResultType = 'String'
        OnEval = dws2Unit1FunctionsReplaceStringEval
      end
      item
        Name = 'AddGameWorldNews'
        Parameters = <
          item
            Name = 'TriggerDate'
            DataType = 'String'
          end
          item
            Name = 'Title'
            DataType = 'String'
          end
          item
            Name = 'Storytext'
            DataType = 'String'
          end>
        OnEval = dws2Unit1FunctionsAddGameWorldNewsEval
      end>
    Records = <
      item
        Name = 'TRecordLabelInfo'
        Members = <
          item
            Name = 'Name'
            DataType = 'String'
          end
          item
            Name = 'LogoImage'
            DataType = 'String'
          end
          item
            Name = 'EstablishedYear'
            DataType = 'Integer'
          end
          item
            Name = 'FoundedDate'
            DataType = 'String'
          end
          item
            Name = 'Cash'
            DataType = 'Float'
          end
          item
            Name = 'Contact'
            DataType = 'String'
          end
          item
            Name = 'DemoQualityMinimum'
            DataType = 'Integer'
          end
          item
            Name = 'ArtistAgeLimit'
            DataType = 'Integer'
          end
          item
            Name = 'ReleasesMainGenre'
            DataType = 'String'
          end
          item
            Name = 'ReleasesSubGenre'
            DataType = 'String'
          end
          item
            Name = 'LabelURL'
            DataType = 'String'
          end
          item
            Name = 'SignedArtistCount'
            DataType = 'Integer'
          end>
        Properties = <>
      end
      item
        Name = 'TBandInfo'
        Members = <
          item
            Name = 'Name'
            DataType = 'String'
          end
          item
            Name = 'genre'
            DataType = 'String'
          end
          item
            Name = 'is_signed'
            DataType = 'Boolean'
          end>
        Properties = <>
      end
      item
        Name = 'TReleaseInfo'
        Members = <
          item
            Name = 'ReleaseName'
            DataType = 'String'
          end
          item
            Name = 'RecordLabel'
            DataType = 'String'
          end
          item
            Name = 'NumTracks'
            DataType = 'Integer'
          end
          item
            Name = 'ReleaseIndex'
            DataType = 'Integer'
          end
          item
            Name = 'ReleaseDate'
            DataType = 'String'
          end>
        Properties = <>
      end>
    UnitName = 'EngineFunctions'
    Variables = <
      item
        Name = 'game_date'
        DataType = 'String'
        OnReadVar = dws2Unit1Variablesgame_dateReadVar
      end
      item
        Name = 'game_date_string'
        DataType = 'String'
      end>
    StaticSymbols = False
    Left = 88
    Top = 16
  end
  inline dws2ClassesLib1: TdwsClassesLib
    OldCreateOrder = False
    Script = DelphiWebScriptII1
    Left = 136
    Top = 32
    Height = 0
    Width = 0
  end
  object dws2GUIFunctions1: TdwsGUIFunctions
    Left = 168
    Top = 128
  end
end
