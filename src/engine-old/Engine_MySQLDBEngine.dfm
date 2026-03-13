object DBEngine: TDBEngine
  OldCreateOrder = False
  Height = 343
  Width = 445
  object usrmyqry1: TUniQuery
    Connection = con1
    Left = 152
    Top = 8
  end
  object con1: TUniConnection
    ProviderName = 'MySQL'
    Username = 'root'
    Server = 'localhost'
    LoginPrompt = False
    Left = 16
    Top = 80
    EncryptedPassword = '8BFFB2FF8CFFAFFFCEFFC6FFC7FFCFFF'
  end
  object usruser: TUniQuery
    Connection = con1
    Left = 168
    Top = 152
  end
  object usrusertemp: TUniQuery
    Connection = con1
    Left = 216
    Top = 24
  end
  object usrtopicdata: TUniQuery
    Connection = con1
    Left = 56
  end
  object usrprevposttemp: TUniQuery
    Connection = con1
    Left = 88
    Top = 104
  end
  object usr1: TUniQuery
    Left = 304
    Top = 312
  end
  object usrforumdata: TUniQuery
    Connection = con1
    Left = 160
    Top = 74
  end
  object usrprevusertemp: TUniQuery
    Connection = con1
    Left = 96
    Top = 23
  end
  object usrfieldres: TUniQuery
    Connection = con1
    Left = 280
    Top = 480
  end
  object MySQLUniProvider1: TMySQLUniProvider
    Left = 264
    Top = 208
  end
end
