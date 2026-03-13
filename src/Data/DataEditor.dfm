object Form3: TForm3
  Left = 824
  Top = 96
  BorderIcons = []
  Caption = 'Game Data Editor'
  ClientHeight = 813
  ClientWidth = 840
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  Menu = MainMenu2
  OldCreateOrder = False
  Position = poMainFormCenter
  ShowHint = True
  OnClick = ad_filelistClick
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 14
  object Label195: TLabel
    Left = 248
    Top = 120
    Width = 73
    Height = 14
    Caption = 'Texture Fillrate:'
  end
  object Label358: TLabel
    Left = 544
    Top = 568
    Width = 3
    Height = 14
  end
  object PageControl1: TPageControl
    Left = 8
    Top = 32
    Width = 825
    Height = 737
    ActivePage = TabSheet18
    MultiLine = True
    PopupMenu = PopupMenu3
    TabOrder = 0
    object TabSheet47: TTabSheet
      Caption = 'Global Tools'
      ImageIndex = 16
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object PageControl10: TPageControl
        Left = 8
        Top = 8
        Width = 801
        Height = 641
        ActivePage = TabSheet58
        TabOrder = 0
        object TabSheet58: TTabSheet
          Caption = 'GFX Database viewer'
          object Label312: TLabel
            Left = 8
            Top = 16
            Width = 39
            Height = 14
            Caption = 'Folders:'
          end
          object Label313: TLabel
            Left = 296
            Top = 16
            Width = 78
            Height = 14
            Caption = 'Folder contents:'
          end
          object folderlist: TListBox
            Left = 9
            Top = 32
            Width = 281
            Height = 153
            ItemHeight = 14
            TabOrder = 0
            OnClick = folderlistClick
          end
          object filelist: TListBox
            Left = 296
            Top = 32
            Width = 481
            Height = 153
            ItemHeight = 14
            Sorted = True
            TabOrder = 1
            OnClick = filelistClick
          end
          object Image321: TImage32
            Left = 9
            Top = 191
            Width = 777
            Height = 409
            Bitmap.DrawMode = dmTransparent
            Bitmap.ResamplerClassName = 'TKernelResampler'
            Bitmap.Resampler.KernelClassName = 'TCubicKernel'
            Bitmap.Resampler.Kernel.Coeff = -0.500000000000000000
            Bitmap.Resampler.KernelMode = kmDynamic
            Bitmap.Resampler.TableSize = 32
            BitmapAlign = baCenter
            Scale = 1.000000000000000000
            ScaleMode = smResize
            TabOrder = 2
          end
        end
        object TabSheet59: TTabSheet
          Caption = 'Mod manager'
          ImageIndex = 1
          object Label314: TLabel
            Left = 8
            Top = 16
            Width = 62
            Height = 14
            Caption = 'List of mods:'
          end
          object Label318: TLabel
            Left = 8
            Top = 360
            Width = 152
            Height = 14
            Caption = 'Currently Loaded Mod Data:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object currentmod: TLabel
            Left = 8
            Top = 376
            Width = 217
            Height = 14
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object modlist: TListBox
            Left = 8
            Top = 32
            Width = 185
            Height = 241
            Style = lbOwnerDrawVariable
            ItemHeight = 14
            TabOrder = 0
            OnClick = modlistClick
            OnDrawItem = modlistDrawItem
          end
          object GroupBox16: TGroupBox
            Left = 208
            Top = 16
            Width = 577
            Height = 593
            Caption = 'Mod Info'
            TabOrder = 1
            object Label315: TLabel
              Left = 8
              Top = 40
              Width = 34
              Height = 14
              Caption = 'Name:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label316: TLabel
              Left = 8
              Top = 72
              Width = 41
              Height = 14
              Caption = 'Author:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label317: TLabel
              Left = 8
              Top = 104
              Width = 93
              Height = 14
              Caption = 'Mod description:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label319: TLabel
              Left = 8
              Top = 288
              Width = 64
              Height = 14
              Caption = 'Mod image:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object modname: TEdit
              Left = 96
              Top = 32
              Width = 273
              Height = 22
              TabOrder = 0
              OnKeyUp = modnameKeyUp
            end
            object modauthor: TEdit
              Left = 96
              Top = 64
              Width = 193
              Height = 22
              TabOrder = 1
              OnKeyUp = modauthorKeyUp
            end
            object moddescr: TMemo
              Left = 8
              Top = 120
              Width = 561
              Height = 153
              TabOrder = 2
              OnKeyUp = moddescrKeyUp
            end
            object modpic: TImage32
              Left = 8
              Top = 304
              Width = 561
              Height = 281
              Bitmap.ResamplerClassName = 'TKernelResampler'
              Bitmap.Resampler.KernelClassName = 'TLanczosKernel'
              Bitmap.Resampler.Kernel.Width = 3.000000000000000000
              Bitmap.Resampler.KernelMode = kmDynamic
              Bitmap.Resampler.TableSize = 32
              BitmapAlign = baTopLeft
              Scale = 1.000000000000000000
              ScaleMode = smResize
              TabOrder = 3
            end
            object Button233: TButton
              Left = 104
              Top = 280
              Width = 97
              Height = 17
              Caption = 'Change'
              TabOrder = 4
              OnClick = Button233Click
            end
          end
          object Button182: TButton
            Left = 8
            Top = 280
            Width = 105
            Height = 25
            Caption = 'Create New Mod'
            TabOrder = 2
            OnClick = Button182Click
          end
          object Button183: TButton
            Left = 8
            Top = 312
            Width = 105
            Height = 25
            Caption = 'Set as active'
            TabOrder = 3
            OnClick = Button183Click
          end
          object packmod: TButton
            Left = 16
            Top = 576
            Width = 145
            Height = 25
            Caption = 'Package Mod'
            Enabled = False
            TabOrder = 4
            OnClick = packmodClick
          end
          object Button240: TButton
            Left = 120
            Top = 280
            Width = 73
            Height = 25
            Caption = 'Refresh list'
            TabOrder = 5
            OnClick = Button240Click
          end
        end
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'Countries'
      object Label16: TLabel
        Left = 8
        Top = 16
        Width = 57
        Height = 14
        Caption = 'Country list:'
      end
      object Label18: TLabel
        Left = 368
        Top = 24
        Width = 70
        Height = 14
        Caption = 'Country name:'
      end
      object Label19: TLabel
        Left = 592
        Top = 24
        Width = 65
        Height = 14
        Caption = 'firstnames id:'
      end
      object Label20: TLabel
        Left = 592
        Top = 64
        Width = 63
        Height = 14
        Caption = 'lastnames id:'
      end
      object Label22: TLabel
        Left = 504
        Top = 64
        Width = 58
        Height = 14
        Caption = 'short_code:'
      end
      object Label108: TLabel
        Left = 376
        Top = 392
        Width = 120
        Height = 14
        Caption = 'Overall World Population:'
      end
      object Label109: TLabel
        Left = 376
        Top = 424
        Width = 118
        Height = 14
        Caption = 'Country Total Population:'
      end
      object worldpop: TLabel
        Left = 512
        Top = 392
        Width = 89
        Height = 13
        AutoSize = False
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object countrypop: TLabel
        Left = 512
        Top = 424
        Width = 89
        Height = 13
        AutoSize = False
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object countrylist: TListBox
        Left = 0
        Top = 32
        Width = 337
        Height = 417
        ItemHeight = 14
        TabOrder = 0
        OnClick = countrylistClick
      end
      object GroupBox3: TGroupBox
        Left = 360
        Top = 104
        Width = 441
        Height = 257
        Caption = 'City list:'
        TabOrder = 1
        object Label17: TLabel
          Left = 224
          Top = 24
          Width = 30
          Height = 14
          Caption = 'Name:'
        end
        object Label21: TLabel
          Left = 224
          Top = 104
          Width = 52
          Height = 14
          Caption = 'Population:'
        end
        object stateslabel: TLabel
          Left = 224
          Top = 144
          Width = 28
          Height = 14
          Caption = 'State:'
        end
        object Label23: TLabel
          Left = 224
          Top = 64
          Width = 76
          Height = 14
          Caption = 'CityID (internal):'
        end
        object citylist: TListBox
          Left = 8
          Top = 24
          Width = 209
          Height = 193
          ItemHeight = 14
          TabOrder = 0
          OnClick = citylistClick
        end
        object Button13: TButton
          Left = 8
          Top = 224
          Width = 65
          Height = 25
          Caption = 'Add'
          TabOrder = 1
          OnClick = Button13Click
        end
        object Button14: TButton
          Left = 80
          Top = 224
          Width = 65
          Height = 25
          Caption = 'Delete'
          TabOrder = 2
          OnClick = Button14Click
        end
        object cityname: TEdit
          Left = 224
          Top = 40
          Width = 209
          Height = 22
          TabOrder = 3
          OnKeyUp = citynameKeyUp
        end
        object population: TEdit
          Left = 224
          Top = 120
          Width = 201
          Height = 22
          TabOrder = 4
          OnKeyUp = populationKeyUp
        end
        object statesel: TComboBox
          Left = 224
          Top = 160
          Width = 209
          Height = 22
          TabOrder = 5
          OnClick = stateselClick
        end
        object cityID: TEdit
          Left = 224
          Top = 80
          Width = 201
          Height = 22
          TabOrder = 6
          OnKeyUp = cityIDKeyUp
        end
      end
      object hasstates: TCheckBox
        Left = 368
        Top = 72
        Width = 113
        Height = 17
        Caption = 'Country has states'
        TabOrder = 2
      end
      object countryname: TEdit
        Left = 368
        Top = 40
        Width = 209
        Height = 22
        TabOrder = 3
        OnKeyUp = countrynameKeyUp
      end
      object firstnamesid: TComboBox
        Left = 592
        Top = 40
        Width = 145
        Height = 22
        TabOrder = 4
        OnClick = firstnamesidClick
      end
      object lastnamesid: TComboBox
        Left = 592
        Top = 80
        Width = 145
        Height = 22
        TabOrder = 5
        OnClick = lastnamesidClick
      end
      object Button15: TButton
        Left = 208
        Top = 456
        Width = 65
        Height = 25
        Caption = 'Add'
        TabOrder = 6
        OnClick = Button15Click
      end
      object Button16: TButton
        Left = 280
        Top = 456
        Width = 57
        Height = 25
        Caption = 'Delete'
        TabOrder = 7
        OnClick = Button16Click
      end
      object shortcode: TEdit
        Left = 504
        Top = 80
        Width = 73
        Height = 22
        TabOrder = 8
        OnKeyUp = shortcodeKeyUp
      end
      object Button188: TButton
        Left = 8
        Top = 456
        Width = 97
        Height = 25
        Caption = 'Refresh total pop'
        TabOrder = 9
        OnClick = Button188Click
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Genres'
      ImageIndex = 1
      object Label1: TLabel
        Left = 8
        Top = 16
        Width = 72
        Height = 14
        Caption = 'Main genre list:'
      end
      object Label2: TLabel
        Left = 224
        Top = 16
        Width = 66
        Height = 14
        Caption = 'Subgenre list:'
      end
      object ListBox1: TListBox
        Left = 8
        Top = 32
        Width = 209
        Height = 417
        ItemHeight = 14
        TabOrder = 0
        OnClick = ListBox1Click
        OnMouseDown = ListBox1MouseDown
      end
      object ListBox2: TListBox
        Left = 224
        Top = 32
        Width = 233
        Height = 417
        ItemHeight = 14
        TabOrder = 1
        OnClick = ListBox2Click
        OnMouseDown = ListBox2MouseDown
      end
      object GroupBox1: TGroupBox
        Left = 464
        Top = 32
        Width = 345
        Height = 617
        Caption = 'Subgenre data:'
        TabOrder = 2
        object Label3: TLabel
          Left = 8
          Top = 72
          Width = 58
          Height = 14
          Caption = 'BPM Range:'
        end
        object Label4: TLabel
          Left = 8
          Top = 24
          Width = 30
          Height = 14
          Caption = 'Name:'
        end
        object Label5: TLabel
          Left = 8
          Top = 96
          Width = 16
          Height = 14
          Caption = 'min'
        end
        object Label6: TLabel
          Left = 104
          Top = 96
          Width = 20
          Height = 14
          Caption = 'max'
        end
        object Label7: TLabel
          Left = 8
          Top = 160
          Width = 16
          Height = 14
          Caption = 'min'
        end
        object Label8: TLabel
          Left = 104
          Top = 160
          Width = 20
          Height = 14
          Caption = 'max'
        end
        object Label9: TLabel
          Left = 8
          Top = 136
          Width = 67
          Height = 14
          Caption = 'Length range:'
        end
        object Label10: TLabel
          Left = 8
          Top = 208
          Width = 83
          Height = 14
          Caption = 'Genre popularity:'
        end
        object Label11: TLabel
          Left = 8
          Top = 240
          Width = 104
          Height = 14
          Caption = 'Pop. random modifier:'
        end
        object minlen: TLabel
          Left = 40
          Top = 176
          Width = 49
          Height = 17
          Alignment = taCenter
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object maxlen: TLabel
          Left = 136
          Top = 176
          Width = 49
          Height = 17
          Alignment = taCenter
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label273: TLabel
          Left = 8
          Top = 272
          Width = 122
          Height = 14
          Caption = 'Genre specific attributes:'
        end
        object genrename: TEdit
          Left = 8
          Top = 40
          Width = 185
          Height = 22
          TabOrder = 0
          OnKeyUp = genrenameKeyUp
        end
        object bpmmin: TEdit
          Left = 32
          Top = 88
          Width = 65
          Height = 22
          TabOrder = 1
          OnKeyUp = bpmminKeyUp
        end
        object bpmmax: TEdit
          Left = 128
          Top = 88
          Width = 65
          Height = 22
          TabOrder = 2
          OnKeyUp = bpmmaxKeyUp
        end
        object lengthmin: TEdit
          Left = 32
          Top = 152
          Width = 65
          Height = 22
          TabOrder = 3
          OnChange = lengthminChange
          OnKeyUp = lengthminKeyUp
        end
        object lengthmax: TEdit
          Left = 128
          Top = 152
          Width = 65
          Height = 22
          TabOrder = 4
          OnChange = lengthmaxChange
          OnKeyUp = lengthmaxKeyUp
        end
        object popul: TEdit
          Left = 128
          Top = 200
          Width = 65
          Height = 22
          TabOrder = 5
          OnKeyUp = populKeyUp
        end
        object popmod: TEdit
          Left = 128
          Top = 232
          Width = 65
          Height = 22
          TabOrder = 6
          OnChange = popmodChange
        end
        object genreattriblist: TListBox
          Left = 8
          Top = 288
          Width = 321
          Height = 105
          ItemHeight = 14
          TabOrder = 7
        end
        object Button189: TButton
          Left = 8
          Top = 400
          Width = 73
          Height = 25
          Caption = 'Add'
          TabOrder = 8
          OnClick = Button189Click
        end
        object Button190: TButton
          Left = 88
          Top = 400
          Width = 73
          Height = 25
          Caption = 'Delete'
          TabOrder = 9
          OnClick = Button190Click
        end
        object crossgenreremixes: TCheckBox
          Left = 8
          Top = 448
          Width = 169
          Height = 17
          Caption = 'Cross-genre remixes allowed'
          TabOrder = 10
        end
        object subgenreremixes: TCheckBox
          Left = 8
          Top = 472
          Width = 193
          Height = 17
          Caption = 'Cross-subgenre remixes allowed'
          TabOrder = 11
        end
      end
      object Button3: TButton
        Left = 104
        Top = 456
        Width = 57
        Height = 25
        Caption = 'Add'
        TabOrder = 3
        OnClick = Button3Click
      end
      object Button4: TButton
        Left = 168
        Top = 456
        Width = 49
        Height = 25
        Caption = 'Delete'
        TabOrder = 4
        OnClick = Button4Click
      end
      object Button5: TButton
        Left = 344
        Top = 456
        Width = 49
        Height = 25
        Caption = 'Add'
        TabOrder = 5
        OnClick = Button5Click
      end
      object Button6: TButton
        Left = 400
        Top = 456
        Width = 57
        Height = 25
        Caption = 'Delete'
        TabOrder = 6
        OnClick = Button6Click
      end
      object Button280: TButton
        Left = 328
        Top = 488
        Width = 121
        Height = 33
        Caption = 'Force genre list update'
        TabOrder = 7
        OnClick = Button280Click
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Pre-defined artists'
      ImageIndex = 2
      object Label12: TLabel
        Left = 8
        Top = 96
        Width = 44
        Height = 14
        Caption = 'Band list:'
      end
      object Label94: TLabel
        Left = 120
        Top = 600
        Width = 59
        Height = 14
        Caption = 'Artist count:'
      end
      object artistcnt: TLabel
        Left = 184
        Top = 600
        Width = 57
        Height = 13
        AutoSize = False
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label290: TLabel
        Left = 8
        Top = 72
        Width = 65
        Height = 14
        Caption = 'Search artist:'
      end
      object ListBox3: TListBox
        Left = 8
        Top = 112
        Width = 321
        Height = 449
        ItemHeight = 14
        PopupMenu = songgenerator
        Sorted = True
        TabOrder = 0
        OnClick = ListBox3Click
      end
      object Button7: TButton
        Left = 232
        Top = 568
        Width = 49
        Height = 25
        Caption = 'Add'
        TabOrder = 1
        OnClick = Button7Click
      end
      object Button8: TButton
        Left = 280
        Top = 568
        Width = 41
        Height = 25
        Caption = 'Delete'
        TabOrder = 2
        OnClick = Button8Click
      end
      object GroupBox2: TGroupBox
        Left = 344
        Top = 0
        Width = 465
        Height = 657
        Caption = 'Band data:'
        TabOrder = 3
        object Label13: TLabel
          Left = 8
          Top = 528
          Width = 47
          Height = 14
          Caption = 'Members:'
        end
        object Label14: TLabel
          Left = 8
          Top = 16
          Width = 30
          Height = 14
          Caption = 'Name:'
        end
        object Label15: TLabel
          Left = 8
          Top = 80
          Width = 84
          Height = 14
          Caption = 'Alternate aliases:'
        end
        object Label24: TLabel
          Left = 256
          Top = 64
          Width = 78
          Height = 14
          Caption = 'Band start year:'
        end
        object Label25: TLabel
          Left = 8
          Top = 320
          Width = 84
          Height = 14
          Caption = 'Band main genre:'
        end
        object Label26: TLabel
          Left = 8
          Top = 376
          Width = 77
          Height = 14
          Caption = 'Band subgenre:'
        end
        object Label27: TLabel
          Left = 8
          Top = 632
          Width = 88
          Height = 14
          Caption = 'Star power rating:'
        end
        object starpower: TLabel
          Left = 104
          Top = 632
          Width = 57
          Height = 13
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label103: TLabel
          Left = 264
          Top = 184
          Width = 53
          Height = 14
          Caption = 'Aliasname:'
        end
        object Label226: TLabel
          Left = 8
          Top = 408
          Width = 28
          Height = 14
          Caption = 'Cash:'
        end
        object Label111: TLabel
          Left = 216
          Top = 288
          Width = 71
          Height = 14
          Caption = 'GRP members:'
        end
        object Label292: TLabel
          Left = 8
          Top = 248
          Width = 81
          Height = 14
          AutoSize = False
          Caption = 'Record Label:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object reclabelstatus: TLabel
          Left = 88
          Top = 248
          Width = 281
          Height = 17
          AutoSize = False
        end
        object Label302: TLabel
          Left = 8
          Top = 264
          Width = 118
          Height = 14
          Caption = 'Artist uses this AI script:'
        end
        object Label355: TLabel
          Left = 136
          Top = 408
          Width = 42
          Height = 14
          Caption = 'Website:'
        end
        object Button10: TButton
          Left = 384
          Top = 632
          Width = 65
          Height = 17
          Caption = 'Delete'
          TabOrder = 2
          OnClick = Button10Click
        end
        object memberlist: TListBox
          Left = 8
          Top = 552
          Width = 441
          Height = 73
          ItemHeight = 14
          PopupMenu = PopupMenu1
          TabOrder = 0
        end
        object Button9: TButton
          Left = 320
          Top = 632
          Width = 57
          Height = 17
          Caption = 'Add'
          TabOrder = 1
          OnClick = Button9Click
        end
        object bandname: TEdit
          Left = 8
          Top = 32
          Width = 385
          Height = 22
          TabOrder = 3
        end
        object altaliases: TListBox
          Left = 8
          Top = 96
          Width = 249
          Height = 145
          ItemHeight = 14
          TabOrder = 4
          OnClick = altaliasesClick
        end
        object Button11: TButton
          Left = 264
          Top = 88
          Width = 81
          Height = 17
          Caption = 'Add'
          TabOrder = 5
          OnClick = Button11Click
        end
        object Button12: TButton
          Left = 264
          Top = 104
          Width = 81
          Height = 17
          Caption = 'Delete'
          TabOrder = 6
          OnClick = Button12Click
        end
        object soloproject: TCheckBox
          Left = 8
          Top = 56
          Width = 89
          Height = 17
          Caption = 'Solo project'
          TabOrder = 7
          OnClick = soloprojectClick
          OnMouseDown = soloprojectMouseDown
        end
        object bandstartyear: TEdit
          Left = 344
          Top = 56
          Width = 81
          Height = 22
          TabOrder = 8
          OnKeyUp = bandstartyearKeyUp
        end
        object bandmaingenre: TComboBox
          Left = 104
          Top = 312
          Width = 241
          Height = 22
          TabOrder = 9
          OnClick = bandmaingenreClick
        end
        object bandsubgenre: TComboBox
          Left = 104
          Top = 368
          Width = 241
          Height = 22
          TabOrder = 10
          OnClick = bandsubgenreClick
        end
        object CheckBox1: TCheckBox
          Left = 8
          Top = 344
          Width = 321
          Height = 17
          Caption = 'Band only makes specific subgenre tunes'
          TabOrder = 11
          OnClick = CheckBox1Click
        end
        object aliasdifgenre: TCheckBox
          Left = 264
          Top = 144
          Width = 161
          Height = 17
          Caption = 'Alias creates different genre:'
          TabOrder = 12
          OnClick = aliasdifgenreClick
        end
        object ovrgenre: TComboBox
          Left = 264
          Top = 160
          Width = 185
          Height = 22
          TabOrder = 13
          OnClick = ovrgenreClick
        end
        object TheAliasname: TEdit
          Left = 264
          Top = 200
          Width = 185
          Height = 22
          TabOrder = 14
          OnKeyUp = TheAliasnameKeyUp
        end
        object Button77: TButton
          Left = 360
          Top = 373
          Width = 89
          Height = 25
          Hint = 'This button shows a list of songs the band has made'
          Caption = '[ Biography ]'
          TabOrder = 15
          OnClick = Button77Click
        end
        object Button79: TButton
          Left = 360
          Top = 342
          Width = 89
          Height = 25
          Caption = '[ Edit Bio ]'
          TabOrder = 16
          OnClick = Button79Click
        end
        object Button104: TButton
          Left = 360
          Top = 311
          Width = 89
          Height = 25
          Caption = '[ Equipment ]'
          TabOrder = 17
          OnClick = Button104Click
        end
        object usesongnamegen: TCheckBox
          Left = 8
          Top = 432
          Width = 337
          Height = 17
          Caption = 'Use custom song name generator'
          TabOrder = 18
          OnClick = usesongnamegenClick
        end
        object sgenlist: TComboBox
          Left = 8
          Top = 448
          Width = 441
          Height = 22
          TabOrder = 19
          OnClick = sgenlistClick
        end
        object bandcash: TEdit
          Left = 48
          Top = 400
          Width = 81
          Height = 22
          TabOrder = 20
          OnKeyUp = bandcashKeyUp
        end
        object Button212: TButton
          Left = 360
          Top = 397
          Width = 89
          Height = 25
          Caption = 'Create Singles'
          TabOrder = 21
          OnClick = Button212Click
        end
        object AliasIsGroup: TCheckBox
          Left = 264
          Top = 232
          Width = 97
          Height = 17
          Caption = 'Alias is a group'
          TabOrder = 22
          OnClick = AliasIsGroupClick
        end
        object editgrpbutton: TButton
          Left = 368
          Top = 232
          Width = 81
          Height = 17
          Caption = 'Edit'
          Enabled = False
          TabOrder = 23
          OnClick = editgrpbuttonClick
        end
        object grpmembersdisplay: TEdit
          Left = 288
          Top = 280
          Width = 161
          Height = 22
          Enabled = False
          TabOrder = 24
        end
        object hidegrpmembers: TCheckBox
          Left = 288
          Top = 264
          Width = 161
          Height = 17
          Caption = 'Hide group members in title'
          TabOrder = 25
          OnClick = hidegrpmembersClick
        end
        object vocalistonly: TCheckBox
          Left = 88
          Top = 56
          Width = 161
          Height = 17
          Caption = 'Vocalist only (not producing)'
          TabOrder = 26
          OnClick = vocalistonlyClick
        end
        object aliaspref: TCheckBox
          Left = 135
          Top = 11
          Width = 289
          Height = 17
          Caption = 'Use aliases more frequently than original name'
          TabOrder = 27
          OnClick = aliasprefClick
        end
        object Button95: TButton
          Left = 352
          Top = 88
          Width = 89
          Height = 17
          Caption = 'Sign artist'
          TabOrder = 28
          OnClick = Button95Click
        end
        object removecontract: TButton
          Left = 352
          Top = 104
          Width = 89
          Height = 17
          Caption = 'Remove contract'
          Enabled = False
          TabOrder = 29
          OnClick = removecontractClick
        end
        object BandScript: TComboBox
          Left = 8
          Top = 280
          Width = 201
          Height = 22
          TabOrder = 30
          OnClick = BandScriptClick
        end
        object Button216: TButton
          Left = 128
          Top = 264
          Width = 57
          Height = 17
          Caption = 'refresh'
          TabOrder = 31
          OnClick = Button216Click
        end
        object Button217: TButton
          Left = 192
          Top = 632
          Width = 113
          Height = 17
          Caption = 'Create new  AI Script'
          TabOrder = 32
          OnClick = Button217Click
        end
        object Button226: TButton
          Left = 360
          Top = 528
          Width = 89
          Height = 17
          Caption = 'Set band country'
          TabOrder = 33
          OnClick = Button226Click
        end
        object useremixtitlegen: TCheckBox
          Left = 8
          Top = 480
          Width = 209
          Height = 17
          Caption = 'Use custom remix titles'
          TabOrder = 34
          OnClick = useremixtitlegenClick
        end
        object remixtitlesrcid: TComboBox
          Left = 8
          Top = 496
          Width = 361
          Height = 22
          TabOrder = 35
          OnClick = remixtitlesrcidClick
        end
        object Button234: TButton
          Left = 376
          Top = 496
          Width = 81
          Height = 25
          Caption = 'apply-to-genre'
          TabOrder = 36
          OnClick = Button234Click
        end
        object Button237: TButton
          Left = 360
          Top = 417
          Width = 89
          Height = 25
          Caption = 'Create Albums'
          TabOrder = 37
          OnClick = Button237Click
        end
        object Button247: TButton
          Left = 264
          Top = 120
          Width = 177
          Height = 17
          Caption = 'Pre-defined Discography'
          TabOrder = 38
          OnClick = Button247Click
        end
        object bandwebsiteurl: TEdit
          Left = 184
          Top = 400
          Width = 161
          Height = 22
          TabOrder = 39
          OnKeyUp = bandwebsiteurlKeyUp
        end
        object Button263: TButton
          Left = 400
          Top = 24
          Width = 57
          Height = 25
          Caption = 'Update'
          TabOrder = 40
          OnClick = Button263Click
        end
        object Button272: TButton
          Left = 192
          Top = 264
          Width = 81
          Height = 17
          Caption = 'apply-to-genre'
          TabOrder = 41
          OnClick = Button272Click
        end
        object btn1: TButton
          Left = 232
          Top = 528
          Width = 121
          Height = 17
          Caption = 'radio show settings'
          TabOrder = 42
          OnClick = btn1Click
        end
      end
      object Button33: TButton
        Left = 8
        Top = 568
        Width = 89
        Height = 25
        Caption = 'Generate Artists'
        TabOrder = 4
        OnClick = Button33Click
      end
      object Button56: TButton
        Left = 8
        Top = 600
        Width = 89
        Height = 17
        Caption = 'Delete All'
        TabOrder = 5
        OnClick = Button56Click
      end
      object Button136: TButton
        Left = 232
        Top = 592
        Width = 89
        Height = 17
        Caption = 'Init new fields'
        TabOrder = 6
        OnClick = Button136Click
      end
      object artistfilterflag: TCheckBox
        Left = 8
        Top = 16
        Width = 113
        Height = 17
        Caption = 'Filter artist genre:'
        TabOrder = 7
        OnClick = artistfilterflagClick
      end
      object artistfilter: TComboBox
        Left = 128
        Top = 8
        Width = 201
        Height = 22
        Enabled = False
        TabOrder = 8
        OnClick = artistfilterClick
      end
      object Button172: TButton
        Left = 112
        Top = 568
        Width = 105
        Height = 25
        Caption = 'Generate from list'
        TabOrder = 9
        OnClick = Button172Click
      end
      object Button195: TButton
        Left = 8
        Top = 632
        Width = 89
        Height = 25
        Caption = 'Mass Import'
        TabOrder = 10
        OnClick = Button195Click
      end
      object filternosubgenre: TCheckBox
        Left = 8
        Top = 40
        Width = 225
        Height = 17
        Caption = 'Show artists with no assigned subgenre'
        TabOrder = 11
        OnClick = filternosubgenreClick
      end
      object searchtext: TEdit
        Left = 80
        Top = 64
        Width = 249
        Height = 22
        TabOrder = 12
        OnKeyUp = searchtextKeyUp
      end
      object Button225: TButton
        Left = 216
        Top = 632
        Width = 121
        Height = 25
        Caption = 'Correct errors'
        TabOrder = 13
        OnClick = Button225Click
      end
      object Button235: TButton
        Left = 232
        Top = 608
        Width = 89
        Height = 17
        Caption = 'Blank e-mail fields'
        TabOrder = 14
        OnClick = Button235Click
      end
      object Button250: TButton
        Left = 112
        Top = 632
        Width = 97
        Height = 25
        Caption = 'Assign birth dates'
        TabOrder = 15
        OnClick = Button250Click
      end
      object autogenfilter: TCheckBox
        Left = 232
        Top = 40
        Width = 97
        Height = 17
        Caption = 'Auto-generated'
        TabOrder = 16
        OnClick = autogenfilterClick
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'Random artist names'
      ImageIndex = 3
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label28: TLabel
        Left = 8
        Top = 8
        Width = 104
        Height = 14
        Caption = 'Artist name by genre:'
      end
      object Label29: TLabel
        Left = 8
        Top = 56
        Width = 74
        Height = 14
        Caption = 'Artist name list:'
      end
      object artistnamecount: TLabel
        Left = 104
        Top = 440
        Width = 81
        Height = 17
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label90: TLabel
        Left = 8
        Top = 440
        Width = 88
        Height = 14
        Caption = 'Artist name count:'
      end
      object maingenrelist2: TComboBox
        Left = 8
        Top = 24
        Width = 305
        Height = 22
        TabOrder = 0
        OnClick = maingenrelist2Click
      end
      object artistnamelist: TListBox
        Left = 8
        Top = 72
        Width = 425
        Height = 361
        ItemHeight = 14
        TabOrder = 1
        OnClick = artistnamelistClick
        OnMouseDown = artistnamelistMouseDown
      end
      object GroupBox4: TGroupBox
        Left = 448
        Top = 72
        Width = 337
        Height = 297
        Caption = 'Artist name data:'
        TabOrder = 2
        object Label30: TLabel
          Left = 16
          Top = 24
          Width = 30
          Height = 14
          Caption = 'Name:'
        end
        object Label31: TLabel
          Left = 16
          Top = 72
          Width = 90
          Height = 14
          Caption = 'Gender restriction:'
        end
        object Edit1: TEdit
          Left = 16
          Top = 40
          Width = 313
          Height = 22
          TabOrder = 0
          OnKeyUp = Edit1KeyUp
        end
        object ComboBox2: TComboBox
          Left = 16
          Top = 88
          Width = 169
          Height = 22
          ItemIndex = 0
          TabOrder = 1
          Text = 'none'
          OnClick = ComboBox2Click
          Items.Strings = (
            'none'
            'female_only'
            'male_only')
        end
        object CheckBox2: TCheckBox
          Left = 16
          Top = 128
          Width = 113
          Height = 17
          Caption = 'Subgenre specific:'
          TabOrder = 2
          OnClick = CheckBox2Click
          OnMouseUp = CheckBox2MouseUp
        end
        object subgenre: TComboBox
          Left = 136
          Top = 120
          Width = 193
          Height = 22
          Enabled = False
          TabOrder = 3
          OnClick = subgenreClick
        end
        object countrylist2: TComboBox
          Left = 136
          Top = 152
          Width = 193
          Height = 22
          Enabled = False
          TabOrder = 4
          OnClick = countrylist2Click
        end
        object CheckBox3: TCheckBox
          Left = 16
          Top = 160
          Width = 113
          Height = 17
          Caption = 'Country specific:'
          TabOrder = 5
          OnClick = CheckBox3Click
          OnMouseUp = CheckBox3MouseUp
        end
      end
      object Button17: TButton
        Left = 328
        Top = 24
        Width = 105
        Height = 25
        Caption = 'Mass import from list'
        Enabled = False
        TabOrder = 3
        OnClick = Button17Click
      end
      object Button18: TButton
        Left = 440
        Top = 24
        Width = 193
        Height = 25
        Caption = 'Import from SongGeneratorDatabase'
        Enabled = False
        TabOrder = 4
        OnClick = Button18Click
      end
      object Button19: TButton
        Left = 192
        Top = 464
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 5
        OnClick = Button19Click
      end
      object Button20: TButton
        Left = 256
        Top = 464
        Width = 57
        Height = 17
        Caption = 'Delete'
        TabOrder = 6
        OnClick = Button20Click
      end
      object Button45: TButton
        Left = 8
        Top = 464
        Width = 105
        Height = 17
        Caption = 'Delete All'
        TabOrder = 7
        OnClick = Button45Click
      end
    end
    object TabSheet12: TTabSheet
      Caption = 'Release Types'
      ImageIndex = 11
      object Label37: TLabel
        Left = 8
        Top = 8
        Width = 118
        Height = 14
        Caption = 'Release type master list:'
      end
      object Label38: TLabel
        Left = 336
        Top = 24
        Width = 67
        Height = 14
        Caption = 'Internal name:'
      end
      object Label39: TLabel
        Left = 336
        Top = 56
        Width = 67
        Height = 14
        Caption = 'Display name:'
      end
      object Label40: TLabel
        Left = 336
        Top = 88
        Width = 49
        Height = 14
        Caption = 'Subtypes:'
      end
      object digitalformatslabel: TLabel
        Left = 336
        Top = 360
        Width = 71
        Height = 14
        Caption = 'Digital formats:'
      end
      object Label114: TLabel
        Left = 592
        Top = 360
        Width = 47
        Height = 14
        Caption = 'Extension'
      end
      object Label115: TLabel
        Left = 592
        Top = 400
        Width = 30
        Height = 14
        Caption = 'Name:'
      end
      object Label270: TLabel
        Left = 656
        Top = 32
        Width = 104
        Height = 14
        Caption = 'Becomes available in:'
      end
      object ListBox4: TListBox
        Left = 8
        Top = 24
        Width = 313
        Height = 425
        ItemHeight = 14
        TabOrder = 0
        OnClick = ListBox4Click
      end
      object Button26: TButton
        Left = 184
        Top = 456
        Width = 65
        Height = 25
        Caption = 'Add'
        TabOrder = 1
        OnClick = Button26Click
      end
      object Button27: TButton
        Left = 256
        Top = 456
        Width = 65
        Height = 25
        Caption = 'Delete'
        TabOrder = 2
        OnClick = Button27Click
      end
      object Edit3: TEdit
        Left = 416
        Top = 16
        Width = 233
        Height = 22
        TabOrder = 3
        OnKeyUp = Edit3KeyUp
      end
      object Edit4: TEdit
        Left = 416
        Top = 48
        Width = 233
        Height = 22
        TabOrder = 4
        OnKeyUp = Edit4KeyUp
      end
      object ListBox5: TListBox
        Left = 336
        Top = 104
        Width = 193
        Height = 201
        ItemHeight = 14
        TabOrder = 5
        OnClick = ListBox5Click
      end
      object Button28: TButton
        Left = 440
        Top = 312
        Width = 41
        Height = 25
        Caption = 'Add'
        TabOrder = 6
        OnClick = Button28Click
      end
      object Button29: TButton
        Left = 488
        Top = 312
        Width = 41
        Height = 25
        Caption = 'Del'
        TabOrder = 7
      end
      object GroupBox6: TGroupBox
        Left = 536
        Top = 80
        Width = 257
        Height = 273
        Caption = 'Subtype data'
        TabOrder = 8
        object Label41: TLabel
          Left = 8
          Top = 24
          Width = 30
          Height = 14
          Caption = 'Name:'
        end
        object Label42: TLabel
          Left = 8
          Top = 152
          Width = 98
          Height = 14
          Caption = 'Max tracks per disc:'
        end
        object Label43: TLabel
          Left = 8
          Top = 176
          Width = 120
          Height = 14
          Caption = 'Max total length per disc:'
        end
        object Label45: TLabel
          Left = 8
          Top = 200
          Width = 104
          Height = 14
          Caption = 'Max number of discs:'
        end
        object Label89: TLabel
          Left = 8
          Top = 224
          Width = 73
          Height = 14
          Caption = 'Sides Per Disc:'
        end
        object Label91: TLabel
          Left = 8
          Top = 248
          Width = 98
          Height = 14
          Caption = 'Max tracks per side:'
        end
        object maxtracksperside: TLabel
          Left = 144
          Top = 248
          Width = 81
          Height = 17
          AutoSize = False
          Caption = '0'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object CheckBox4: TCheckBox
          Left = 8
          Top = 64
          Width = 209
          Height = 17
          Caption = 'Compilation'
          TabOrder = 0
          OnClick = CheckBox4Click
        end
        object Edit5: TEdit
          Left = 8
          Top = 40
          Width = 217
          Height = 22
          TabOrder = 1
          OnKeyUp = Edit5KeyUp
        end
        object Edit6: TEdit
          Left = 144
          Top = 144
          Width = 81
          Height = 22
          TabOrder = 2
          OnKeyUp = Edit6KeyUp
        end
        object Edit7: TEdit
          Left = 144
          Top = 168
          Width = 81
          Height = 22
          TabOrder = 3
          OnKeyUp = Edit7KeyUp
        end
        object Edit9: TEdit
          Left = 144
          Top = 192
          Width = 81
          Height = 22
          TabOrder = 4
          OnKeyUp = Edit9KeyUp
        end
        object Edit8: TEdit
          Left = 144
          Top = 216
          Width = 81
          Height = 22
          TabOrder = 5
          OnKeyUp = Edit8KeyUp
        end
        object CheckBox5: TCheckBox
          Left = 8
          Top = 88
          Width = 113
          Height = 17
          Caption = 'Multi-sided (Vinyl)'
          TabOrder = 6
          OnClick = CheckBox5Click
        end
        object CheckBox6: TCheckBox
          Left = 8
          Top = 112
          Width = 145
          Height = 17
          Caption = 'Digital File Format'
          TabOrder = 7
          OnClick = CheckBox6Click
        end
      end
      object digitalformatlist: TListBox
        Left = 336
        Top = 376
        Width = 241
        Height = 81
        ItemHeight = 14
        PopupMenu = digitalformatmenu
        TabOrder = 9
        OnClick = digitalformatlistClick
      end
      object adddigiform: TButton
        Left = 336
        Top = 464
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 10
        OnClick = adddigiformClick
      end
      object deletedigiform: TButton
        Left = 392
        Top = 464
        Width = 65
        Height = 17
        Caption = 'Delete'
        TabOrder = 11
        OnClick = deletedigiformClick
      end
      object ext: TEdit
        Left = 592
        Top = 376
        Width = 73
        Height = 22
        TabOrder = 12
        OnKeyUp = extKeyUp
      end
      object thename: TEdit
        Left = 592
        Top = 416
        Width = 209
        Height = 22
        TabOrder = 13
        OnKeyUp = thenameKeyUp
      end
      object reltypeavail: TEdit
        Left = 656
        Top = 48
        Width = 81
        Height = 22
        TabOrder = 14
      end
      object Button259: TButton
        Left = 464
        Top = 464
        Width = 89
        Height = 17
        Caption = 'VBR Test'
        TabOrder = 15
        OnClick = Button259Click
      end
    end
    object TabSheet5: TTabSheet
      Caption = 'Pre-defined songs'
      ImageIndex = 4
      object selectedtrack: TLabel
        Left = 8
        Top = 8
        Width = 785
        Height = 17
        Alignment = taCenter
        AutoSize = False
        Caption = '[ no track selected]'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object songslist: TListBox
        Left = 8
        Top = 24
        Width = 401
        Height = 433
        ItemHeight = 14
        PopupMenu = PopupMenu2
        TabOrder = 0
        OnClick = songslistClick
      end
      object Button30: TButton
        Left = 8
        Top = 464
        Width = 57
        Height = 25
        Caption = 'Add'
        TabOrder = 1
        OnClick = Button30Click
      end
      object Button31: TButton
        Left = 64
        Top = 464
        Width = 57
        Height = 25
        Caption = 'Delete'
        TabOrder = 2
        OnClick = Button31Click
        OnKeyDown = Button31KeyDown
      end
      object GroupBox7: TGroupBox
        Left = 416
        Top = 24
        Width = 377
        Height = 569
        Caption = 'Song Data:'
        TabOrder = 3
        object Label46: TLabel
          Left = 16
          Top = 24
          Width = 29
          Height = 14
          Caption = 'Artist:'
        end
        object Label47: TLabel
          Left = 16
          Top = 128
          Width = 19
          Height = 14
          Caption = 'Title'
        end
        object Label48: TLabel
          Left = 16
          Top = 192
          Width = 70
          Height = 14
          Caption = 'Version Name:'
        end
        object Label49: TLabel
          Left = 16
          Top = 232
          Width = 33
          Height = 14
          Caption = 'Genre:'
        end
        object Label50: TLabel
          Left = 16
          Top = 280
          Width = 24
          Height = 14
          Caption = 'BPM:'
        end
        object Label51: TLabel
          Left = 176
          Top = 280
          Width = 36
          Height = 14
          Caption = 'Length:'
        end
        object durationprev: TLabel
          Left = 304
          Top = 280
          Width = 65
          Height = 17
          Alignment = taCenter
          AutoSize = False
          Caption = '[ 00:00 ]'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label53: TLabel
          Left = 16
          Top = 304
          Width = 36
          Height = 14
          Caption = 'Quality:'
        end
        object Label52: TLabel
          Left = 136
          Top = 304
          Width = 88
          Height = 14
          Caption = 'Recording Quality:'
        end
        object Label54: TLabel
          Left = 16
          Top = 328
          Width = 38
          Height = 14
          Caption = 'Vocalist'
        end
        object Label55: TLabel
          Left = 120
          Top = 184
          Width = 42
          Height = 14
          Caption = 'Remixer:'
        end
        object Label56: TLabel
          Left = 152
          Top = 328
          Width = 74
          Height = 14
          Caption = 'Compose Year:'
        end
        object Label361: TLabel
          Left = 16
          Top = 536
          Width = 50
          Height = 14
          AutoSize = False
          Caption = 'Song UID: '
        end
        object songuid: TLabel
          Left = 64
          Top = 536
          Width = 305
          Height = 14
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl1: TLabel
          Left = 16
          Top = 432
          Width = 73
          Height = 14
          AutoSize = False
          Caption = 'Songwriters:'
        end
        object songartist: TComboBox
          Left = 16
          Top = 40
          Width = 337
          Height = 22
          TabOrder = 0
          OnClick = songartistClick
        end
        object songtitle: TEdit
          Left = 16
          Top = 144
          Width = 337
          Height = 22
          TabOrder = 1
          OnKeyUp = songtitleKeyUp
        end
        object isremix: TCheckBox
          Left = 16
          Top = 168
          Width = 89
          Height = 17
          Caption = 'Is remix'
          TabOrder = 2
          OnClick = isremixClick
        end
        object versionname: TEdit
          Left = 16
          Top = 208
          Width = 337
          Height = 22
          TabOrder = 3
          OnKeyUp = versionnameKeyUp
        end
        object genre: TComboBox
          Left = 16
          Top = 248
          Width = 337
          Height = 22
          TabOrder = 4
          OnClick = genreClick
        end
        object songbpm: TEdit
          Left = 72
          Top = 272
          Width = 57
          Height = 22
          TabOrder = 5
          OnKeyUp = songbpmKeyUp
        end
        object songlength: TEdit
          Left = 232
          Top = 272
          Width = 65
          Height = 22
          TabOrder = 6
          OnKeyUp = songlengthKeyUp
        end
        object songqual: TEdit
          Left = 72
          Top = 296
          Width = 57
          Height = 22
          TabOrder = 7
          OnKeyUp = songqualKeyUp
        end
        object songrecordqual: TEdit
          Left = 232
          Top = 296
          Width = 65
          Height = 22
          TabOrder = 8
          OnKeyUp = songrecordqualKeyUp
        end
        object vocalist: TComboBox
          Left = 16
          Top = 352
          Width = 281
          Height = 22
          TabOrder = 9
          OnClick = vocalistClick
        end
        object hasvocals: TCheckBox
          Left = 64
          Top = 328
          Width = 81
          Height = 17
          Caption = 'Has vocals'
          TabOrder = 10
          OnClick = hasvocalsClick
        end
        object remixer: TComboBox
          Left = 168
          Top = 176
          Width = 185
          Height = 22
          TabOrder = 11
          OnClick = remixerClick
        end
        object composeyear: TEdit
          Left = 232
          Top = 320
          Width = 65
          Height = 22
          TabOrder = 12
          OnKeyUp = composeyearKeyUp
        end
        object alt_aliases: TComboBox
          Left = 16
          Top = 88
          Width = 337
          Height = 22
          TabOrder = 13
          OnClick = alt_aliasesClick
        end
        object songusesalias: TCheckBox
          Left = 16
          Top = 64
          Width = 137
          Height = 17
          Caption = 'Use the following alias:'
          TabOrder = 14
          OnClick = songusesaliasClick
        end
        object Button32: TButton
          Left = 312
          Top = 352
          Width = 57
          Height = 25
          Caption = 'Info'
          TabOrder = 15
          OnClick = Button32Click
        end
        object Button43: TButton
          Left = 288
          Top = 112
          Width = 65
          Height = 17
          Caption = 'Generate'
          Enabled = False
          TabOrder = 16
          OnClick = Button43Click
        end
        object Button55: TButton
          Left = 272
          Top = 16
          Width = 81
          Height = 17
          Caption = 'Collaborators'
          TabOrder = 17
          OnClick = Button55Click
        end
        object hascoproducers: TCheckBox
          Left = 136
          Top = 16
          Width = 129
          Height = 17
          Caption = 'Song has co-producers'
          TabOrder = 18
          OnClick = hascoproducersClick
        end
        object Button85: TButton
          Left = 16
          Top = 408
          Width = 97
          Height = 17
          Caption = 'Author comments'
          TabOrder = 19
          OnClick = Button85Click
        end
        object Button220: TButton
          Left = 136
          Top = 400
          Width = 137
          Height = 25
          Caption = 'Test VBR compression'
          TabOrder = 20
          OnClick = Button220Click
        end
        object songwriters: TMemo
          Left = 16
          Top = 448
          Width = 345
          Height = 73
          TabOrder = 21
        end
      end
      object Button42: TButton
        Left = 224
        Top = 464
        Width = 57
        Height = 25
        Caption = 'Delete all'
        TabOrder = 4
        OnClick = Button42Click
      end
      object Button52: TButton
        Left = 128
        Top = 464
        Width = 89
        Height = 25
        Caption = 'Extractor Test'
        TabOrder = 5
        OnClick = Button52Click
      end
    end
    object TabSheet6: TTabSheet
      Caption = 'Random song names'
      ImageIndex = 5
      object Label32: TLabel
        Left = 8
        Top = 8
        Width = 106
        Height = 14
        Caption = 'Songnames by genre:'
      end
      object Label33: TLabel
        Left = 8
        Top = 56
        Width = 73
        Height = 14
        Caption = 'Song name list:'
      end
      object Label35: TLabel
        Left = 8
        Top = 464
        Width = 87
        Height = 14
        Caption = 'Song name count:'
      end
      object Label36: TLabel
        Left = 96
        Top = 464
        Width = 81
        Height = 17
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object songnameslist: TListBox
        Left = 8
        Top = 52
        Width = 401
        Height = 385
        ItemHeight = 14
        TabOrder = 0
        OnClick = songnameslistClick
      end
      object songnamegenrelist: TComboBox
        Left = 8
        Top = 24
        Width = 305
        Height = 22
        TabOrder = 1
        OnClick = songnamegenrelistClick
      end
      object GroupBox5: TGroupBox
        Left = 432
        Top = 72
        Width = 337
        Height = 377
        Caption = 'Name properties'
        TabOrder = 2
        object Label34: TLabel
          Left = 8
          Top = 32
          Width = 30
          Height = 14
          Caption = 'Name:'
        end
        object Edit2: TEdit
          Left = 8
          Top = 48
          Width = 321
          Height = 22
          TabOrder = 0
        end
        object Button66: TButton
          Left = 272
          Top = 80
          Width = 57
          Height = 17
          Caption = 'Update'
          TabOrder = 1
          OnClick = Button66Click
        end
      end
      object Button21: TButton
        Left = 288
        Top = 464
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 3
        OnClick = Button21Click
      end
      object Button22: TButton
        Left = 352
        Top = 464
        Width = 57
        Height = 17
        Caption = 'Delete'
        TabOrder = 4
        OnClick = Button22Click
      end
      object Button23: TButton
        Left = 328
        Top = 24
        Width = 105
        Height = 25
        Caption = 'Mass import from list'
        TabOrder = 5
        OnClick = Button23Click
      end
      object Button24: TButton
        Left = 440
        Top = 24
        Width = 193
        Height = 25
        Caption = 'Import from SongGeneratorDatabase'
        TabOrder = 6
        OnClick = Button24Click
      end
      object Button60: TButton
        Left = 184
        Top = 464
        Width = 97
        Height = 17
        Caption = 'Delete ALL'
        TabOrder = 7
        OnClick = Button60Click
      end
      object Button103: TButton
        Left = 184
        Top = 496
        Width = 129
        Height = 25
        Caption = 'Check && remove duplicates'
        TabOrder = 8
        OnClick = Button103Click
      end
      object Button184: TButton
        Left = 8
        Top = 484
        Width = 89
        Height = 17
        Caption = 'fix lowercase'
        TabOrder = 9
        OnClick = Button184Click
      end
      object Button185: TButton
        Left = 8
        Top = 504
        Width = 89
        Height = 17
        Caption = 'check null'
        TabOrder = 10
      end
      object Button194: TButton
        Left = 184
        Top = 528
        Width = 129
        Height = 25
        Caption = 'Sort Alphabetically'
        TabOrder = 11
        OnClick = Button194Click
      end
      object Button201: TButton
        Left = 320
        Top = 528
        Width = 89
        Height = 25
        Caption = 'Create BIN'
        TabOrder = 12
        OnClick = Button201Click
      end
      object Button203: TButton
        Left = 320
        Top = 496
        Width = 89
        Height = 25
        Caption = 'Trim Items'
        TabOrder = 13
        OnClick = Button203Click
      end
      object Button238: TButton
        Left = 8
        Top = 528
        Width = 89
        Height = 17
        Caption = 'Check for junk'
        TabOrder = 14
        OnClick = Button238Click
      end
      object Button246: TButton
        Left = 320
        Top = 560
        Width = 89
        Height = 25
        Caption = 'Load from BIN'
        TabOrder = 15
        OnClick = Button246Click
      end
      object Button248: TButton
        Left = 184
        Top = 560
        Width = 129
        Height = 25
        Caption = 'Copy list to clipboard'
        TabOrder = 16
        OnClick = Button248Click
      end
      object Button264: TButton
        Left = 8
        Top = 624
        Width = 185
        Height = 25
        Caption = 'Delete names copied from psytrance'
        TabOrder = 17
        OnClick = Button264Click
      end
    end
    object TabSheet10: TTabSheet
      Caption = 'Record Labels'
      ImageIndex = 9
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label57: TLabel
        Left = 8
        Top = 8
        Width = 79
        Height = 14
        Caption = 'Record label list:'
      end
      object Button34: TButton
        Left = 176
        Top = 456
        Width = 57
        Height = 25
        Caption = 'Add'
        TabOrder = 0
        OnClick = Button34Click
      end
      object Button35: TButton
        Left = 232
        Top = 456
        Width = 57
        Height = 25
        Caption = 'Delete'
        TabOrder = 1
        OnClick = Button35Click
      end
      object GroupBox8: TGroupBox
        Left = 312
        Top = 0
        Width = 489
        Height = 281
        Caption = 'Record label data:'
        TabOrder = 2
        object Label58: TLabel
          Left = 8
          Top = 32
          Width = 30
          Height = 14
          Caption = 'Name:'
        end
        object Label59: TLabel
          Left = 8
          Top = 56
          Width = 78
          Height = 14
          Caption = 'Founded (year):'
        end
        object Label60: TLabel
          Left = 8
          Top = 72
          Width = 80
          Height = 14
          Caption = 'Label Managers:'
        end
        object Label281: TLabel
          Left = 184
          Top = 56
          Width = 77
          Height = 14
          Caption = 'Founded (date):'
        end
        object labelname: TEdit
          Left = 96
          Top = 24
          Width = 305
          Height = 22
          TabOrder = 0
          OnKeyPress = labelnameKeyPress
          OnKeyUp = labelnameKeyUp
        end
        object founded: TEdit
          Left = 96
          Top = 48
          Width = 81
          Height = 22
          TabOrder = 1
          OnKeyUp = foundedKeyUp
        end
        object managerslist: TListBox
          Left = 96
          Top = 72
          Width = 313
          Height = 57
          ItemHeight = 14
          TabOrder = 2
        end
        object Button36: TButton
          Left = 48
          Top = 88
          Width = 41
          Height = 17
          Caption = 'add'
          TabOrder = 3
          OnClick = Button36Click
        end
        object Button37: TButton
          Left = 48
          Top = 104
          Width = 41
          Height = 17
          Caption = 'del'
          TabOrder = 4
          OnClick = Button37Click
        end
        object GroupBox9: TGroupBox
          Left = 8
          Top = 136
          Width = 473
          Height = 137
          Caption = 'Release codes:'
          TabOrder = 5
          object Label61: TLabel
            Left = 8
            Top = 24
            Width = 17
            Height = 14
            Caption = 'CD:'
          end
          object Label62: TLabel
            Left = 8
            Top = 48
            Width = 27
            Height = 14
            Caption = 'Vinyl:'
          end
          object Label63: TLabel
            Left = 8
            Top = 72
            Width = 31
            Height = 14
            Caption = 'Digital:'
          end
          object cdrelcodeprev: TLabel
            Left = 184
            Top = 24
            Width = 105
            Height = 17
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object vinylrelcodeprev: TLabel
            Left = 184
            Top = 48
            Width = 105
            Height = 17
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object digitalrelcodeprev: TLabel
            Left = 184
            Top = 72
            Width = 105
            Height = 17
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label346: TLabel
            Left = 304
            Top = 88
            Width = 151
            Height = 14
            Caption = 'Release numbering starts from:'
          end
          object cdrelcode: TEdit
            Left = 48
            Top = 16
            Width = 121
            Height = 22
            TabOrder = 0
            OnKeyUp = cdrelcodeKeyUp
          end
          object digitalrelcode: TEdit
            Left = 48
            Top = 64
            Width = 121
            Height = 22
            TabOrder = 1
            OnKeyUp = digitalrelcodeKeyUp
          end
          object vinylrelcode: TEdit
            Left = 48
            Top = 40
            Width = 121
            Height = 22
            TabOrder = 2
            OnKeyUp = vinylrelcodeKeyUp
          end
          object cdenabled: TCheckBox
            Left = 304
            Top = 16
            Width = 97
            Height = 17
            Caption = 'CD releases'
            TabOrder = 3
            OnClick = cdenabledClick
          end
          object vinylenabled: TCheckBox
            Left = 304
            Top = 40
            Width = 97
            Height = 17
            Caption = 'Vinyl releases'
            TabOrder = 4
            OnClick = vinylenabledClick
          end
          object digitalenabled: TCheckBox
            Left = 304
            Top = 64
            Width = 97
            Height = 17
            Caption = 'Digital releases'
            TabOrder = 5
            OnClick = digitalenabledClick
          end
          object usesinglerelcode: TCheckBox
            Left = 8
            Top = 104
            Width = 257
            Height = 17
            Caption = 'Use same release code format for all media types'
            TabOrder = 6
            OnClick = usesinglerelcodeClick
          end
          object relnumstartsfrom: TEdit
            Left = 304
            Top = 104
            Width = 89
            Height = 22
            TabOrder = 7
            OnKeyUp = relnumstartsfromKeyUp
          end
        end
        object Button63: TButton
          Left = 416
          Top = 24
          Width = 65
          Height = 25
          Caption = 'AutoConfig'
          TabOrder = 6
          OnClick = Button63Click
        end
        object foundeddate: TEdit
          Left = 272
          Top = 48
          Width = 81
          Height = 22
          TabOrder = 7
          OnKeyUp = foundeddateKeyUp
        end
        object Button271: TButton
          Left = 416
          Top = 56
          Width = 65
          Height = 25
          Caption = 'Discography'
          TabOrder = 8
          OnClick = Button271Click
        end
      end
      object PageControl2: TPageControl
        Left = 312
        Top = 288
        Width = 489
        Height = 369
        ActivePage = TabSheet60
        TabOrder = 3
        object TabSheet14: TTabSheet
          Caption = 'Sublabel Management'
          object Label67: TLabel
            Left = 8
            Top = 8
            Width = 408
            Height = 28
            AutoSize = False
            Caption = 
              'This is a convenient interface of creating sublabels from other ' +
              'record labels.'#13#10'It simply links all chosen record labels to this' +
              ' label and lists them in the list box below.'
          end
          object sublabels: TListBox
            Left = 0
            Top = 48
            Width = 185
            Height = 257
            ItemHeight = 14
            TabOrder = 0
            OnClick = sublabelsClick
          end
          object Button38: TButton
            Left = 72
            Top = 320
            Width = 49
            Height = 17
            Caption = 'Add'
            TabOrder = 1
            OnClick = Button38Click
          end
          object Button39: TButton
            Left = 128
            Top = 320
            Width = 57
            Height = 17
            Caption = 'Delete'
            TabOrder = 2
            OnClick = Button39Click
          end
          object sublabelinfobox: TGroupBox
            Left = 200
            Top = 48
            Width = 273
            Height = 265
            Caption = 'Sublabel information'
            TabOrder = 3
            object Label93: TLabel
              Left = 8
              Top = 24
              Width = 67
              Height = 14
              Caption = 'Label name:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label337: TLabel
              Left = 8
              Top = 72
              Width = 37
              Height = 14
              Caption = 'Genre:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label338: TLabel
              Left = 8
              Top = 56
              Width = 51
              Height = 14
              Caption = 'Founded:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label339: TLabel
              Left = 8
              Top = 40
              Width = 81
              Height = 14
              Caption = 'Release types:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label340: TLabel
              Left = 8
              Top = 136
              Width = 80
              Height = 14
              Caption = 'Signed artists:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object sublabelsignedartists: TLabel
              Left = 8
              Top = 152
              Width = 257
              Height = 105
              AutoSize = False
            end
            object sublabelname: TLabel
              Left = 96
              Top = 24
              Width = 169
              Height = 14
              AutoSize = False
            end
            object sublabelgenre: TLabel
              Left = 96
              Top = 72
              Width = 169
              Height = 14
              AutoSize = False
            end
            object sublabelfounded: TLabel
              Left = 96
              Top = 56
              Width = 169
              Height = 14
              AutoSize = False
            end
            object sublabelreleasetypes: TLabel
              Left = 96
              Top = 40
              Width = 169
              Height = 14
              AutoSize = False
            end
            object Label341: TLabel
              Left = 8
              Top = 88
              Width = 68
              Height = 14
              Caption = 'Parent label:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object subparentlabel: TLabel
              Left = 96
              Top = 88
              Width = 169
              Height = 14
              AutoSize = False
            end
          end
        end
        object TabSheet15: TTabSheet
          Caption = 'Label Info'
          ImageIndex = 1
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label69: TLabel
            Left = 8
            Top = 48
            Width = 98
            Height = 14
            Caption = 'Release main genre:'
          end
          object Label70: TLabel
            Left = 8
            Top = 104
            Width = 92
            Height = 14
            Caption = 'Release Subgenre:'
          end
          object Label71: TLabel
            Left = 8
            Top = 136
            Width = 50
            Height = 14
            Caption = 'Staff size:'
          end
          object Label64: TLabel
            Left = 8
            Top = 168
            Width = 61
            Height = 14
            Caption = 'Contact info:'
          end
          object Label267: TLabel
            Left = 8
            Top = 200
            Width = 35
            Height = 14
            Caption = 'Money:'
          end
          object cashview: TLabel
            Left = 264
            Top = 192
            Width = 209
            Height = 14
            AutoSize = False
            Caption = '0.00 '#8364
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label305: TLabel
            Left = 8
            Top = 232
            Width = 65
            Height = 14
            Caption = 'Website URL:'
          end
          object Label336: TLabel
            Left = 8
            Top = 16
            Width = 59
            Height = 14
            Caption = 'Parent label:'
          end
          object Label342: TLabel
            Left = 8
            Top = 288
            Width = 307
            Height = 14
            Caption = 'DiscoGS Name (internal data, for updating & importing purposes):'
          end
          object releasemaingenre: TComboBox
            Left = 112
            Top = 40
            Width = 289
            Height = 22
            TabOrder = 0
            OnClick = releasemaingenreClick
          end
          object releasesubgenre: TComboBox
            Left = 112
            Top = 96
            Width = 289
            Height = 22
            Enabled = False
            TabOrder = 1
            OnClick = releasesubgenreClick
          end
          object releaseonlyflag: TCheckBox
            Left = 8
            Top = 72
            Width = 313
            Height = 17
            Caption = 'Release only this subgenre:'
            TabOrder = 2
            OnClick = releaseonlyflagClick
          end
          object staffsize: TEdit
            Left = 112
            Top = 128
            Width = 81
            Height = 22
            TabOrder = 3
            OnKeyUp = staffsizeKeyUp
          end
          object contactinfo: TEdit
            Left = 112
            Top = 160
            Width = 289
            Height = 22
            TabOrder = 4
            OnKeyUp = contactinfoKeyUp
          end
          object labelcash: TEdit
            Left = 112
            Top = 192
            Width = 145
            Height = 22
            TabOrder = 5
            OnChange = labelcashChange
            OnKeyUp = labelcashKeyUp
          end
          object labelURL: TEdit
            Left = 112
            Top = 224
            Width = 289
            Height = 22
            TabOrder = 6
            OnKeyUp = labelURLKeyUp
          end
          object parentlabel: TComboBox
            Left = 112
            Top = 8
            Width = 289
            Height = 22
            Sorted = True
            TabOrder = 7
            OnClick = parentlabelClick
            Items.Strings = (
              '<< NONE >>')
          end
          object labelisactive: TCheckBox
            Left = 8
            Top = 256
            Width = 393
            Height = 17
            Caption = 'Record label is active'
            TabOrder = 8
            OnClick = labelisactiveClick
          end
          object DiscoGSName: TEdit
            Left = 8
            Top = 304
            Width = 305
            Height = 22
            TabOrder = 9
          end
        end
        object TabSheet16: TTabSheet
          Caption = 'Signed Artists'
          ImageIndex = 2
          object Label72: TLabel
            Left = 264
            Top = 0
            Width = 26
            Height = 14
            Caption = 'Artist'
          end
          object Label73: TLabel
            Left = 264
            Top = 48
            Width = 65
            Height = 14
            Caption = 'Signed since:'
          end
          object Label74: TLabel
            Left = 264
            Top = 88
            Width = 83
            Height = 14
            Caption = 'Contract expires:'
          end
          object artistgenre: TLabel
            Left = 296
            Top = 0
            Width = 177
            Height = 11
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label308: TLabel
            Left = 264
            Top = 168
            Width = 93
            Height = 14
            Caption = 'Website biography:'
          end
          object signedartists: TListBox
            Left = 0
            Top = 8
            Width = 249
            Height = 257
            ItemHeight = 14
            TabOrder = 0
            OnClick = signedartistsClick
          end
          object artistname: TComboBox
            Left = 264
            Top = 16
            Width = 209
            Height = 22
            TabOrder = 1
            OnClick = artistnameClick
          end
          object signedsince: TEdit
            Left = 264
            Top = 64
            Width = 209
            Height = 22
            TabOrder = 2
            OnKeyUp = signedsinceKeyUp
          end
          object contractexpires: TEdit
            Left = 264
            Top = 104
            Width = 209
            Height = 22
            TabOrder = 3
            OnKeyUp = contractexpiresKeyUp
          end
          object Button40: TButton
            Left = 136
            Top = 272
            Width = 49
            Height = 17
            Caption = 'Add'
            TabOrder = 4
            OnClick = Button40Click
          end
          object Button41: TButton
            Left = 192
            Top = 272
            Width = 57
            Height = 17
            Caption = 'Delete'
            TabOrder = 5
            OnClick = Button41Click
          end
          object Button106: TButton
            Left = 392
            Top = 136
            Width = 81
            Height = 25
            Caption = 'Edit Contract'
            Enabled = False
            TabOrder = 6
            OnClick = Button106Click
          end
          object Memo2: TMemo
            Left = 264
            Top = 184
            Width = 209
            Height = 105
            TabOrder = 7
          end
        end
        object TabSheet24: TTabSheet
          Caption = 'Label Logo'
          ImageIndex = 3
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Bevel3: TBevel
            Left = 16
            Top = 24
            Width = 449
            Height = 137
            Shape = bsFrame
          end
          object Image3: TImage
            Left = 16
            Top = 24
            Width = 449
            Height = 137
            Center = True
            Proportional = True
            Stretch = True
            Transparent = True
          end
          object Button90: TButton
            Left = 280
            Top = 168
            Width = 89
            Height = 25
            Caption = 'Load'
            TabOrder = 0
            OnClick = Button90Click
          end
          object Button91: TButton
            Left = 376
            Top = 168
            Width = 89
            Height = 25
            Caption = 'Clear'
            TabOrder = 1
            OnClick = Button91Click
          end
        end
        object TabSheet51: TTabSheet
          Caption = 'Miscellaneous'
          ImageIndex = 4
          object Label282: TLabel
            Left = 8
            Top = 24
            Width = 265
            Height = 14
            Caption = 'Minimum overall quality of demos before contract offer:'
          end
          object Label283: TLabel
            Left = 8
            Top = 56
            Width = 178
            Height = 14
            Caption = 'Age limit (not signed below this age):'
          end
          object demoq: TEdit
            Left = 280
            Top = 16
            Width = 49
            Height = 22
            TabOrder = 0
            OnKeyUp = demoqKeyUp
          end
          object agelimit: TEdit
            Left = 280
            Top = 48
            Width = 49
            Height = 22
            TabOrder = 1
            OnKeyUp = agelimitKeyUp
          end
          object Button269: TButton
            Left = 16
            Top = 240
            Width = 145
            Height = 25
            Caption = 'Dump Predef Chronology'
            TabOrder = 2
            OnClick = Button269Click
          end
          object Button270: TButton
            Left = 16
            Top = 272
            Width = 145
            Height = 25
            Caption = 'Import label discography'
            TabOrder = 3
            OnClick = Button270Click
          end
          object digitalversionsstart: TEdit
            Left = 280
            Top = 80
            Width = 89
            Height = 22
            TabOrder = 4
            OnKeyUp = digitalversionsstartKeyUp
          end
          object digitalrerelease: TCheckBox
            Left = 8
            Top = 88
            Width = 257
            Height = 17
            Caption = 'Release digital versions of vinyl/cd: (Start date)'
            TabOrder = 5
            OnClick = digitalrereleaseClick
          end
          object usesublabelfordigitals: TCheckBox
            Left = 8
            Top = 120
            Width = 273
            Height = 17
            Caption = 'Use this label for digital releases: (off=this label)'
            TabOrder = 6
            OnClick = usesublabelfordigitalsClick
          end
          object DigitalSublabel: TComboBox
            Left = 280
            Top = 112
            Width = 177
            Height = 22
            Sorted = True
            TabOrder = 7
            OnClick = DigitalSublabelClick
          end
          object movetodigitalreleases: TCheckBox
            Left = 8
            Top = 152
            Width = 257
            Height = 17
            Caption = 'Move to digital releases on this date:'
            TabOrder = 8
            OnClick = movetodigitalreleasesClick
          end
          object MoveToDigitalDate: TEdit
            Left = 280
            Top = 144
            Width = 89
            Height = 22
            TabOrder = 9
            OnKeyUp = MoveToDigitalDateKeyUp
          end
          object Button276: TButton
            Left = 176
            Top = 240
            Width = 129
            Height = 25
            Caption = 'Edit Release Schedule'
            TabOrder = 10
            OnClick = Button276Click
          end
          object UseAIForDescriptions: TCheckBox
            Left = 9
            Top = 180
            Width = 201
            Height = 17
            Caption = 'Use AI to generate descriptioms'
            TabOrder = 11
            OnClick = UseAIForDescriptionsClick
          end
        end
        object TabSheet56: TTabSheet
          Caption = 'GMDB Info'
          ImageIndex = 5
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label307: TLabel
            Left = 8
            Top = 8
            Width = 219
            Height = 14
            Caption = 'Text for GMDB Info Page (similar to DiscoGS):'
          end
          object labeldesc: TMemo
            Left = 8
            Top = 24
            Width = 457
            Height = 273
            TabOrder = 0
            OnKeyUp = labeldescKeyUp
          end
          object Button230: TButton
            Left = 8
            Top = 304
            Width = 105
            Height = 33
            Caption = 'Test Label Website'
            TabOrder = 1
            OnClick = Button230Click
          end
          object Button251: TButton
            Left = 344
            Top = 303
            Width = 121
            Height = 34
            Caption = 'Generate with GPT-3'
            TabOrder = 2
            OnClick = Button251Click
          end
        end
        object TabSheet61: TTabSheet
          Caption = 'Label activation'
          ImageIndex = 7
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label343: TLabel
            Left = 8
            Top = 16
            Width = 400
            Height = 14
            Caption = 
              'World news message for label launch (empty=default messages from' +
              ' text strings):'
          end
          object Label344: TLabel
            Left = 8
            Top = 288
            Width = 366
            Height = 14
            Caption = 
              'Relaunch label on this date: (leave empty if not relaunched or s' +
              'till functional)'
          end
          object Label345: TLabel
            Left = 8
            Top = 144
            Width = 95
            Height = 14
            Caption = 'Relaunch message:'
          end
          object labellaunchmsg: TMemo
            Left = 8
            Top = 32
            Width = 465
            Height = 91
            TabOrder = 0
            OnKeyUp = labellaunchmsgKeyUp
          end
          object relaunchdate: TEdit
            Left = 8
            Top = 304
            Width = 465
            Height = 22
            TabOrder = 1
            OnKeyUp = relaunchdateKeyUp
          end
          object relaunchmsg: TMemo
            Left = 8
            Top = 160
            Width = 457
            Height = 89
            TabOrder = 2
            OnKeyUp = relaunchmsgKeyUp
          end
          object aibutton_launch: TButton
            Left = 384
            Top = 129
            Width = 81
            Height = 25
            Caption = 'Use Ollama AI'
            TabOrder = 3
            OnClick = aibutton_launchClick
          end
          object aibutton_relaunch: TButton
            Left = 384
            Top = 255
            Width = 81
            Height = 25
            Caption = 'Use Ollama AI'
            TabOrder = 4
            OnClick = aibutton_relaunchClick
          end
        end
        object TabSheet60: TTabSheet
          Caption = 'Label deactivation'
          ImageIndex = 6
          object Label65: TLabel
            Left = 16
            Top = 16
            Width = 175
            Height = 14
            Caption = 'Label becomes defunct on this date:'
          end
          object Label66: TLabel
            Left = 16
            Top = 40
            Width = 143
            Height = 14
            Caption = 'Label defunct announcement:'
          end
          object Label68: TLabel
            Left = 16
            Top = 240
            Width = 90
            Height = 14
            Caption = 'Sublabel selection:'
          end
          object labeldefunctdate: TEdit
            Left = 208
            Top = 8
            Width = 177
            Height = 22
            TabOrder = 0
            OnKeyUp = labeldefunctdateKeyUp
          end
          object labeldefunctannouncement: TMemo
            Left = 16
            Top = 56
            Width = 449
            Height = 89
            TabOrder = 1
            OnKeyUp = labeldefunctannouncementKeyUp
          end
          object selectaffectedSubLabels: TCheckListBox
            Left = 16
            Top = 256
            Width = 457
            Height = 73
            ItemHeight = 14
            TabOrder = 2
            OnClick = selectaffectedSubLabelsClick
          end
          object GroupBox19: TGroupBox
            Left = 16
            Top = 152
            Width = 465
            Height = 81
            Caption = 'When this label becomes defunct, do the following for sublabels:'
            TabOrder = 3
            object choosenewlabel: TComboBox
              Left = 256
              Top = 27
              Width = 193
              Height = 22
              TabOrder = 0
              Visible = False
              OnClick = choosenewlabelClick
            end
            object terminateremaining: TCheckBox
              Left = 8
              Top = 56
              Width = 449
              Height = 17
              Caption = 
                'Preserve selected sublabels and deactivate remaining ones (none ' +
                'selected=terminate all)'
              TabOrder = 1
              OnClick = terminateremainingClick
            end
            object movetonewlabel: TCheckBox
              Left = 8
              Top = 32
              Width = 241
              Height = 17
              Caption = 'Label continues operation under this name:'
              TabOrder = 2
              OnClick = movetonewlabelClick
            end
          end
          object aibutton_defunct: TButton
            Left = 391
            Top = 25
            Width = 75
            Height = 25
            Caption = 'Use Ollama AI'
            TabOrder = 4
            OnClick = aibutton_defunctClick
          end
        end
        object TabSheet65: TTabSheet
          Caption = 'Game World Messages'
          ImageIndex = 8
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label364: TLabel
            Left = 8
            Top = 16
            Width = 151
            Height = 14
            Caption = 'Switch to digital releases (title):'
          end
          object Label365: TLabel
            Left = 8
            Top = 48
            Width = 153
            Height = 14
            Caption = 'Switch to digital releases (text):'
          end
          object DigitalSwitch_Title: TEdit
            Left = 168
            Top = 8
            Width = 305
            Height = 22
            TabOrder = 0
            OnKeyUp = DigitalSwitch_TitleKeyUp
          end
          object DigitalSwitch_Text: TMemo
            Left = 8
            Top = 64
            Width = 465
            Height = 89
            TabOrder = 1
            OnKeyUp = DigitalSwitch_TextKeyUp
          end
        end
      end
      object Button61: TButton
        Left = 16
        Top = 456
        Width = 73
        Height = 25
        Hint = 
          'This button will populate all record labels with artists that ar' +
          'en'#39't signed anywhere yet'
        Caption = 'Sign artists'
        TabOrder = 4
        OnClick = Button61Click
      end
      object Button64: TButton
        Left = 96
        Top = 456
        Width = 65
        Height = 25
        Caption = 'Clear all'
        TabOrder = 5
        OnClick = Button64Click
      end
      object Button181: TButton
        Left = 176
        Top = 488
        Width = 113
        Height = 25
        Caption = 'init new fields'
        TabOrder = 6
        OnClick = Button181Click
      end
      object Button196: TButton
        Left = 16
        Top = 488
        Width = 145
        Height = 25
        Caption = 'Assign establishment dates'
        TabOrder = 7
        OnClick = Button196Click
      end
      object Button229: TButton
        Left = 176
        Top = 560
        Width = 113
        Height = 33
        Caption = 'Create Website folders'
        TabOrder = 8
        OnClick = Button229Click
      end
      object Button239: TButton
        Left = 176
        Top = 520
        Width = 113
        Height = 33
        Caption = 'Flush record labels'
        TabOrder = 9
        OnClick = Button239Click
      end
      object RecordLabelList: TTreeView
        Left = 8
        Top = 32
        Width = 289
        Height = 417
        Images = ImageList2
        Indent = 19
        PopupMenu = recordlabelmenu
        ShowLines = False
        SortType = stText
        TabOrder = 10
        OnClick = recordlabellistClick
      end
      object Button252: TButton
        Left = 176
        Top = 600
        Width = 113
        Height = 25
        Caption = 'Validate Labels'
        TabOrder = 11
        OnClick = Button252Click
      end
      object Button253: TButton
        Left = 16
        Top = 520
        Width = 145
        Height = 25
        Caption = 'Generate label managers'
        TabOrder = 12
        OnClick = Button253Click
      end
      object Button266: TButton
        Left = 24
        Top = 624
        Width = 121
        Height = 25
        Caption = 'Allocate funds'
        TabOrder = 13
        OnClick = Button266Click
      end
      object Button268: TButton
        Left = 176
        Top = 632
        Width = 113
        Height = 25
        Caption = 'Prune invalid contracts'
        TabOrder = 14
        OnClick = Button268Click
      end
      object btn2: TButton
        Left = 24
        Top = 552
        Width = 113
        Height = 25
        Caption = 'Search DiscoGS'
        TabOrder = 15
        OnClick = btn2Click
      end
      object btn3: TButton
        Left = 24
        Top = 584
        Width = 129
        Height = 25
        Caption = 'Create From DBX'
        TabOrder = 16
        OnClick = btn3Click
      end
    end
    object TabSheet11: TTabSheet
      Caption = 'Releases'
      ImageIndex = 10
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label75: TLabel
        Left = 8
        Top = 8
        Width = 100
        Height = 14
        Caption = 'Releases master list:'
      end
      object Label76: TLabel
        Left = 344
        Top = 8
        Width = 26
        Height = 14
        Caption = 'Artist'
      end
      object Label77: TLabel
        Left = 344
        Top = 80
        Width = 61
        Height = 14
        Caption = 'Release title:'
      end
      object Label78: TLabel
        Left = 344
        Top = 120
        Width = 64
        Height = 14
        Caption = 'Record Label'
      end
      object Label92: TLabel
        Left = 376
        Top = 192
        Width = 38
        Height = 14
        Caption = 'Label92'
      end
      object releaseslist: TListBox
        Left = 8
        Top = 24
        Width = 321
        Height = 441
        ItemHeight = 14
        TabOrder = 0
        OnClick = releaseslistClick
      end
      object Button46: TButton
        Left = 216
        Top = 488
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 1
        OnClick = Button46Click
      end
      object Button47: TButton
        Left = 272
        Top = 488
        Width = 57
        Height = 17
        Caption = 'Delete'
        TabOrder = 2
        OnClick = Button47Click
      end
      object relartistlist: TComboBox
        Left = 344
        Top = 24
        Width = 385
        Height = 22
        Sorted = True
        TabOrder = 3
        OnClick = relartistlistClick
      end
      object VAFlag: TCheckBox
        Left = 344
        Top = 48
        Width = 97
        Height = 17
        Caption = 'Various Artists'
        TabOrder = 4
        OnClick = VAFlagClick
      end
      object reltitle: TEdit
        Left = 344
        Top = 96
        Width = 385
        Height = 22
        TabOrder = 5
        OnKeyUp = reltitleKeyUp
      end
      object usesublabel: TCheckBox
        Left = 344
        Top = 168
        Width = 89
        Height = 17
        Caption = 'Sublabel:'
        TabOrder = 6
        OnClick = usesublabelClick
      end
      object relrecordlabel: TComboBox
        Left = 344
        Top = 136
        Width = 385
        Height = 22
        Sorted = True
        TabOrder = 7
        OnClick = relrecordlabelClick
      end
      object sublabelsel: TComboBox
        Left = 432
        Top = 160
        Width = 297
        Height = 22
        TabOrder = 8
        OnClick = sublabelselClick
      end
      object PageControl3: TPageControl
        Left = 344
        Top = 184
        Width = 465
        Height = 401
        ActivePage = TabSheet7
        MultiLine = True
        TabOrder = 9
        object TabSheet7: TTabSheet
          Caption = 'Track list'
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label79: TLabel
            Left = 144
            Top = 296
            Width = 64
            Height = 13
            AutoSize = False
            Caption = 'Disc run time:'
          end
          object runtimelab: TLabel
            Left = 216
            Top = 296
            Width = 67
            Height = 13
            AutoSize = False
            BiDiMode = bdRightToLeft
            Caption = '[ 00:00:00 ] '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBiDiMode = False
            ParentFont = False
          end
          object Label81: TLabel
            Left = 48
            Top = 200
            Width = 59
            Height = 14
            Caption = 'Track name:'
          end
          object Label82: TLabel
            Left = 128
            Top = 224
            Width = 48
            Height = 14
            Caption = 'Generate:'
          end
          object Label86: TLabel
            Left = 288
            Top = 224
            Width = 46
            Height = 14
            Caption = 'track src:'
          end
          object Label88: TLabel
            Left = 8
            Top = 8
            Width = 44
            Height = 14
            Caption = 'Disc List:'
          end
          object Label44: TLabel
            Left = 16
            Top = 248
            Width = 78
            Height = 14
            Caption = 'GenerateParam:'
          end
          object maxlength: TLabel
            Left = 288
            Top = 296
            Width = 81
            Height = 13
            AutoSize = False
            Caption = '/ [ 00:00:00 ]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label110: TLabel
            Left = 16
            Top = 272
            Width = 48
            Height = 14
            Caption = 'Featuring:'
          end
          object Label362: TLabel
            Left = 96
            Top = 323
            Width = 50
            Height = 14
            AutoSize = False
            Caption = 'Song UID: '
          end
          object rlssonguid: TLabel
            Left = 144
            Top = 323
            Width = 305
            Height = 14
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object tracklist: TListBox
            Left = 112
            Top = 8
            Width = 337
            Height = 145
            ItemHeight = 14
            TabOrder = 0
            OnClick = tracklistClick
          end
          object Button48: TButton
            Left = 112
            Top = 160
            Width = 57
            Height = 17
            Caption = 'Add'
            TabOrder = 1
            OnClick = Button48Click
          end
          object Button49: TButton
            Left = 176
            Top = 160
            Width = 57
            Height = 17
            Caption = 'Delete'
            TabOrder = 2
            OnClick = Button49Click
          end
          object Button50: TButton
            Left = 368
            Top = 296
            Width = 81
            Height = 17
            Hint = 
              'This button goes through the track list and generates the tracks' +
              ' marked as dynamic tracks.'
            Caption = 'Build Release'
            TabOrder = 3
            OnClick = Button50Click
          end
          object tracknamestring: TEdit
            Left = 112
            Top = 192
            Width = 265
            Height = 22
            TabOrder = 4
            OnKeyUp = tracknamestringKeyUp
          end
          object dynamictrack: TCheckBox
            Left = 16
            Top = 224
            Width = 89
            Height = 17
            Caption = 'Dynamic track'
            TabOrder = 5
            OnClick = dynamictrackClick
          end
          object trkgenerate: TComboBox
            Left = 184
            Top = 216
            Width = 97
            Height = 22
            TabOrder = 6
            Text = 'nothing'
            OnClick = trkgenerateClick
            Items.Strings = (
              'nothing'
              'radioedit'
              'remix'
              'dubmix'
              'clubmix'
              'vocalmix'
              'randomtrack'
              'originaldub'
              'originalvocal'
              'originalclub')
          end
          object disclist: TListBox
            Left = 8
            Top = 24
            Width = 97
            Height = 105
            ItemHeight = 14
            TabOrder = 7
            OnClick = disclistClick
          end
          object picktrack: TButton
            Left = 368
            Top = 272
            Width = 81
            Height = 17
            Caption = 'Select Tracks'
            TabOrder = 8
            OnClick = picktrackClick
          end
          object Button53: TButton
            Left = 16
            Top = 128
            Width = 41
            Height = 17
            Caption = 'Add'
            TabOrder = 9
            OnClick = Button53Click
          end
          object Button54: TButton
            Left = 56
            Top = 128
            Width = 33
            Height = 17
            Caption = 'Del'
            TabOrder = 10
            OnClick = Button54Click
          end
          object tracksrc: TComboBox
            Left = 336
            Top = 216
            Width = 65
            Height = 22
            TabOrder = 11
            OnClick = tracksrcClick
          end
          object generateparam: TEdit
            Left = 112
            Top = 240
            Width = 201
            Height = 22
            TabOrder = 12
            OnKeyUp = generateparamKeyUp
          end
          object featur: TEdit
            Left = 112
            Top = 264
            Width = 193
            Height = 22
            TabOrder = 13
            OnKeyUp = featurKeyUp
          end
          object Button98: TButton
            Left = 368
            Top = 248
            Width = 81
            Height = 17
            Caption = 'Erase Disc'
            TabOrder = 14
            OnClick = Button98Click
          end
          object Button99: TButton
            Left = 384
            Top = 192
            Width = 65
            Height = 17
            Caption = 'custom'
            TabOrder = 15
            OnClick = Button99Click
          end
          object Button100: TButton
            Left = 312
            Top = 272
            Width = 49
            Height = 17
            Caption = 'rndtrk'
            TabOrder = 16
            OnClick = Button100Click
          end
          object discismixed: TCheckBox
            Left = 8
            Top = 160
            Width = 97
            Height = 17
            Caption = 'Disc is a DJ Mix'
            TabOrder = 17
            OnClick = discismixedClick
          end
        end
        object TabSheet8: TTabSheet
          Caption = 'Label Hype Text'
          ImageIndex = 1
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object labelhypetext: TMemo
            Left = 0
            Top = 0
            Width = 457
            Height = 249
            TabOrder = 0
            OnKeyUp = labelhypetextKeyUp
          end
          object Button51: TButton
            Left = 0
            Top = 264
            Width = 73
            Height = 17
            Caption = 'Generate'
            TabOrder = 1
            OnClick = Button51Click
          end
        end
        object TabSheet9: TTabSheet
          Caption = 'Release Info'
          ImageIndex = 2
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label83: TLabel
            Left = 8
            Top = 24
            Width = 66
            Height = 14
            Caption = 'Release date:'
          end
          object Label84: TLabel
            Left = 8
            Top = 56
            Width = 33
            Height = 14
            Caption = 'Genre:'
          end
          object Label85: TLabel
            Left = 8
            Top = 104
            Width = 36
            Height = 14
            Caption = 'Format:'
          end
          object Label87: TLabel
            Left = 8
            Top = 168
            Width = 54
            Height = 14
            Caption = 'Disc count:'
          end
          object numdiscs: TLabel
            Left = 96
            Top = 168
            Width = 89
            Height = 13
            AutoSize = False
            Caption = '0 discs'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label80: TLabel
            Left = 8
            Top = 136
            Width = 81
            Height = 14
            Caption = 'Release number:'
          end
          object Label116: TLabel
            Left = 8
            Top = 208
            Width = 56
            Height = 14
            Caption = 'Retail Price:'
          end
          object Label117: TLabel
            Left = 232
            Top = 208
            Width = 132
            Height = 14
            Caption = '[digital only] Price per track:'
          end
          object Label266: TLabel
            Left = 8
            Top = 240
            Width = 75
            Height = 14
            Caption = 'Release status:'
          end
          object reldate: TEdit
            Left = 96
            Top = 16
            Width = 129
            Height = 22
            TabOrder = 0
            OnKeyUp = reldateKeyUp
          end
          object relgenre: TComboBox
            Left = 96
            Top = 48
            Width = 289
            Height = 22
            TabOrder = 1
            OnClick = relgenreClick
          end
          object releaseformat: TComboBox
            Left = 96
            Top = 96
            Width = 289
            Height = 22
            TabOrder = 2
            OnClick = releaseformatClick
          end
          object relnum: TEdit
            Left = 96
            Top = 128
            Width = 73
            Height = 22
            TabOrder = 3
            OnKeyUp = relnumKeyUp
          end
          object releaseisCDR: TCheckBox
            Left = 96
            Top = 72
            Width = 121
            Height = 17
            Caption = 'CDr (artist promo)'
            TabOrder = 4
            OnClick = releaseisCDRClick
          end
          object retailprice: TEdit
            Left = 96
            Top = 200
            Width = 129
            Height = 22
            TabOrder = 5
            OnKeyUp = retailpriceKeyUp
          end
          object pricepertrack: TEdit
            Left = 376
            Top = 200
            Width = 73
            Height = 22
            Enabled = False
            TabOrder = 6
          end
          object retailsetbutton: TButton
            Left = 384
            Top = 232
            Width = 65
            Height = 25
            Caption = 'Set to retail'
            Enabled = False
            TabOrder = 7
            OnClick = retailsetbuttonClick
          end
          object relstatus: TComboBox
            Left = 96
            Top = 232
            Width = 193
            Height = 22
            TabOrder = 8
            OnClick = relstatusClick
            Items.Strings = (
              'Unreleased'
              'Released')
          end
        end
        object TabSheet22: TTabSheet
          Caption = 'Front cover'
          ImageIndex = 3
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Bevel2: TBevel
            Left = 8
            Top = 16
            Width = 256
            Height = 256
            Shape = bsFrame
          end
          object Image1: TImage
            Left = 8
            Top = 16
            Width = 256
            Height = 256
          end
          object Button86: TButton
            Left = 280
            Top = 24
            Width = 89
            Height = 25
            Caption = 'Load'
            TabOrder = 0
            OnClick = Button86Click
          end
          object Button87: TButton
            Left = 280
            Top = 56
            Width = 89
            Height = 25
            Caption = 'Clear'
            TabOrder = 1
            OnClick = Button87Click
          end
        end
        object TabSheet23: TTabSheet
          Caption = 'Back cover (tracklist)'
          ImageIndex = 4
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Bevel1: TBevel
            Left = 8
            Top = 16
            Width = 256
            Height = 256
            Shape = bsFrame
          end
          object Image2: TImage
            Left = 8
            Top = 16
            Width = 256
            Height = 256
          end
          object Button88: TButton
            Left = 280
            Top = 24
            Width = 89
            Height = 25
            Caption = 'Load'
            TabOrder = 0
            OnClick = Button88Click
          end
          object Button89: TButton
            Left = 280
            Top = 56
            Width = 89
            Height = 25
            Caption = 'Clear'
            TabOrder = 1
            OnClick = Button89Click
          end
        end
        object TabSheet25: TTabSheet
          Caption = 'Release Maker Tools'
          ImageIndex = 5
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Button65: TButton
            Left = 16
            Top = 18
            Width = 137
            Height = 23
            Caption = 'Release Generator'
            TabOrder = 0
            OnClick = Button65Click
          end
          object Button92: TButton
            Left = 160
            Top = 16
            Width = 137
            Height = 25
            Caption = 'Clone Release'
            TabOrder = 1
          end
          object Button93: TButton
            Left = 16
            Top = 48
            Width = 137
            Height = 25
            Caption = 'Move release to top'
            TabOrder = 2
            OnClick = Button93Click
          end
          object Button58: TButton
            Left = 160
            Top = 48
            Width = 137
            Height = 25
            Caption = 'Rebuild All Releases'
            TabOrder = 3
            OnClick = Button58Click
          end
          object Button101: TButton
            Left = 16
            Top = 80
            Width = 137
            Height = 25
            Caption = 'Financial test'
            TabOrder = 4
            OnClick = Button101Click
          end
          object Button102: TButton
            Left = 160
            Top = 80
            Width = 137
            Height = 25
            Caption = 'Initialize retail prices'
            TabOrder = 5
            OnClick = Button102Click
          end
          object Button138: TButton
            Left = 16
            Top = 144
            Width = 129
            Height = 25
            Caption = 'SingleGenerator Test'
            TabOrder = 6
            OnClick = Button138Click
          end
          object Button139: TButton
            Left = 16
            Top = 176
            Width = 129
            Height = 25
            Caption = 'MaxiGeneratorTest'
            TabOrder = 7
            OnClick = Button139Click
          end
          object Button140: TButton
            Left = 16
            Top = 208
            Width = 129
            Height = 25
            Caption = 'AlbumGenerator Test'
            TabOrder = 8
            OnClick = Button140Click
          end
          object Button145: TButton
            Left = 16
            Top = 240
            Width = 129
            Height = 25
            Caption = 'CompGenerator Test'
            TabOrder = 9
            OnClick = Button145Click
          end
          object forcelabel: TCheckBox
            Left = 160
            Top = 152
            Width = 81
            Height = 17
            Caption = 'Force label:'
            TabOrder = 10
          end
          object forcelabellist: TComboBox
            Left = 240
            Top = 144
            Width = 209
            Height = 22
            Sorted = True
            TabOrder = 11
          end
          object fmedia: TCheckBox
            Left = 160
            Top = 184
            Width = 105
            Height = 17
            Caption = 'Force Media type:'
            TabOrder = 12
          end
          object fmediatype: TComboBox
            Left = 272
            Top = 176
            Width = 177
            Height = 22
            TabOrder = 13
            Items.Strings = (
              'CD'
              'Vinyl'
              'Digital')
          end
          object Button221: TButton
            Left = 304
            Top = 16
            Width = 145
            Height = 25
            Caption = 'Make Scene Release'
            TabOrder = 14
            OnClick = Button221Click
          end
          object forcegenres: TComboBox
            Left = 272
            Top = 208
            Width = 177
            Height = 22
            TabOrder = 15
            Items.Strings = (
              'CD'
              'Vinyl'
              'Digital')
          end
          object rlforcegenre: TCheckBox
            Left = 160
            Top = 216
            Width = 105
            Height = 17
            Caption = 'Force genre'
            TabOrder = 16
          end
          object Button254: TButton
            Left = 304
            Top = 48
            Width = 145
            Height = 25
            Caption = 'Force scene group'
            TabOrder = 17
            OnClick = Button254Click
          end
        end
        object TabSheet26: TTabSheet
          Caption = 'Release Credits'
          ImageIndex = 6
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label112: TLabel
            Left = 16
            Top = 16
            Width = 70
            Height = 14
            Caption = 'Co-producers:'
          end
          object Label113: TLabel
            Left = 88
            Top = 160
            Width = 58
            Height = 14
            Caption = 'Artist name:'
          end
          object Label289: TLabel
            Left = 88
            Top = 192
            Width = 72
            Height = 14
            Caption = 'Concatenation:'
          end
          object Label325: TLabel
            Left = 88
            Top = 224
            Width = 50
            Height = 14
            Caption = 'Artist role:'
          end
          object relcoproducers: TListBox
            Left = 96
            Top = 16
            Width = 225
            Height = 105
            ItemHeight = 14
            TabOrder = 0
            OnClick = relcoproducersClick
          end
          object Button96: TButton
            Left = 144
            Top = 128
            Width = 49
            Height = 17
            Caption = 'Delete'
            TabOrder = 1
            OnClick = Button96Click
          end
          object Button97: TButton
            Left = 88
            Top = 128
            Width = 49
            Height = 17
            Caption = 'Add'
            TabOrder = 2
            OnClick = Button97Click
          end
          object relcoproducerslist: TComboBox
            Left = 216
            Top = 152
            Width = 225
            Height = 22
            TabOrder = 3
            OnClick = relcoproducerslistClick
          end
          object concatenation: TComboBox
            Left = 216
            Top = 184
            Width = 65
            Height = 22
            TabOrder = 4
            OnClick = concatenationClick
            Items.Strings = (
              '&'
              'vs'
              'feat.'
              ','
              '/')
          end
          object newaliasflag: TCheckBox
            Left = 8
            Top = 248
            Width = 209
            Height = 17
            Caption = 'Form new alias with co-producers:'
            TabOrder = 5
            OnClick = newaliasflagClick
          end
          object newaliasname: TEdit
            Left = 216
            Top = 248
            Width = 225
            Height = 22
            TabOrder = 6
            OnKeyUp = newaliasnameKeyUp
          end
          object useonlyjointalias: TCheckBox
            Left = 8
            Top = 280
            Width = 433
            Height = 17
            Caption = 'Use only joint alias instead of xx presents yy'
            TabOrder = 7
            OnClick = useonlyjointaliasClick
          end
          object coproducerrole: TComboBox
            Left = 216
            Top = 216
            Width = 225
            Height = 22
            TabOrder = 8
            OnClick = coproducerroleClick
            Items.Strings = (
              'Producer'
              'Vocalist'
              'Mastering'
              'MC'
              'Live instruments'
              'DJ Mix'
              'Presenter')
          end
        end
        object TabSheet48: TTabSheet
          Caption = 'Debug stuff'
          ImageIndex = 7
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label268: TLabel
            Left = 16
            Top = 24
            Width = 82
            Height = 14
            Caption = 'Song start index:'
          end
          object Label269: TLabel
            Left = 16
            Top = 56
            Width = 78
            Height = 14
            Caption = 'Song end index:'
          end
          object songstartind: TEdit
            Left = 112
            Top = 16
            Width = 97
            Height = 22
            TabOrder = 0
            OnKeyUp = songstartindKeyUp
          end
          object songendind: TEdit
            Left = 112
            Top = 48
            Width = 97
            Height = 22
            TabOrder = 1
            OnKeyUp = songendindKeyUp
          end
        end
      end
      object releasealias: TCheckBox
        Left = 488
        Top = 48
        Width = 153
        Height = 17
        Caption = 'Use alias:'
        TabOrder = 10
        OnClick = releasealiasClick
      end
      object rel_aliases: TComboBox
        Left = 488
        Top = 68
        Width = 241
        Height = 22
        Enabled = False
        TabOrder = 11
        OnClick = rel_aliasesClick
      end
      object Button59: TButton
        Left = 744
        Top = 96
        Width = 57
        Height = 17
        Caption = 'Generate'
        TabOrder = 12
        OnClick = Button59Click
      end
      object Button105: TButton
        Left = 16
        Top = 488
        Width = 97
        Height = 17
        Caption = 'Delete all releases'
        TabOrder = 13
        OnClick = Button105Click
      end
      object Button158: TButton
        Left = 736
        Top = 24
        Width = 81
        Height = 25
        Caption = 'In-game view'
        TabOrder = 14
        OnClick = Button158Click
      end
      object Button223: TButton
        Left = 216
        Top = 512
        Width = 113
        Height = 17
        Caption = 'Set release status'
        TabOrder = 15
        OnClick = Button223Click
      end
      object scenerateall: TButton
        Left = 216
        Top = 552
        Width = 113
        Height = 17
        Caption = 'Scenerate whole db'
        TabOrder = 16
        OnClick = scenerateallClick
      end
    end
    object TabSheet13: TTabSheet
      Caption = 'Text Strings'
      ImageIndex = 12
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label118: TLabel
        Left = 16
        Top = 16
        Width = 89
        Height = 14
        Caption = 'List of textdb files:'
      end
      object textdblist: TListBox
        Left = 16
        Top = 32
        Width = 273
        Height = 529
        ItemHeight = 14
        TabOrder = 0
        OnClick = textdblistClick
      end
      object Button109: TButton
        Left = 16
        Top = 576
        Width = 65
        Height = 17
        Caption = 'Add'
        TabOrder = 1
      end
      object Button110: TButton
        Left = 88
        Top = 576
        Width = 73
        Height = 17
        Caption = 'Delete'
        TabOrder = 2
      end
      object PageControl5: TPageControl
        Left = 304
        Top = 24
        Width = 505
        Height = 561
        ActivePage = TabSheet28
        TabOrder = 3
        object TabSheet27: TTabSheet
          Caption = 'Static Strings'
          object Label119: TLabel
            Left = 16
            Top = 216
            Width = 42
            Height = 14
            Caption = 'ID Name:'
          end
          object Label120: TLabel
            Left = 16
            Top = 256
            Width = 23
            Height = 14
            Caption = 'Text:'
          end
          object Label121: TLabel
            Left = 16
            Top = 16
            Width = 76
            Height = 14
            Caption = 'Static string list:'
          end
          object staticstringlist: TListBox
            Left = 16
            Top = 32
            Width = 465
            Height = 145
            ItemHeight = 14
            TabOrder = 0
            OnClick = staticstringlistClick
          end
          object Button107: TButton
            Left = 16
            Top = 184
            Width = 57
            Height = 17
            Caption = 'Add'
            TabOrder = 1
            OnClick = Button107Click
          end
          object Button108: TButton
            Left = 80
            Top = 184
            Width = 57
            Height = 17
            Caption = 'Delete'
            TabOrder = 2
            OnClick = Button108Click
          end
          object sstridname: TEdit
            Left = 16
            Top = 232
            Width = 457
            Height = 22
            TabOrder = 3
            OnKeyUp = sstridnameKeyUp
          end
          object sstrtext: TMemo
            Left = 16
            Top = 272
            Width = 465
            Height = 217
            TabOrder = 4
            OnKeyUp = sstrtextKeyUp
          end
          object Button115: TButton
            Left = 16
            Top = 496
            Width = 81
            Height = 25
            Caption = 'Save data'
            TabOrder = 5
            OnClick = Button115Click
          end
          object Button137: TButton
            Left = 160
            Top = 495
            Width = 145
            Height = 25
            Caption = 'Preview with portraitdialog'
            TabOrder = 6
          end
          object textgenAI: TButton
            Left = 352
            Top = 495
            Width = 121
            Height = 25
            Caption = 'Generate with GPT-3'
            TabOrder = 7
            OnClick = textgenAIClick
          end
        end
        object TabSheet28: TTabSheet
          Caption = 'Random Strings'
          ImageIndex = 1
          object Label122: TLabel
            Left = 16
            Top = 216
            Width = 42
            Height = 14
            Caption = 'ID Name:'
          end
          object Label123: TLabel
            Left = 264
            Top = 256
            Width = 23
            Height = 14
            Caption = 'Text:'
          end
          object Label124: TLabel
            Left = 16
            Top = 16
            Width = 93
            Height = 14
            Caption = 'Random String List:'
          end
          object Label125: TLabel
            Left = 16
            Top = 256
            Width = 81
            Height = 14
            Caption = 'Group String List'
          end
          object Label288: TLabel
            Left = 16
            Top = 496
            Width = 129
            Height = 14
            Caption = 'Nunber of strings in group:'
          end
          object numstrings: TLabel
            Left = 152
            Top = 496
            Width = 57
            Height = 17
            AutoSize = False
            Caption = '0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object rndstringslist: TListBox
            Left = 16
            Top = 32
            Width = 465
            Height = 145
            ItemHeight = 14
            TabOrder = 0
            OnClick = rndstringslistClick
          end
          object Button111: TButton
            Left = 16
            Top = 184
            Width = 57
            Height = 17
            Caption = 'Add'
            TabOrder = 1
            OnClick = Button111Click
          end
          object Button112: TButton
            Left = 80
            Top = 184
            Width = 57
            Height = 17
            Caption = 'Delete'
            TabOrder = 2
            OnClick = Button112Click
          end
          object rndID: TEdit
            Left = 16
            Top = 232
            Width = 457
            Height = 22
            TabOrder = 3
            OnKeyUp = rndIDKeyUp
          end
          object rndstrtext: TMemo
            Left = 264
            Top = 272
            Width = 209
            Height = 193
            TabOrder = 4
          end
          object grpstringslist: TListBox
            Left = 16
            Top = 272
            Width = 241
            Height = 193
            ItemHeight = 14
            TabOrder = 5
            OnClick = grpstringslistClick
          end
          object Button113: TButton
            Left = 16
            Top = 472
            Width = 57
            Height = 17
            Caption = 'Add'
            TabOrder = 6
            OnClick = Button113Click
          end
          object Button114: TButton
            Left = 80
            Top = 472
            Width = 73
            Height = 17
            Caption = 'Delete'
            TabOrder = 7
            OnClick = Button114Click
          end
          object update: TButton
            Left = 408
            Top = 472
            Width = 65
            Height = 17
            Caption = 'update'
            TabOrder = 8
            OnClick = updateClick
          end
          object Button186: TButton
            Left = 192
            Top = 472
            Width = 65
            Height = 17
            Caption = 'from list'
            TabOrder = 9
            OnClick = Button186Click
          end
          object Button94: TButton
            Left = 192
            Top = 504
            Width = 65
            Height = 25
            Caption = 'Export'
            TabOrder = 10
            OnClick = Button94Click
          end
          object Button281: TButton
            Left = 281
            Top = 471
            Width = 121
            Height = 25
            Caption = 'Generate with GPT-3'
            TabOrder = 11
            OnClick = Button281Click
          end
        end
      end
      object Button236: TButton
        Left = 176
        Top = 576
        Width = 113
        Height = 25
        Caption = 'Compile all text to bin'
        TabOrder = 4
        OnClick = Button236Click
      end
    end
    object TabSheet17: TTabSheet
      Caption = 'Release generator structure templates'
      ImageIndex = 10
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label95: TLabel
        Left = 8
        Top = 8
        Width = 94
        Height = 14
        Caption = 'Main genre section:'
      end
      object Label96: TLabel
        Left = 208
        Top = 8
        Width = 88
        Height = 14
        Caption = 'Subgenre section:'
      end
      object Label97: TLabel
        Left = 400
        Top = 8
        Width = 65
        Height = 14
        Caption = 'Template List:'
      end
      object Label98: TLabel
        Left = 616
        Top = 8
        Width = 116
        Height = 14
        Caption = 'Applies for releasetype:'
      end
      object Label101: TLabel
        Left = 400
        Top = 216
        Width = 57
        Height = 14
        Caption = 'Description:'
      end
      object Label102: TLabel
        Left = 400
        Top = 176
        Width = 97
        Height = 14
        Caption = 'Name Format String:'
      end
      object tplmaingenre: TListBox
        Left = 8
        Top = 24
        Width = 193
        Height = 441
        ItemHeight = 14
        TabOrder = 0
        OnClick = tplmaingenreClick
      end
      object tplsubgenrelist: TListBox
        Left = 208
        Top = 24
        Width = 185
        Height = 441
        ItemHeight = 14
        TabOrder = 1
        OnClick = tplsubgenrelistClick
      end
      object Button67: TButton
        Left = 16
        Top = 472
        Width = 65
        Height = 17
        Caption = 'Add'
        TabOrder = 2
      end
      object Button68: TButton
        Left = 88
        Top = 472
        Width = 65
        Height = 17
        Caption = 'Delete'
        TabOrder = 3
      end
      object Button69: TButton
        Left = 216
        Top = 472
        Width = 73
        Height = 17
        Caption = 'Add'
        TabOrder = 4
        OnClick = Button69Click
      end
      object Button70: TButton
        Left = 296
        Top = 472
        Width = 73
        Height = 17
        Caption = 'Delete'
        TabOrder = 5
      end
      object tpllist: TListBox
        Left = 400
        Top = 24
        Width = 209
        Height = 121
        ItemHeight = 14
        TabOrder = 6
        OnClick = tpllistClick
      end
      object Button71: TButton
        Left = 408
        Top = 152
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 7
        OnClick = Button71Click
      end
      object Button72: TButton
        Left = 536
        Top = 152
        Width = 49
        Height = 17
        Caption = 'Delete'
        TabOrder = 8
        OnClick = Button72Click
      end
      object tplreltypeslist: TComboBox
        Left = 616
        Top = 24
        Width = 177
        Height = 22
        TabOrder = 9
        OnClick = tplreltypeslistClick
      end
      object GroupBox10: TGroupBox
        Left = 399
        Top = 256
        Width = 401
        Height = 289
        Caption = 'Track listing'
        TabOrder = 10
        object Label99: TLabel
          Left = 8
          Top = 16
          Width = 44
          Height = 14
          Caption = 'Disc List:'
        end
        object Label100: TLabel
          Left = 120
          Top = 16
          Width = 36
          Height = 14
          Caption = 'Tracks:'
        end
        object Label284: TLabel
          Left = 136
          Top = 152
          Width = 48
          Height = 14
          Caption = 'Generate:'
        end
        object versionnamelbl: TLabel
          Left = 112
          Top = 184
          Width = 70
          Height = 14
          Caption = 'Version Name:'
        end
        object Label285: TLabel
          Left = 80
          Top = 216
          Width = 67
          Height = 14
          Caption = 'Track source:'
        end
        object Label286: TLabel
          Left = 168
          Top = 216
          Width = 20
          Height = 14
          Caption = 'disc'
        end
        object Label287: TLabel
          Left = 264
          Top = 216
          Width = 24
          Height = 14
          Caption = 'track'
        end
        object tpldisclist: TListBox
          Left = 8
          Top = 32
          Width = 105
          Height = 89
          ItemHeight = 14
          TabOrder = 0
          OnClick = tpldisclistClick
        end
        object tpltracklist: TListBox
          Left = 120
          Top = 32
          Width = 209
          Height = 89
          ItemHeight = 14
          TabOrder = 1
          OnClick = tpltracklistClick
        end
        object Button73: TButton
          Left = 8
          Top = 120
          Width = 49
          Height = 17
          Caption = 'Add'
          TabOrder = 2
          OnClick = Button73Click
        end
        object Button74: TButton
          Left = 128
          Top = 120
          Width = 65
          Height = 17
          Caption = 'Add'
          TabOrder = 3
          OnClick = Button74Click
        end
        object Button75: TButton
          Left = 56
          Top = 120
          Width = 41
          Height = 17
          Caption = 'Del'
          TabOrder = 4
          OnClick = Button75Click
        end
        object Button76: TButton
          Left = 200
          Top = 120
          Width = 65
          Height = 17
          Caption = 'Del'
          TabOrder = 5
          OnClick = Button76Click
        end
        object generate: TComboBox
          Left = 192
          Top = 144
          Width = 153
          Height = 22
          TabOrder = 6
          OnClick = generateClick
          Items.Strings = (
            'nothing'
            'radioedit'
            'remix'
            'dubmix'
            'clubmix'
            'originaldub'
            'originalvocal'
            'originalclub'
            'vocalmix'
            'randomtrack'
            'original')
        end
        object rgversionname: TEdit
          Left = 192
          Top = 176
          Width = 193
          Height = 22
          TabOrder = 7
          OnKeyUp = rgversionnameKeyUp
        end
        object tpldiscsrc: TComboBox
          Left = 192
          Top = 208
          Width = 65
          Height = 22
          TabOrder = 8
          OnClick = tpldiscsrcClick
        end
        object tpltracksrc: TComboBox
          Left = 296
          Top = 208
          Width = 65
          Height = 22
          TabOrder = 9
          OnClick = tpltracksrcClick
        end
        object Button210: TButton
          Left = 344
          Top = 48
          Width = 41
          Height = 25
          Caption = 'Mv Up'
          TabOrder = 10
          OnClick = Button210Click
        end
        object Button211: TButton
          Left = 344
          Top = 80
          Width = 41
          Height = 25
          Caption = 'Mv Dn'
          TabOrder = 11
          OnClick = Button211Click
        end
        object CheckBox9: TCheckBox
          Left = 56
          Top = 240
          Width = 329
          Height = 17
          Caption = 'This template is available only if the release contains vocals'
          TabOrder = 12
          OnClick = CheckBox9Click
        end
        object appendversionparam: TCheckBox
          Left = 56
          Top = 264
          Width = 313
          Height = 17
          Caption = 'Append '#39'Original Mix'#39' to random tracks'
          TabOrder = 13
          OnClick = appendversionparamClick
        end
        object digitalmix: TCheckBox
          Left = 184
          Top = 16
          Width = 169
          Height = 17
          Caption = 'This disc is digitally mixed'
          TabOrder = 14
          OnClick = digitalmixClick
        end
      end
      object tmpdesc: TEdit
        Left = 400
        Top = 232
        Width = 353
        Height = 22
        TabOrder = 11
        OnKeyUp = tmpdescKeyUp
      end
      object namefmt: TEdit
        Left = 400
        Top = 192
        Width = 353
        Height = 22
        TabOrder = 12
        OnKeyUp = namefmtKeyUp
      end
      object Button202: TButton
        Left = 16
        Top = 496
        Width = 137
        Height = 17
        Caption = 'Initialize sections'
        TabOrder = 13
        OnClick = Button202Click
      end
      object Button204: TButton
        Left = 480
        Top = 152
        Width = 49
        Height = 17
        Caption = 'Insert'
        TabOrder = 14
        OnClick = Button204Click
      end
      object Button205: TButton
        Left = 616
        Top = 152
        Width = 89
        Height = 17
        Caption = 'Copy templates'
        TabOrder = 15
        OnClick = Button205Click
      end
      object Button206: TButton
        Left = 712
        Top = 152
        Width = 89
        Height = 17
        Caption = 'Paste templates'
        TabOrder = 16
        OnClick = Button206Click
      end
      object Button207: TButton
        Left = 616
        Top = 128
        Width = 89
        Height = 17
        Caption = 'Clear Data'
        TabOrder = 17
        OnClick = Button207Click
      end
      object Button208: TButton
        Left = 712
        Top = 128
        Width = 89
        Height = 17
        Caption = 'Fix tracklists'
        TabOrder = 18
        OnClick = Button208Click
      end
      object Button209: TButton
        Left = 616
        Top = 104
        Width = 89
        Height = 17
        Caption = 'Clone template'
        TabOrder = 19
        OnClick = Button209Click
      end
      object Button224: TButton
        Left = 616
        Top = 80
        Width = 89
        Height = 17
        Caption = 'Init new fields'
        TabOrder = 20
        OnClick = Button224Click
      end
    end
    object TabSheet18: TTabSheet
      Caption = 'Hardware && Software'
      ImageIndex = 11
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object PageControl4: TPageControl
        Left = 0
        Top = 0
        Width = 817
        Height = 657
        ActivePage = TabSheet20
        TabOrder = 0
        object TabSheet19: TTabSheet
          Caption = 'Software'
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label210: TLabel
            Left = 8
            Top = 16
            Width = 65
            Height = 14
            Caption = 'Software list:'
          end
          object softwarelist: TListBox
            Left = 8
            Top = 32
            Width = 257
            Height = 417
            ItemHeight = 14
            TabOrder = 0
            OnClick = softwarelistClick
          end
          object Button146: TButton
            Left = 8
            Top = 456
            Width = 57
            Height = 17
            Caption = 'Add'
            TabOrder = 1
            OnClick = Button146Click
          end
          object Button147: TButton
            Left = 72
            Top = 456
            Width = 57
            Height = 17
            Caption = 'Delete'
            TabOrder = 2
            OnClick = Button117Click
          end
          object GroupBox13: TGroupBox
            Left = 272
            Top = 16
            Width = 529
            Height = 465
            Caption = 'Software Data'
            TabOrder = 3
            object Label217: TLabel
              Left = 16
              Top = 32
              Width = 68
              Height = 14
              Caption = 'Manufacturer:'
            end
            object Label218: TLabel
              Left = 16
              Top = 64
              Width = 72
              Height = 14
              Caption = 'Program name:'
            end
            object Label219: TLabel
              Left = 16
              Top = 96
              Width = 47
              Height = 14
              Caption = 'Category:'
            end
            object Label220: TLabel
              Left = 16
              Top = 128
              Width = 27
              Height = 14
              Caption = 'Price:'
            end
            object Label221: TLabel
              Left = 216
              Top = 128
              Width = 39
              Height = 14
              Caption = 'Platform'
            end
            object Label224: TLabel
              Left = 16
              Top = 160
              Width = 67
              Height = 14
              Caption = 'Release year:'
            end
            object Label225: TLabel
              Left = 216
              Top = 160
              Width = 78
              Height = 14
              Caption = 'Disk space (kb):'
            end
            object SoftwareManufact: TComboBox
              Left = 136
              Top = 24
              Width = 297
              Height = 22
              TabOrder = 0
              OnClick = SoftwareManufactClick
            end
            object ProgramName: TEdit
              Left = 136
              Top = 56
              Width = 233
              Height = 22
              TabOrder = 1
              OnKeyUp = ProgramNameKeyUp
            end
            object SWCategory: TComboBox
              Left = 136
              Top = 88
              Width = 369
              Height = 22
              TabOrder = 2
              OnClick = SWCategoryClick
            end
            object swprice: TEdit
              Left = 136
              Top = 120
              Width = 65
              Height = 22
              TabOrder = 3
              OnKeyUp = swpriceKeyUp
            end
            object swplatform: TComboBox
              Left = 264
              Top = 120
              Width = 105
              Height = 22
              TabOrder = 4
              OnClick = swplatformClick
              Items.Strings = (
                'win32'
                'win64'
                'linux')
            end
            object swmulticpu: TCheckBox
              Left = 376
              Top = 128
              Width = 145
              Height = 17
              Caption = 'Supports multiprocessing'
              TabOrder = 5
              OnClick = swmulticpuClick
            end
            object PageControl7: TPageControl
              Left = 8
              Top = 248
              Width = 513
              Height = 209
              ActivePage = TabSheet36
              TabOrder = 6
              object TabSheet35: TTabSheet
                Caption = 'Software Flags'
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object flag_sequencersw: TCheckBox
                  Left = 8
                  Top = 8
                  Width = 241
                  Height = 17
                  Caption = 'Sequencer'
                  TabOrder = 0
                  OnClick = flag_sequencerswClick
                end
                object flag_os: TCheckBox
                  Left = 8
                  Top = 32
                  Width = 241
                  Height = 17
                  Caption = 'Operating System'
                  TabOrder = 1
                  OnClick = flag_osClick
                end
                object flag_waveeditor: TCheckBox
                  Left = 8
                  Top = 56
                  Width = 241
                  Height = 17
                  Caption = 'Wave Editor'
                  TabOrder = 2
                  OnClick = flag_waveeditorClick
                end
                object flag_tracker: TCheckBox
                  Left = 8
                  Top = 80
                  Width = 241
                  Height = 17
                  Caption = 'Tracker'
                  TabOrder = 3
                  OnClick = flag_trackerClick
                end
                object flag_modulartracker: TCheckBox
                  Left = 8
                  Top = 104
                  Width = 241
                  Height = 17
                  Caption = 'Modular Tracker'
                  TabOrder = 4
                  OnClick = flag_modulartrackerClick
                end
                object flag_vsteffect: TCheckBox
                  Left = 8
                  Top = 128
                  Width = 241
                  Height = 17
                  Caption = 'VST Effect'
                  TabOrder = 5
                  OnClick = flag_vsteffectClick
                end
                object flag_vstinstrument: TCheckBox
                  Left = 8
                  Top = 152
                  Width = 241
                  Height = 17
                  Caption = 'VST Instrument'
                  TabOrder = 6
                  OnClick = flag_vstinstrumentClick
                end
              end
              object TabSheet36: TTabSheet
                Caption = 'Diary action text'
                ImageIndex = 1
                object Label222: TLabel
                  Left = 8
                  Top = 6
                  Width = 141
                  Height = 14
                  Caption = 'Purchase diary TextDB entry:'
                end
                object Label223: TLabel
                  Left = 8
                  Top = 56
                  Width = 43
                  Height = 14
                  Caption = 'Preview:'
                end
                object swdiaryprev: TLabel
                  Left = 8
                  Top = 72
                  Width = 489
                  Height = 113
                  AutoSize = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = []
                  ParentFont = False
                  WordWrap = True
                end
                object swdiarylist: TComboBox
                  Left = 8
                  Top = 22
                  Width = 489
                  Height = 22
                  TabOrder = 0
                  OnClick = swdiarylistClick
                end
              end
              object TabSheet37: TTabSheet
                Caption = 'Product Description'
                ImageIndex = 2
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object swdescription: TMemo
                  Left = 0
                  Top = 3
                  Width = 505
                  Height = 198
                  TabOrder = 0
                  OnKeyUp = swdescriptionKeyUp
                end
              end
            end
            object releaseyear: TEdit
              Left = 136
              Top = 152
              Width = 65
              Height = 22
              TabOrder = 7
              OnKeyUp = releaseyearKeyUp
            end
            object swdiskspace: TEdit
              Left = 296
              Top = 152
              Width = 161
              Height = 22
              TabOrder = 8
              OnKeyUp = swdiskspaceKeyUp
            end
          end
        end
        object TabSheet20: TTabSheet
          Caption = 'Hardware Equipment'
          ImageIndex = 1
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label128: TLabel
            Left = 9
            Top = 52
            Width = 72
            Height = 14
            Caption = 'Equipment List:'
          end
          object Label372: TLabel
            Left = 8
            Top = 3
            Width = 71
            Height = 14
            Caption = 'Category filter:'
          end
          object hwlist: TListBox
            Left = 9
            Top = 72
            Width = 257
            Height = 497
            ItemHeight = 14
            Sorted = True
            TabOrder = 0
            OnClick = hwlistClick
          end
          object Button116: TButton
            Left = 9
            Top = 584
            Width = 57
            Height = 17
            Caption = 'Add'
            TabOrder = 1
            OnClick = Button116Click
          end
          object Button117: TButton
            Left = 72
            Top = 584
            Width = 57
            Height = 17
            Caption = 'Delete'
            TabOrder = 2
            OnClick = Button117Click
          end
          object GroupBox11: TGroupBox
            Left = 272
            Top = 8
            Width = 529
            Height = 609
            Caption = 'Equipment data:'
            TabOrder = 3
            object Label129: TLabel
              Left = 16
              Top = 32
              Width = 68
              Height = 14
              Caption = 'Manufacturer:'
            end
            object Label130: TLabel
              Left = 16
              Top = 64
              Width = 60
              Height = 14
              Caption = 'Model name:'
            end
            object Label131: TLabel
              Left = 16
              Top = 128
              Width = 57
              Height = 14
              Caption = 'Basic price:'
            end
            object Label134: TLabel
              Left = 16
              Top = 160
              Width = 109
              Height = 14
              Caption = 'Manufacturing started:'
            end
            object Label135: TLabel
              Left = 16
              Top = 192
              Width = 114
              Height = 14
              Caption = 'Manufacturing stopped:'
            end
            object Label138: TLabel
              Left = 16
              Top = 96
              Width = 47
              Height = 14
              Caption = 'Category:'
            end
            object hwmanufacturer: TComboBox
              Left = 136
              Top = 24
              Width = 297
              Height = 22
              Sorted = True
              TabOrder = 0
              OnClick = hwmanufacturerClick
            end
            object hwmodelname: TEdit
              Left = 136
              Top = 56
              Width = 233
              Height = 22
              TabOrder = 1
              OnKeyUp = hwmodelnameKeyUp
            end
            object hwbaseprice: TEdit
              Left = 136
              Top = 120
              Width = 81
              Height = 22
              TabOrder = 2
              OnKeyUp = hwbasepriceKeyUp
            end
            object pricedynamic: TCheckBox
              Left = 360
              Top = 112
              Width = 137
              Height = 17
              Caption = 'Dynamic price changes'
              TabOrder = 3
              OnClick = pricedynamicClick
            end
            object manufacturstart: TEdit
              Left = 136
              Top = 152
              Width = 81
              Height = 22
              TabOrder = 4
              OnKeyUp = manufacturstartKeyUp
            end
            object dynpricegrp: TGroupBox
              Left = 256
              Top = 128
              Width = 257
              Height = 121
              Caption = 'Price Dynamics'
              TabOrder = 5
              Visible = False
              object Label132: TLabel
                Left = 168
                Top = 19
                Width = 26
                Height = 14
                Caption = 'Year:'
              end
              object Label133: TLabel
                Left = 168
                Top = 59
                Width = 27
                Height = 14
                Caption = 'Price:'
              end
              object pricechangelist: TListBox
                Left = 8
                Top = 16
                Width = 121
                Height = 97
                ItemHeight = 14
                TabOrder = 0
                OnClick = pricechangelistClick
              end
              object Button118: TButton
                Left = 136
                Top = 24
                Width = 17
                Height = 17
                Caption = '+'
                TabOrder = 1
                OnClick = Button118Click
              end
              object Button119: TButton
                Left = 136
                Top = 48
                Width = 17
                Height = 17
                Caption = '-'
                TabOrder = 2
                OnClick = Button119Click
              end
              object pricevalue: TEdit
                Left = 168
                Top = 75
                Width = 65
                Height = 22
                TabOrder = 3
                OnKeyUp = pricevalueKeyUp
              end
              object priceyear: TEdit
                Left = 168
                Top = 35
                Width = 65
                Height = 22
                TabOrder = 4
                OnKeyUp = priceyearKeyUp
              end
            end
            object manufacturend: TEdit
              Left = 136
              Top = 184
              Width = 81
              Height = 22
              TabOrder = 6
              OnKeyUp = manufacturendKeyUp
            end
            object hwcategory: TComboBox
              Left = 136
              Top = 88
              Width = 369
              Height = 22
              TabOrder = 7
              OnClick = hwcategoryClick
            end
            object PageControl6: TPageControl
              Left = 8
              Top = 264
              Width = 513
              Height = 337
              ActivePage = memorydata
              TabOrder = 8
              object eqdescription: TTabSheet
                Caption = 'Equipment Description'
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object hwdesc: TMemo
                  Left = 0
                  Top = 3
                  Width = 497
                  Height = 262
                  TabOrder = 0
                  OnKeyUp = hwdescKeyUp
                end
                object Button245: TButton
                  Left = 3
                  Top = 271
                  Width = 150
                  Height = 25
                  Caption = 'Generate text with Ollama'
                  TabOrder = 1
                  OnClick = Button245Click
                end
              end
              object TabSheet31: TTabSheet
                Caption = 'Diary Action Data'
                ImageIndex = 1
                object Label137: TLabel
                  Left = 8
                  Top = 6
                  Width = 141
                  Height = 14
                  Caption = 'Purchase diary TextDB entry:'
                end
                object Label141: TLabel
                  Left = 8
                  Top = 56
                  Width = 43
                  Height = 14
                  Caption = 'Preview:'
                end
                object txtprev: TLabel
                  Left = 8
                  Top = 72
                  Width = 473
                  Height = 209
                  AutoSize = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = []
                  ParentFont = False
                  WordWrap = True
                end
                object diaryactionchoose: TComboBox
                  Left = 8
                  Top = 22
                  Width = 465
                  Height = 22
                  TabOrder = 0
                  OnClick = diaryactionchooseClick
                end
              end
              object TabSheet32: TTabSheet
                Caption = 'Equipment Flags Page 1'
                ImageIndex = 2
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object flag_synth: TCheckBox
                  Left = 8
                  Top = 16
                  Width = 97
                  Height = 17
                  Caption = 'Synth'
                  TabOrder = 0
                  OnClick = flag_synthClick
                end
                object flag_effect: TCheckBox
                  Left = 8
                  Top = 40
                  Width = 97
                  Height = 17
                  Caption = 'Effect'
                  TabOrder = 1
                  OnClick = flag_effectClick
                end
                object flag_computer: TCheckBox
                  Left = 8
                  Top = 64
                  Width = 105
                  Height = 17
                  Caption = 'Computer'
                  TabOrder = 2
                  OnClick = flag_computerClick
                end
                object flag_sequencer: TCheckBox
                  Left = 8
                  Top = 88
                  Width = 97
                  Height = 17
                  Caption = 'Sequencer'
                  TabOrder = 3
                  OnClick = flag_sequencerClick
                end
                object flag_workstation: TCheckBox
                  Left = 8
                  Top = 112
                  Width = 145
                  Height = 17
                  Caption = 'Workstation'
                  TabOrder = 4
                  OnClick = flag_workstationClick
                end
                object synthesisflags: TGroupBox
                  Left = 336
                  Top = 8
                  Width = 145
                  Height = 145
                  Caption = 'Synthesis Flags'
                  TabOrder = 5
                  object synthesis_analog: TRadioButton
                    Left = 8
                    Top = 48
                    Width = 105
                    Height = 17
                    Caption = 'Analog synthesis'
                    TabOrder = 0
                    OnClick = synthesis_analogClick
                  end
                  object synthesis_digital: TRadioButton
                    Left = 8
                    Top = 72
                    Width = 105
                    Height = 17
                    Caption = 'Digital synthesis'
                    TabOrder = 1
                    OnClick = synthesis_digitalClick
                  end
                  object synthesis_hybrid: TRadioButton
                    Left = 8
                    Top = 96
                    Width = 105
                    Height = 17
                    Caption = 'Hybrid Synthesis'
                    TabOrder = 2
                    OnClick = synthesis_hybridClick
                  end
                  object synthesis_none: TRadioButton
                    Left = 8
                    Top = 24
                    Width = 129
                    Height = 17
                    Caption = 'None'
                    TabOrder = 3
                    OnClick = synthesis_noneClick
                  end
                  object synthesis_virtual: TRadioButton
                    Left = 8
                    Top = 120
                    Width = 105
                    Height = 17
                    Caption = 'Virtual Synthesis'
                    TabOrder = 4
                    OnClick = synthesis_virtualClick
                  end
                end
                object flag_drummachine: TCheckBox
                  Left = 112
                  Top = 16
                  Width = 105
                  Height = 17
                  Caption = 'Drum Machine'
                  TabOrder = 6
                  OnClick = flag_drummachineClick
                end
                object flag_sampler: TCheckBox
                  Left = 112
                  Top = 40
                  Width = 105
                  Height = 17
                  Caption = 'Sampler'
                  TabOrder = 7
                  OnClick = flag_samplerClick
                end
                object flag_midictrl: TCheckBox
                  Left = 112
                  Top = 64
                  Width = 105
                  Height = 17
                  Caption = 'Midi controller'
                  TabOrder = 8
                  OnClick = flag_midictrlClick
                end
                object flag_midicable: TCheckBox
                  Left = 112
                  Top = 88
                  Width = 105
                  Height = 17
                  Caption = 'Midi cable'
                  TabOrder = 9
                  OnClick = flag_midicableClick
                end
                object flag_pcisoundcard: TCheckBox
                  Left = 112
                  Top = 112
                  Width = 105
                  Height = 17
                  Caption = 'PCI Sound Card'
                  TabOrder = 10
                  OnClick = flag_pcisoundcardClick
                end
                object flag_usbsoundcard: TCheckBox
                  Left = 224
                  Top = 16
                  Width = 105
                  Height = 17
                  Caption = 'USB Soundcard'
                  TabOrder = 11
                  OnClick = flag_usbsoundcardClick
                end
                object flag_harddrive: TCheckBox
                  Left = 224
                  Top = 40
                  Width = 97
                  Height = 17
                  Caption = 'Hard Drive'
                  TabOrder = 12
                  OnClick = flag_harddriveClick
                end
                object flag_processor: TCheckBox
                  Left = 224
                  Top = 64
                  Width = 105
                  Height = 17
                  Caption = 'Processor'
                  TabOrder = 13
                  OnClick = flag_processorClick
                end
                object flag_memorymodule: TCheckBox
                  Left = 224
                  Top = 88
                  Width = 105
                  Height = 17
                  Caption = 'Memory Module'
                  TabOrder = 14
                  OnClick = flag_memorymoduleClick
                end
                object flag_haskeyboard: TCheckBox
                  Left = 224
                  Top = 112
                  Width = 97
                  Height = 17
                  Caption = 'Has Keyboard'
                  TabOrder = 15
                  OnClick = flag_haskeyboardClick
                end
              end
              object TabSheet33: TTabSheet
                Caption = 'Equipment Flags Page 2'
                ImageIndex = 5
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object flag_djcontrollermidi: TCheckBox
                  Left = 8
                  Top = 16
                  Width = 145
                  Height = 17
                  Caption = 'DJ Midi Controller'
                  TabOrder = 0
                  OnClick = flag_djcontrollermidiClick
                end
                object flag_vinylturntable: TCheckBox
                  Left = 8
                  Top = 40
                  Width = 145
                  Height = 17
                  Caption = 'Vinyl Turntable system'
                  TabOrder = 1
                  OnClick = flag_vinylturntableClick
                end
                object flag_cdturntable: TCheckBox
                  Left = 8
                  Top = 64
                  Width = 145
                  Height = 17
                  Caption = 'CD Turntable system'
                  TabOrder = 2
                  OnClick = flag_cdturntableClick
                end
                object flag_digitalturntable: TCheckBox
                  Left = 8
                  Top = 88
                  Width = 145
                  Height = 17
                  Caption = 'Digital Turntable system'
                  TabOrder = 3
                  OnClick = flag_digitalturntableClick
                end
                object flag_powersupply: TCheckBox
                  Left = 8
                  Top = 112
                  Width = 145
                  Height = 17
                  Caption = 'Power supply'
                  TabOrder = 4
                  OnClick = flag_powersupplyClick
                end
                object flag_audiocable: TCheckBox
                  Left = 8
                  Top = 136
                  Width = 145
                  Height = 17
                  Caption = 'Stereo audio cable'
                  TabOrder = 5
                  OnClick = flag_audiocableClick
                end
                object flag_xlraudio: TCheckBox
                  Left = 152
                  Top = 16
                  Width = 153
                  Height = 17
                  Caption = 'XLR Audio Cable'
                  TabOrder = 6
                  OnClick = flag_xlraudioClick
                end
                object flag_mixer: TCheckBox
                  Left = 152
                  Top = 40
                  Width = 153
                  Height = 17
                  Caption = 'Mixing desk'
                  TabOrder = 7
                  OnClick = flag_mixerClick
                end
                object flag_videocard: TCheckBox
                  Left = 152
                  Top = 112
                  Width = 153
                  Height = 17
                  Caption = 'Display Card'
                  TabOrder = 8
                  OnClick = flag_videocardClick
                end
                object flag_speakers: TCheckBox
                  Left = 152
                  Top = 88
                  Width = 153
                  Height = 17
                  Caption = 'Speaker / Monitor'
                  TabOrder = 9
                  OnClick = flag_speakersClick
                end
                object flag_microphone: TCheckBox
                  Left = 152
                  Top = 64
                  Width = 145
                  Height = 17
                  Caption = 'Microphone'
                  TabOrder = 10
                  OnClick = flag_microphoneClick
                end
              end
              object inputspage: TTabSheet
                Caption = 'Inputs/Outputs'
                ImageIndex = 3
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label136: TLabel
                  Left = 8
                  Top = 8
                  Width = 46
                  Height = 14
                  Caption = 'Input List:'
                end
                object Label142: TLabel
                  Left = 232
                  Top = 8
                  Width = 70
                  Height = 14
                  Caption = 'Interface type:'
                end
                object Label143: TLabel
                  Left = 232
                  Top = 48
                  Width = 45
                  Height = 14
                  Caption = 'Direction:'
                end
                object Label144: TLabel
                  Left = 232
                  Top = 88
                  Width = 55
                  Height = 14
                  Caption = 'Input name:'
                end
                object Label148: TLabel
                  Left = 232
                  Top = 128
                  Width = 38
                  Height = 14
                  Caption = 'Input ID:'
                end
                object connectors: TListBox
                  Left = 8
                  Top = 24
                  Width = 209
                  Height = 121
                  ItemHeight = 14
                  TabOrder = 0
                  OnClick = connectorsClick
                end
                object directiontype: TComboBox
                  Left = 232
                  Top = 64
                  Width = 193
                  Height = 22
                  TabOrder = 1
                  OnClick = directiontypeClick
                  Items.Strings = (
                    'In'
                    'Out'
                    'Thru')
                end
                object interfacetype: TComboBox
                  Left = 232
                  Top = 24
                  Width = 193
                  Height = 22
                  TabOrder = 2
                  OnClick = interfacetypeClick
                  Items.Strings = (
                    'USB'
                    'Midi'
                    'AC Power'
                    'Audio'
                    'RCA Audio'
                    'XLR'
                    'FireWire'
                    'S/PDIF'
                    'IDE'
                    'SATA'
                    'SATAII'
                    'AGP'
                    'PCI-E'
                    'PCI'
                    'Socket 462'
                    'Socket 775'
                    'Socket 939'
                    'Socket 940'
                    'Socket AM2'
                    'Socket AM2+'
                    'Socket A'
                    'Ethernet'
                    'PS/2'
                    'DIMM SDRAM'
                    'DIMM DDR'
                    'DIMM DDR2'
                    'DIMM DDR3'
                    'Korg PCM Sound Expansion'
                    'Roland PCM Sound Expansion'
                    'Kurzweil PCM Sound Expansion'
                    'PCM Card Connector')
                end
                object Button122: TButton
                  Left = 8
                  Top = 152
                  Width = 65
                  Height = 17
                  Caption = 'Add'
                  TabOrder = 3
                  OnClick = Button122Click
                end
                object Button123: TButton
                  Left = 80
                  Top = 152
                  Width = 73
                  Height = 17
                  Caption = 'Delete'
                  TabOrder = 4
                  OnClick = Button123Click
                end
                object input_name: TEdit
                  Left = 232
                  Top = 104
                  Width = 193
                  Height = 22
                  TabOrder = 5
                  OnKeyUp = input_nameKeyUp
                end
                object inputid: TEdit
                  Left = 232
                  Top = 144
                  Width = 145
                  Height = 22
                  TabOrder = 6
                  OnKeyUp = inputidKeyUp
                end
                object Button187: TButton
                  Left = 432
                  Top = 8
                  Width = 65
                  Height = 17
                  Caption = 'Run script'
                  TabOrder = 7
                  OnClick = Button187Click
                end
              end
              object attachedhardware: TTabSheet
                Caption = 'Hardware Attached'
                ImageIndex = 4
                object Label145: TLabel
                  Left = 8
                  Top = 8
                  Width = 78
                  Height = 14
                  Caption = 'Attachment List:'
                end
                object Label146: TLabel
                  Left = 288
                  Top = 8
                  Width = 40
                  Height = 14
                  Caption = 'Product:'
                end
                object Label147: TLabel
                  Left = 288
                  Top = 56
                  Width = 122
                  Height = 14
                  Caption = 'Attached to IOConnector:'
                end
                object attachmentlist: TListBox
                  Left = 8
                  Top = 24
                  Width = 265
                  Height = 121
                  ItemHeight = 14
                  TabOrder = 0
                  OnClick = attachmentlistClick
                end
                object productlist: TComboBox
                  Left = 288
                  Top = 24
                  Width = 209
                  Height = 22
                  TabOrder = 1
                  OnClick = productlistClick
                end
                object IOConnectorList: TComboBox
                  Left = 288
                  Top = 72
                  Width = 209
                  Height = 22
                  TabOrder = 2
                  OnClick = IOConnectorListClick
                end
                object Button124: TButton
                  Left = 8
                  Top = 152
                  Width = 73
                  Height = 17
                  Caption = 'Add'
                  TabOrder = 3
                  OnClick = Button124Click
                end
                object Button125: TButton
                  Left = 88
                  Top = 152
                  Width = 73
                  Height = 17
                  Caption = 'Delete'
                  TabOrder = 4
                  OnClick = Button125Click
                end
              end
              object synthdata: TTabSheet
                Caption = 'Synthesizer Data'
                ImageIndex = 6
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label149: TLabel
                  Left = 8
                  Top = 8
                  Width = 54
                  Height = 14
                  Caption = 'Oscillators:'
                end
                object Label150: TLabel
                  Left = 272
                  Top = 8
                  Width = 32
                  Height = 14
                  Caption = 'Filters:'
                end
                object Label151: TLabel
                  Left = 152
                  Top = 8
                  Width = 30
                  Height = 14
                  Caption = 'Name:'
                end
                object Label152: TLabel
                  Left = 152
                  Top = 48
                  Width = 26
                  Height = 14
                  Caption = 'Type:'
                end
                object Label153: TLabel
                  Left = 152
                  Top = 88
                  Width = 31
                  Height = 14
                  Caption = 'Count:'
                end
                object Label154: TLabel
                  Left = 392
                  Top = 8
                  Width = 36
                  Height = 14
                  Caption = 'db / oct'
                end
                object Label155: TLabel
                  Left = 392
                  Top = 48
                  Width = 48
                  Height = 14
                  Caption = 'filter type:'
                end
                object Label156: TLabel
                  Left = 152
                  Top = 136
                  Width = 96
                  Height = 14
                  Caption = 'Polyphony (voices):'
                end
                object Label264: TLabel
                  Left = 264
                  Top = 136
                  Width = 73
                  Height = 14
                  Caption = 'OSC per voice:'
                end
                object Label265: TLabel
                  Left = 352
                  Top = 136
                  Width = 73
                  Height = 14
                  Caption = 'SubOscillators:'
                end
                object oscList: TListBox
                  Left = 8
                  Top = 24
                  Width = 137
                  Height = 97
                  ItemHeight = 14
                  TabOrder = 0
                  OnClick = oscListClick
                end
                object Button126: TButton
                  Left = 8
                  Top = 128
                  Width = 49
                  Height = 17
                  Caption = 'add'
                  TabOrder = 1
                  OnClick = Button126Click
                end
                object Button127: TButton
                  Left = 64
                  Top = 128
                  Width = 49
                  Height = 17
                  Caption = 'delete'
                  TabOrder = 2
                  OnClick = Button127Click
                end
                object filterlist: TListBox
                  Left = 272
                  Top = 24
                  Width = 113
                  Height = 73
                  ItemHeight = 14
                  TabOrder = 3
                  OnClick = filterlistClick
                end
                object Button128: TButton
                  Left = 272
                  Top = 96
                  Width = 57
                  Height = 17
                  Caption = 'add'
                  TabOrder = 4
                  OnClick = Button128Click
                end
                object Button129: TButton
                  Left = 328
                  Top = 96
                  Width = 49
                  Height = 17
                  Caption = 'del'
                  TabOrder = 5
                  OnClick = Button129Click
                end
                object oscname: TEdit
                  Left = 152
                  Top = 24
                  Width = 105
                  Height = 22
                  TabOrder = 6
                  OnKeyUp = oscnameKeyUp
                end
                object osctype: TComboBox
                  Left = 152
                  Top = 64
                  Width = 105
                  Height = 22
                  TabOrder = 7
                  OnClick = osctypeClick
                  Items.Strings = (
                    'analog'
                    'digital'
                    'vector'
                    'FM'
                    'PCM'
                    'wavetable'
                    'multisample'
                    'supersaw'
                    'hypersaw'
                    'phys. mod.')
                end
                object osccnt: TEdit
                  Left = 152
                  Top = 104
                  Width = 81
                  Height = 22
                  TabOrder = 8
                  OnKeyUp = osccntKeyUp
                end
                object filterdb: TComboBox
                  Left = 392
                  Top = 24
                  Width = 89
                  Height = 22
                  TabOrder = 9
                  OnClick = filterdbClick
                  Items.Strings = (
                    '12'
                    '18'
                    '24'
                    '36'
                    '48')
                end
                object filtertype: TComboBox
                  Left = 392
                  Top = 64
                  Width = 89
                  Height = 22
                  TabOrder = 10
                  OnClick = filtertypeClick
                  Items.Strings = (
                    'high pass'
                    'low pass'
                    'band pass'
                    'band reject'
                    'notch'
                    'formant'
                    'peak'
                    'svf'
                    'phaser'
                    'saturation'
                    'waveshaper')
                end
                object polyphony: TEdit
                  Left = 152
                  Top = 152
                  Width = 89
                  Height = 22
                  TabOrder = 11
                  OnKeyUp = polyphonyKeyUp
                end
                object flagmonophonic: TCheckBox
                  Left = 56
                  Top = 160
                  Width = 81
                  Height = 17
                  Caption = 'Monophonic'
                  TabOrder = 12
                  OnClick = flagmonophonicClick
                end
                object oscpervoice: TEdit
                  Left = 264
                  Top = 152
                  Width = 49
                  Height = 22
                  TabOrder = 13
                  OnKeyUp = oscpervoiceKeyUp
                end
                object subosc: TEdit
                  Left = 352
                  Top = 152
                  Width = 65
                  Height = 22
                  TabOrder = 14
                  OnKeyUp = suboscKeyUp
                end
              end
              object synthdata2: TTabSheet
                Caption = 'Synthesizer Data 2'
                ImageIndex = 15
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label257: TLabel
                  Left = 72
                  Top = 40
                  Width = 46
                  Height = 14
                  Caption = 'Size (kb):'
                end
                object Label260: TLabel
                  Left = 256
                  Top = 16
                  Width = 82
                  Height = 14
                  Caption = 'Number of LFOs:'
                end
                object Label263: TLabel
                  Left = 272
                  Top = 40
                  Width = 59
                  Height = 14
                  Caption = 'Multi-timbral:'
                end
                object ROMSize: TEdit
                  Left = 120
                  Top = 32
                  Width = 73
                  Height = 22
                  TabOrder = 0
                  OnKeyUp = ROMSizeKeyUp
                end
                object keybdata: TGroupBox
                  Left = 16
                  Top = 56
                  Width = 225
                  Height = 121
                  Caption = 'Keyboard type'
                  TabOrder = 1
                  object Label259: TLabel
                    Left = 96
                    Top = 32
                    Width = 23
                    Height = 14
                    Caption = 'keys'
                  end
                  object keyscount: TEdit
                    Left = 16
                    Top = 24
                    Width = 73
                    Height = 22
                    TabOrder = 0
                    OnKeyUp = keyscountKeyUp
                  end
                  object keystype: TComboBox
                    Left = 136
                    Top = 24
                    Width = 81
                    Height = 22
                    TabOrder = 1
                    OnClick = keystypeClick
                    Items.Strings = (
                      'weighted'
                      'semi-weighted')
                  end
                  object velosens: TCheckBox
                    Left = 16
                    Top = 56
                    Width = 129
                    Height = 17
                    Caption = 'Velocity sensitive'
                    TabOrder = 2
                    OnClick = velosensClick
                  end
                  object aftertouch: TCheckBox
                    Left = 16
                    Top = 72
                    Width = 145
                    Height = 17
                    Caption = 'Aftertouch'
                    TabOrder = 3
                    OnClick = aftertouchClick
                  end
                end
                object usessamples: TCheckBox
                  Left = 16
                  Top = 8
                  Width = 201
                  Height = 17
                  Caption = 'Synth uses sampled waveforms'
                  TabOrder = 2
                  OnClick = usessamplesClick
                end
                object numLFOs: TEdit
                  Left = 344
                  Top = 8
                  Width = 81
                  Height = 22
                  TabOrder = 3
                  OnKeyUp = numLFOsKeyUp
                end
                object GroupBox17: TGroupBox
                  Left = 248
                  Top = 56
                  Width = 249
                  Height = 121
                  Caption = 'Preset Memory'
                  TabOrder = 4
                  object Label261: TLabel
                    Left = 8
                    Top = 96
                    Width = 60
                    Height = 14
                    Caption = 'Preset slots:'
                  end
                  object Label262: TLabel
                    Left = 128
                    Top = 96
                    Width = 26
                    Height = 14
                    Caption = 'Type:'
                  end
                  object presetmems: TListBox
                    Left = 8
                    Top = 16
                    Width = 185
                    Height = 65
                    ItemHeight = 14
                    TabOrder = 0
                    OnClick = presetmemsClick
                  end
                  object presetslots: TEdit
                    Left = 72
                    Top = 88
                    Width = 41
                    Height = 22
                    TabOrder = 1
                    OnKeyUp = presetslotsKeyUp
                  end
                  object Button179: TButton
                    Left = 200
                    Top = 16
                    Width = 33
                    Height = 25
                    Caption = '+'
                    TabOrder = 2
                    OnClick = Button179Click
                  end
                  object Button180: TButton
                    Left = 200
                    Top = 48
                    Width = 33
                    Height = 25
                    Caption = '-'
                    TabOrder = 3
                    OnClick = Button180Click
                  end
                  object presetstype: TComboBox
                    Left = 168
                    Top = 88
                    Width = 65
                    Height = 22
                    TabOrder = 4
                    OnClick = presetstypeClick
                    Items.Strings = (
                      'user'
                      'ROM'
                      'multi')
                  end
                end
                object multitimbral: TEdit
                  Left = 344
                  Top = 32
                  Width = 81
                  Height = 22
                  TabOrder = 5
                  OnKeyUp = multitimbralKeyUp
                end
              end
              object processordata: TTabSheet
                Caption = 'Processor Data'
                ImageIndex = 7
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label157: TLabel
                  Left = 8
                  Top = 24
                  Width = 65
                  Height = 14
                  Caption = 'Speed (mhz):'
                end
                object Label158: TLabel
                  Left = 8
                  Top = 72
                  Width = 84
                  Height = 14
                  Caption = 'Number of cores:'
                end
                object Label159: TLabel
                  Left = 8
                  Top = 144
                  Width = 82
                  Height = 14
                  Caption = 'L1 Cache (Data):'
                end
                object Label160: TLabel
                  Left = 8
                  Top = 120
                  Width = 85
                  Height = 14
                  BiDiMode = bdRightToLeft
                  Caption = 'L1 Cache (Code):'
                  ParentBiDiMode = False
                end
                object Label161: TLabel
                  Left = 8
                  Top = 168
                  Width = 49
                  Height = 14
                  Caption = 'L2 Cache:'
                end
                object Label162: TLabel
                  Left = 8
                  Top = 216
                  Width = 36
                  Height = 14
                  Caption = 'Socket:'
                end
                object Label163: TLabel
                  Left = 256
                  Top = 8
                  Width = 66
                  Height = 14
                  Caption = 'Technologies:'
                end
                object Label328: TLabel
                  Left = 8
                  Top = 272
                  Width = 177
                  Height = 14
                  Alignment = taRightJustify
                  AutoSize = False
                  Caption = 'Perftest MIPS Result:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label329: TLabel
                  Left = 8
                  Top = 288
                  Width = 177
                  Height = 14
                  Alignment = taRightJustify
                  AutoSize = False
                  Caption = 'Perftest FLOPS Result:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object mipsresult: TLabel
                  Left = 192
                  Top = 272
                  Width = 193
                  Height = 14
                  AutoSize = False
                  Caption = 'Test not run yet'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = []
                  ParentFont = False
                end
                object flopsresult: TLabel
                  Left = 192
                  Top = 288
                  Width = 193
                  Height = 14
                  AutoSize = False
                  Caption = 'Test not run yet'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = []
                  ParentFont = False
                end
                object Label334: TLabel
                  Left = 8
                  Top = 192
                  Width = 49
                  Height = 14
                  Caption = 'L3 Cache:'
                end
                object Label335: TLabel
                  Left = 8
                  Top = 96
                  Width = 93
                  Height = 14
                  Caption = 'Number of threads:'
                end
                object Label368: TLabel
                  Left = 8
                  Top = 48
                  Width = 113
                  Height = 14
                  Caption = 'Max Turbo clock (mhz):'
                end
                object lbl2: TLabel
                  Left = 408
                  Top = 208
                  Width = 45
                  Height = 14
                  Caption = 'Max FPS:'
                end
                object lbl3: TLabel
                  Left = 408
                  Top = 232
                  Width = 45
                  Height = 14
                  Caption = 'Max FPS:'
                end
                object Label370: TLabel
                  Left = 264
                  Top = 208
                  Width = 96
                  Height = 14
                  Caption = 'CPU Test 1 Min FPS:'
                end
                object Label371: TLabel
                  Left = 264
                  Top = 232
                  Width = 96
                  Height = 14
                  Caption = 'CPU Test 2 Min FPS:'
                end
                object cpuspeed: TEdit
                  Left = 120
                  Top = 16
                  Width = 73
                  Height = 22
                  TabOrder = 0
                  OnKeyUp = cpuspeedKeyUp
                end
                object numcores: TEdit
                  Left = 120
                  Top = 64
                  Width = 49
                  Height = 22
                  TabOrder = 1
                  OnKeyUp = numcoresKeyUp
                end
                object l1data: TEdit
                  Left = 120
                  Top = 136
                  Width = 49
                  Height = 22
                  TabOrder = 2
                  OnKeyUp = l1dataKeyUp
                end
                object l1code: TEdit
                  Left = 120
                  Top = 112
                  Width = 49
                  Height = 22
                  TabOrder = 3
                  OnKeyUp = l1codeKeyUp
                end
                object l2cache: TEdit
                  Left = 120
                  Top = 160
                  Width = 49
                  Height = 22
                  TabOrder = 4
                  OnKeyUp = l2cacheKeyUp
                end
                object cpusocket: TComboBox
                  Left = 120
                  Top = 208
                  Width = 129
                  Height = 22
                  Sorted = True
                  TabOrder = 5
                  OnClick = cpusocketClick
                  Items.Strings = (
                    'Socket 1150'
                    'Socket 1151'
                    'Socket 1155'
                    'Socket 1156'
                    'Socket 1200'
                    'Socket 1366'
                    'Socket 1700'
                    'Socket 2011-3'
                    'Socket 370'
                    'Socket 423'
                    'Socket 462'
                    'Socket 478'
                    'Socket 775'
                    'Socket 939'
                    'Socket 940'
                    'Socket A'
                    'Socket AM2'
                    'Socket AM2+'
                    'Socket AM3'
                    'Socket AM3+'
                    'Socket AM4'
                    'Socket CyberTech M100'
                    'Socket Slot 1')
                end
                object cputechlist: TCheckListBox
                  Left = 256
                  Top = 24
                  Width = 241
                  Height = 137
                  Columns = 3
                  ItemHeight = 14
                  Items.Strings = (
                    'SSE'
                    'SSE2'
                    'SSE3'
                    'SSSE3'
                    'SSE4'
                    'SSE4.1'
                    'SSE4.2'
                    'SSE5'
                    'MMX'
                    'MMX+'
                    '3dNow!'
                    '3dNow!+'
                    'NX Bit'
                    'AMD64'
                    'AMDVirtualization'
                    'EIST'
                    'Intel64'
                    'x86-64'
                    'AVX'
                    'AVX2'
                    'FMA3'
                    'FMA4'
                    'AIModule'
                    'HyperCPU'
                    'UltraCPU'
                    'ExtremeCPU'
                    'VoiceGen'
                    'SpeechGen'
                    'PhysModeler'
                    'TimeWarp'
                    'SpeechRecognize'
                    'BMI1'
                    'BMI2'
                    'SHA'
                    'F16C'
                    'FMA3'
                    'EVP'
                    'AMD-V'
                    'SMAP'
                    'SMEP'
                    'SMT'
                    'Precision Boost'
                    'XFR'
                    'Precision Boost 2'
                    'XFR 2')
                  TabOrder = 6
                  OnClick = cputechlistClick
                end
                object Button241: TButton
                  Left = 8
                  Top = 240
                  Width = 105
                  Height = 25
                  Caption = 'Test performance'
                  TabOrder = 7
                  OnClick = Button241Click
                end
                object l3cache: TEdit
                  Left = 120
                  Top = 184
                  Width = 49
                  Height = 22
                  TabOrder = 8
                  OnKeyUp = l3cacheKeyUp
                end
                object numthreads: TEdit
                  Left = 120
                  Top = 88
                  Width = 49
                  Height = 22
                  TabOrder = 9
                  OnKeyUp = numthreadsKeyUp
                end
                object turboclock: TEdit
                  Left = 120
                  Top = 40
                  Width = 73
                  Height = 22
                  TabOrder = 10
                  OnKeyUp = turboclockKeyUp
                end
                object ocability: TCheckBox
                  Left = 256
                  Top = 168
                  Width = 233
                  Height = 17
                  Caption = 'Overclockable'
                  TabOrder = 11
                  OnClick = ocabilityClick
                end
                object cputest1fps: TEdit
                  Left = 456
                  Top = 200
                  Width = 33
                  Height = 22
                  TabOrder = 12
                  OnKeyUp = cputest1fpsKeyUp
                end
                object cputest2fps: TEdit
                  Left = 456
                  Top = 224
                  Width = 33
                  Height = 22
                  TabOrder = 13
                  OnKeyUp = cputest2fpsKeyUp
                end
                object cputest1minfps: TEdit
                  Left = 368
                  Top = 200
                  Width = 33
                  Height = 22
                  TabOrder = 14
                  OnKeyUp = cputest1minfpsKeyUp
                end
                object cputest2minfps: TEdit
                  Left = 368
                  Top = 224
                  Width = 33
                  Height = 22
                  TabOrder = 15
                  OnKeyUp = cputest2minfpsKeyUp
                end
              end
              object hddata: TTabSheet
                Caption = 'Harddrive Data'
                ImageIndex = 8
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label164: TLabel
                  Left = 8
                  Top = 16
                  Width = 68
                  Height = 14
                  Caption = 'Capacity (gb):'
                end
                object Label165: TLabel
                  Left = 8
                  Top = 48
                  Width = 46
                  Height = 14
                  Caption = 'Interface:'
                end
                object Label166: TLabel
                  Left = 8
                  Top = 80
                  Width = 74
                  Height = 14
                  Caption = 'Seek time (ms):'
                end
                object Label167: TLabel
                  Left = 8
                  Top = 112
                  Width = 83
                  Height = 14
                  Caption = 'Cache size (MB):'
                end
                object Label168: TLabel
                  Left = 264
                  Top = 16
                  Width = 24
                  Height = 14
                  Caption = 'RPM:'
                end
                object hdcapacity: TEdit
                  Left = 96
                  Top = 8
                  Width = 81
                  Height = 22
                  TabOrder = 0
                  OnKeyUp = hdcapacityKeyUp
                end
                object hdinterface: TComboBox
                  Left = 96
                  Top = 40
                  Width = 145
                  Height = 22
                  TabOrder = 1
                  OnClick = hdinterfaceClick
                  Items.Strings = (
                    'IDE'
                    'SCSI'
                    'SATA'
                    'SATA2'
                    'SATA3'
                    'USB'
                    'FireWire'
                    'M.2'
                    'NVME')
                end
                object seektime: TEdit
                  Left = 96
                  Top = 72
                  Width = 81
                  Height = 22
                  TabOrder = 2
                  OnKeyUp = seektimeKeyUp
                end
                object cachesize: TComboBox
                  Left = 96
                  Top = 104
                  Width = 137
                  Height = 22
                  TabOrder = 3
                  OnClick = cachesizeClick
                  Items.Strings = (
                    '2'
                    '4'
                    '8'
                    '16'
                    '32'
                    '64'
                    '128')
                end
                object externalflag: TCheckBox
                  Left = 8
                  Top = 144
                  Width = 209
                  Height = 17
                  Caption = 'External drive'
                  TabOrder = 4
                  OnClick = externalflagClick
                end
                object rpmvalue: TComboBox
                  Left = 296
                  Top = 8
                  Width = 161
                  Height = 22
                  TabOrder = 5
                  OnClick = rpmvalueClick
                  Items.Strings = (
                    '5400'
                    '7200'
                    '10000'
                    '16000'
                    '25000'
                    '40000')
                end
                object chk1: TCheckBox
                  Left = 8
                  Top = 168
                  Width = 113
                  Height = 17
                  Caption = 'SSD'
                  TabOrder = 6
                end
              end
              object memorydata: TTabSheet
                Caption = 'Memory Module data'
                ImageIndex = 9
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label169: TLabel
                  Left = 8
                  Top = 16
                  Width = 85
                  Height = 14
                  Caption = 'Module size (mb):'
                end
                object Label170: TLabel
                  Left = 8
                  Top = 48
                  Width = 50
                  Height = 14
                  Caption = 'RAM type:'
                end
                object Label171: TLabel
                  Left = 8
                  Top = 112
                  Width = 67
                  Height = 14
                  Caption = 'CAS Latency:'
                end
                object Label172: TLabel
                  Left = 8
                  Top = 80
                  Width = 65
                  Height = 14
                  Caption = 'Speed (mhz):'
                end
                object memsize: TEdit
                  Left = 96
                  Top = 8
                  Width = 89
                  Height = 22
                  TabOrder = 0
                  OnKeyUp = memsizeKeyUp
                end
                object ramtype: TComboBox
                  Left = 96
                  Top = 40
                  Width = 97
                  Height = 22
                  TabOrder = 1
                  OnClick = ramtypeClick
                  Items.Strings = (
                    'SDRAM'
                    'DDR'
                    'DDR2'
                    'DDR3'
                    'DDR4'
                    'DDR5')
                end
                object memspd: TComboBox
                  Left = 96
                  Top = 72
                  Width = 97
                  Height = 22
                  TabOrder = 2
                  OnClick = memspdClick
                  Items.Strings = (
                    '100'
                    '133'
                    '200'
                    '233'
                    '266'
                    '333'
                    '400'
                    '533'
                    '667'
                    '800'
                    '1000'
                    '1333'
                    '1600'
                    '1866'
                    '2133'
                    '2400'
                    '2666'
                    '3000'
                    '3200'
                    '3600'
                    '4000'
                    '4800'
                    '5200'
                    '6000'
                    '6800')
                end
                object cl: TComboBox
                  Left = 96
                  Top = 104
                  Width = 97
                  Height = 22
                  TabOrder = 3
                  OnClick = clClick
                  Items.Strings = (
                    'CL1'
                    'CL2'
                    'CL3'
                    'CL4'
                    'CL5'
                    'CL6'
                    'CL7')
                end
                object GroupBox12: TGroupBox
                  Left = 208
                  Top = 8
                  Width = 129
                  Height = 145
                  Caption = 'Ram Timings:'
                  TabOrder = 4
                  object Label173: TLabel
                    Left = 8
                    Top = 40
                    Width = 18
                    Height = 14
                    Caption = 'TCl:'
                  end
                  object Label174: TLabel
                    Left = 8
                    Top = 64
                    Width = 25
                    Height = 14
                    Caption = 'Trcd:'
                  end
                  object Label175: TLabel
                    Left = 8
                    Top = 88
                    Width = 19
                    Height = 14
                    Caption = 'Trp:'
                  end
                  object Label176: TLabel
                    Left = 8
                    Top = 112
                    Width = 25
                    Height = 14
                    Caption = 'Tras:'
                  end
                  object tcl: TEdit
                    Left = 40
                    Top = 32
                    Width = 73
                    Height = 22
                    TabOrder = 0
                    OnKeyUp = tclKeyUp
                  end
                  object trcd: TEdit
                    Left = 40
                    Top = 56
                    Width = 73
                    Height = 22
                    TabOrder = 1
                    OnKeyUp = trcdKeyUp
                  end
                  object trp: TEdit
                    Left = 40
                    Top = 80
                    Width = 73
                    Height = 22
                    TabOrder = 2
                    OnKeyUp = trpKeyUp
                  end
                  object tras: TEdit
                    Left = 40
                    Top = 104
                    Width = 73
                    Height = 22
                    TabOrder = 3
                    OnKeyUp = trasKeyUp
                  end
                end
                object eccflag: TCheckBox
                  Left = 96
                  Top = 136
                  Width = 105
                  Height = 25
                  Caption = 'ECC module'
                  TabOrder = 5
                  OnClick = eccflagClick
                end
              end
              object computerdata: TTabSheet
                Caption = 'Computer Data'
                ImageIndex = 10
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label177: TLabel
                  Left = 16
                  Top = 16
                  Width = 89
                  Height = 14
                  Caption = 'Processor Socket:'
                end
                object Label178: TLabel
                  Left = 16
                  Top = 40
                  Width = 65
                  Height = 14
                  Caption = 'Installed CPU:'
                end
                object Label179: TLabel
                  Left = 16
                  Top = 64
                  Width = 88
                  Height = 14
                  Caption = 'Operating system:'
                end
                object Label180: TLabel
                  Left = 16
                  Top = 88
                  Width = 63
                  Height = 14
                  Caption = 'Display card:'
                end
                object Label181: TLabel
                  Left = 16
                  Top = 112
                  Width = 67
                  Height = 14
                  Caption = 'Memory slots:'
                end
                object Label182: TLabel
                  Left = 192
                  Top = 112
                  Width = 65
                  Height = 14
                  Caption = 'Memory type:'
                end
                object Label330: TLabel
                  Left = 16
                  Top = 216
                  Width = 169
                  Height = 14
                  Alignment = taRightJustify
                  AutoSize = False
                  Caption = 'CPU Processing power:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label331: TLabel
                  Left = 16
                  Top = 248
                  Width = 169
                  Height = 14
                  Alignment = taRightJustify
                  AutoSize = False
                  Caption = 'Total hard disk space:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label332: TLabel
                  Left = 16
                  Top = 232
                  Width = 169
                  Height = 14
                  Alignment = taRightJustify
                  AutoSize = False
                  Caption = 'GPU Processing power:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label333: TLabel
                  Left = 16
                  Top = 264
                  Width = 169
                  Height = 14
                  Alignment = taRightJustify
                  AutoSize = False
                  Caption = 'Total memory:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object cpuprocessingpower: TLabel
                  Left = 200
                  Top = 216
                  Width = 169
                  Height = 14
                  AutoSize = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = []
                  ParentFont = False
                end
                object gpuprocessingpower: TLabel
                  Left = 200
                  Top = 232
                  Width = 169
                  Height = 14
                  AutoSize = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = []
                  ParentFont = False
                end
                object totaldiskspace: TLabel
                  Left = 200
                  Top = 248
                  Width = 297
                  Height = 14
                  AutoSize = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = []
                  ParentFont = False
                end
                object totalmemory: TLabel
                  Left = 200
                  Top = 264
                  Width = 297
                  Height = 14
                  AutoSize = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Arial'
                  Font.Style = []
                  ParentFont = False
                end
                object cdatacpusocket: TComboBox
                  Left = 112
                  Top = 8
                  Width = 137
                  Height = 22
                  Sorted = True
                  TabOrder = 0
                  OnClick = cdatacpusocketClick
                  Items.Strings = (
                    ''
                    'Socket 1150'
                    'Socket 1155'
                    'Socket 1156'
                    'Socket 1200'
                    'Socket 1366'
                    'Socket 1700'
                    'Socket 370'
                    'Socket 423'
                    'Socket 462'
                    'Socket 478'
                    'Socket 775'
                    'Socket 939'
                    'Socket 940'
                    'Socket A'
                    'Socket AM2'
                    'Socket AM2+'
                    'Socket AM3'
                    'Socket AM4'
                    'Socket CyberTech M100'
                    'Socket Slot 1')
                end
                object cdatainstalledcpu: TComboBox
                  Left = 112
                  Top = 32
                  Width = 249
                  Height = 22
                  Sorted = True
                  TabOrder = 1
                  OnClick = cdatainstalledcpuClick
                end
                object cdataosplatformfilter: TComboBox
                  Left = 112
                  Top = 56
                  Width = 73
                  Height = 22
                  TabOrder = 2
                  OnChange = cdataosplatformfilterChange
                  OnClick = cdataosplatformfilterClick
                  Items.Strings = (
                    'win32'
                    'win64'
                    'linux')
                end
                object cdataOS: TComboBox
                  Left = 192
                  Top = 56
                  Width = 169
                  Height = 22
                  TabOrder = 3
                  OnClick = cdataOSClick
                end
                object gpumodel: TComboBox
                  Left = 192
                  Top = 80
                  Width = 169
                  Height = 22
                  Sorted = True
                  TabOrder = 4
                  OnClick = gpumodelClick
                end
                object gpuintf: TComboBox
                  Left = 112
                  Top = 80
                  Width = 73
                  Height = 22
                  TabOrder = 5
                  OnClick = gpuintfClick
                  Items.Strings = (
                    'AGP'
                    'PCI-E'
                    'PCI')
                end
                object memslotcnt: TEdit
                  Left = 112
                  Top = 104
                  Width = 73
                  Height = 22
                  TabOrder = 6
                  OnKeyUp = memslotcntKeyUp
                end
                object Button134: TButton
                  Left = 144
                  Top = 168
                  Width = 129
                  Height = 25
                  Caption = 'Edit Memory banks'
                  TabOrder = 7
                  OnClick = Button134Click
                end
                object Button135: TButton
                  Left = 16
                  Top = 168
                  Width = 121
                  Height = 25
                  Caption = 'Edit hard drives'
                  TabOrder = 8
                  OnClick = Button135Click
                end
                object memtype: TComboBox
                  Left = 264
                  Top = 104
                  Width = 97
                  Height = 22
                  TabOrder = 9
                  OnClick = memtypeClick
                  Items.Strings = (
                    'SDRAM'
                    'DDR'
                    'DDR2'
                    'DDR3')
                end
                object creatememslots: TButton
                  Left = 16
                  Top = 136
                  Width = 121
                  Height = 25
                  Caption = 'Create memory slots'
                  Enabled = False
                  TabOrder = 10
                  OnClick = creatememslotsClick
                end
                object Button242: TButton
                  Left = 144
                  Top = 136
                  Width = 129
                  Height = 25
                  Caption = 'Clear memory banks'
                  TabOrder = 11
                  OnClick = Button242Click
                end
                object Button243: TButton
                  Left = 368
                  Top = 8
                  Width = 129
                  Height = 25
                  Caption = 'Generate price'
                  TabOrder = 12
                  OnClick = Button243Click
                end
                object Button244: TButton
                  Left = 368
                  Top = 40
                  Width = 129
                  Height = 25
                  Caption = 'Run Benchmark'
                  TabOrder = 13
                end
              end
              object speakerdata: TTabSheet
                Caption = 'Speaker data'
                ImageIndex = 11
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label183: TLabel
                  Left = 8
                  Top = 16
                  Width = 127
                  Height = 14
                  Caption = 'Frequency response (hz):'
                end
                object Label184: TLabel
                  Left = 216
                  Top = 16
                  Width = 9
                  Height = 14
                  Caption = 'to'
                end
                object Label185: TLabel
                  Left = 8
                  Top = 48
                  Width = 99
                  Height = 14
                  Caption = 'RMS Output (watts):'
                end
                object Label186: TLabel
                  Left = 8
                  Top = 80
                  Width = 67
                  Height = 14
                  Caption = 'Speaker type:'
                end
                object Label187: TLabel
                  Left = 8
                  Top = 112
                  Width = 101
                  Height = 14
                  Caption = 'Number of speakers:'
                end
                object freqlo: TEdit
                  Left = 136
                  Top = 8
                  Width = 73
                  Height = 22
                  TabOrder = 0
                  OnKeyUp = freqloKeyUp
                end
                object freqhi: TEdit
                  Left = 232
                  Top = 8
                  Width = 81
                  Height = 22
                  TabOrder = 1
                  OnKeyUp = freqhiKeyUp
                end
                object rms: TEdit
                  Left = 136
                  Top = 40
                  Width = 81
                  Height = 22
                  TabOrder = 2
                  OnKeyUp = rmsKeyUp
                end
                object speakertype: TComboBox
                  Left = 136
                  Top = 72
                  Width = 185
                  Height = 22
                  TabOrder = 3
                  OnClick = speakertypeClick
                  Items.Strings = (
                    'Active nearfield  monitor'
                    'Passive nearfield monitor'
                    '2.1 Monitoring system'
                    '5.1 Monitoring system'
                    'Subwoofer'
                    'Midfield monitor'
                    'Main monitor')
                end
                object numspeakers: TComboBox
                  Left = 136
                  Top = 104
                  Width = 73
                  Height = 22
                  TabOrder = 4
                  Text = '1.0'
                  OnClick = numspeakersClick
                  Items.Strings = (
                    '1.0'
                    '2.0'
                    '2.1'
                    '3.0'
                    '3.1'
                    '4.0'
                    '4.1'
                    '5.0'
                    '5.1'
                    '6.0'
                    '6.1'
                    '7.0'
                    '7.1')
                end
                object subwooferflag: TCheckBox
                  Left = 136
                  Top = 152
                  Width = 153
                  Height = 17
                  Caption = 'Has subwoofer'
                  TabOrder = 5
                  OnClick = subwooferflagClick
                end
                object surroundflag: TCheckBox
                  Left = 136
                  Top = 136
                  Width = 153
                  Height = 17
                  Caption = 'Surround speaker system'
                  TabOrder = 6
                  OnClick = surroundflagClick
                end
              end
              object displaycarddata: TTabSheet
                Caption = 'Display Card Data'
                ImageIndex = 12
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label188: TLabel
                  Left = 8
                  Top = 16
                  Width = 46
                  Height = 14
                  Caption = 'Interface:'
                end
                object Label189: TLabel
                  Left = 8
                  Top = 40
                  Width = 71
                  Height = 14
                  Caption = 'Graphics Chip:'
                end
                object Label190: TLabel
                  Left = 8
                  Top = 64
                  Width = 111
                  Height = 14
                  Caption = 'Core frequency (MHz):'
                end
                object Label191: TLabel
                  Left = 232
                  Top = 116
                  Width = 95
                  Height = 14
                  Caption = 'Memory bandwidth:'
                end
                object membandwidth: TLabel
                  Left = 376
                  Top = 116
                  Width = 129
                  Height = 14
                  AutoSize = False
                  Caption = '0.0 gb/sec'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label193: TLabel
                  Left = 232
                  Top = 136
                  Width = 59
                  Height = 14
                  Caption = 'Pixel Fillrate:'
                end
                object pixfillrate: TLabel
                  Left = 376
                  Top = 136
                  Width = 169
                  Height = 14
                  AutoSize = False
                  Caption = '0.0 MPixels/sec'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label192: TLabel
                  Left = 8
                  Top = 88
                  Width = 119
                  Height = 14
                  Caption = 'Memory bus freq. (Mhz):'
                end
                object Label194: TLabel
                  Left = 232
                  Top = 156
                  Width = 73
                  Height = 14
                  Caption = 'Texture Fillrate:'
                end
                object texfillrate: TLabel
                  Left = 376
                  Top = 156
                  Width = 169
                  Height = 14
                  AutoSize = False
                  Caption = '0.0 MTexels/sec'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label196: TLabel
                  Left = 8
                  Top = 136
                  Width = 120
                  Height = 14
                  Caption = 'Memory bus width (bits):'
                end
                object Label197: TLabel
                  Left = 232
                  Top = 16
                  Width = 100
                  Height = 14
                  Caption = 'Render Output Units:'
                end
                object Label198: TLabel
                  Left = 232
                  Top = 64
                  Width = 97
                  Height = 14
                  Caption = 'Shader processors:'
                end
                object Label199: TLabel
                  Left = 232
                  Top = 96
                  Width = 33
                  Height = 14
                  Caption = 'DXver:'
                end
                object Label200: TLabel
                  Left = 325
                  Top = 96
                  Width = 55
                  Height = 14
                  Caption = 'ShaderVer:'
                end
                object Label201: TLabel
                  Left = 232
                  Top = 40
                  Width = 108
                  Height = 14
                  Caption = 'Texture mapping units:'
                end
                object Label202: TLabel
                  Left = 8
                  Top = 160
                  Width = 65
                  Height = 14
                  Caption = 'Memory type:'
                end
                object Label204: TLabel
                  Left = 232
                  Top = 176
                  Width = 94
                  Height = 14
                  Caption = 'Shader Operations:'
                end
                object shaderops: TLabel
                  Left = 376
                  Top = 176
                  Width = 153
                  Height = 14
                  AutoSize = False
                  Caption = '0'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label203: TLabel
                  Left = 8
                  Top = 112
                  Width = 120
                  Height = 14
                  Caption = 'Shader/Boost clock freq:'
                end
                object Label369: TLabel
                  Left = 232
                  Top = 196
                  Width = 44
                  Height = 14
                  Caption = 'GFLOPS:'
                end
                object gflops: TLabel
                  Left = 376
                  Top = 196
                  Width = 153
                  Height = 14
                  AutoSize = False
                  Caption = '0'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label374: TLabel
                  Left = 234
                  Top = 216
                  Width = 120
                  Height = 14
                  Caption = 'Effective memory speed:'
                end
                object effectivememspeed: TLabel
                  Left = 376
                  Top = 216
                  Width = 113
                  Height = 14
                  AutoSize = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object vcgpuintf: TComboBox
                  Left = 136
                  Top = 8
                  Width = 57
                  Height = 22
                  TabOrder = 0
                  OnClick = vcgpuintfClick
                  Items.Strings = (
                    'PCI-E'
                    'PCI'
                    'AGP')
                end
                object vcchip: TComboBox
                  Left = 136
                  Top = 32
                  Width = 57
                  Height = 22
                  TabOrder = 1
                  OnClick = vcchipClick
                  Items.Strings = (
                    'NV70'
                    'RV400'
                    'RV500'
                    'R600'
                    'RV600'
                    'RV635'
                    'RV670'
                    'RV700'
                    'RV710'
                    'RV730'
                    'RV740'
                    'RV770'
                    'RV850'
                    'RV870'
                    'G70'
                    'G71'
                    'G72'
                    'G73'
                    'NV40'
                    'NV43'
                    'NV44'
                    'NV45'
                    'C51G'
                    'NV34'
                    'NV35'
                    'NV36'
                    'G80'
                    'G84'
                    'G86'
                    'G92'
                    'G98'
                    'G94'
                    'G96'
                    'G100'
                    'G104'
                    'G106'
                    'GT200'
                    'GT200b'
                    'GT300'
                    'GT400'
                    'XG100'
                    'XG120'
                    'V-FX100'
                    'V-FX500'
                    'V-FX1000'
                    'Antigua XT'
                    'Antigua Pro'
                    'Grenada XT'
                    'Grenada Pro'
                    'Fiji XT'
                    'TU106'
                    'TU104'
                    'TU102'
                    'GA106'
                    'GA104'
                    'GA103'
                    'GA102')
                end
                object corefreq: TEdit
                  Left = 136
                  Top = 56
                  Width = 73
                  Height = 22
                  TabOrder = 2
                  OnKeyUp = corefreqKeyUp
                end
                object membus: TEdit
                  Left = 136
                  Top = 80
                  Width = 73
                  Height = 22
                  TabOrder = 3
                  OnKeyUp = membusKeyUp
                end
                object membuswidth: TComboBox
                  Left = 136
                  Top = 128
                  Width = 81
                  Height = 22
                  TabOrder = 4
                  OnClick = membuswidthClick
                  Items.Strings = (
                    '64'
                    '128'
                    '160'
                    '192'
                    '256'
                    '320'
                    '352'
                    '384'
                    '448'
                    '512'
                    '1024'
                    '1536'
                    '2048'
                    '3072'
                    '4096'
                    '6144'
                    '8192')
                end
                object ROPs: TEdit
                  Left = 344
                  Top = 8
                  Width = 57
                  Height = 22
                  TabOrder = 5
                  OnKeyUp = ROPsKeyUp
                end
                object shaders: TEdit
                  Left = 344
                  Top = 56
                  Width = 57
                  Height = 22
                  TabOrder = 6
                  OnKeyUp = shadersKeyUp
                end
                object dxver: TComboBox
                  Left = 272
                  Top = 88
                  Width = 41
                  Height = 22
                  TabOrder = 7
                  OnClick = dxverClick
                  Items.Strings = (
                    '5'
                    '6'
                    '7'
                    '8'
                    '9'
                    '10'
                    '11'
                    '12')
                end
                object shaderver: TComboBox
                  Left = 384
                  Top = 88
                  Width = 49
                  Height = 22
                  TabOrder = 8
                  OnClick = shaderverClick
                  Items.Strings = (
                    '1.0'
                    '1.2'
                    '2.0'
                    '3.0'
                    '4.0'
                    '4.1'
                    '5.0'
                    '6.0'
                    '6.8')
                end
                object TMUs: TEdit
                  Left = 344
                  Top = 32
                  Width = 57
                  Height = 22
                  TabOrder = 9
                  OnKeyUp = TMUsKeyUp
                end
                object gpumemtype: TComboBox
                  Left = 136
                  Top = 152
                  Width = 81
                  Height = 22
                  TabOrder = 10
                  OnClick = gpumemtypeClick
                  Items.Strings = (
                    'DDR'
                    'DDR2'
                    'GDDR3'
                    'GDDR4'
                    'GDDR5'
                    'GDDR5X'
                    'GDDR6'
                    'GDDR6X'
                    'GDDR7')
                end
                object shaderfreq: TEdit
                  Left = 136
                  Top = 104
                  Width = 73
                  Height = 22
                  TabOrder = 11
                  OnKeyUp = shaderfreqKeyUp
                end
                object Button174: TButton
                  Left = 408
                  Top = 8
                  Width = 97
                  Height = 25
                  Caption = 'Test performance'
                  TabOrder = 12
                  OnClick = Button174Click
                end
                object Button57: TButton
                  Left = 408
                  Top = 40
                  Width = 97
                  Height = 25
                  Caption = 'Fire strike test'
                  TabOrder = 13
                  OnClick = Button57Click
                end
              end
              object TabSheet45: TTabSheet
                Caption = 'Product image'
                ImageIndex = 13
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Bevel4: TBevel
                  Left = 8
                  Top = 8
                  Width = 449
                  Height = 169
                  Shape = bsFrame
                end
                object productimage: TImage
                  Left = 8
                  Top = 8
                  Width = 449
                  Height = 169
                  Proportional = True
                  Stretch = True
                  Transparent = True
                end
                object Button176: TButton
                  Left = 464
                  Top = 16
                  Width = 33
                  Height = 25
                  Caption = 'Load'
                  TabOrder = 0
                  OnClick = Button176Click
                end
                object Button177: TButton
                  Left = 464
                  Top = 48
                  Width = 33
                  Height = 25
                  Caption = 'Clear'
                  TabOrder = 1
                  OnClick = Button177Click
                end
                object Button283: TButton
                  Left = 360
                  Top = 183
                  Width = 97
                  Height = 25
                  Caption = 'Resize to 256'
                  TabOrder = 2
                  OnClick = Button283Click
                end
              end
              object synthpage2: TTabSheet
                Caption = 'Genre Suitability'
                ImageIndex = 14
                object Label256: TLabel
                  Left = 8
                  Top = 8
                  Width = 199
                  Height = 14
                  Caption = 'Main genres this synth can be used with:'
                end
                object genresuited: TCheckListBox
                  Left = 8
                  Top = 24
                  Width = 489
                  Height = 145
                  ItemHeight = 14
                  TabOrder = 0
                  OnClick = genresuitedClick
                end
              end
              object TabSheet49: TTabSheet
                Caption = 'World Event String Data'
                ImageIndex = 16
                object Label271: TLabel
                  Left = 16
                  Top = 16
                  Width = 249
                  Height = 14
                  Caption = 'World event message ID when this item is released:'
                end
                object Label272: TLabel
                  Left = 16
                  Top = 64
                  Width = 375
                  Height = 14
                  Caption = 
                    'World event message ID when this item is discontinued (manufactu' +
                    'ring stops)'
                end
                object releaseworldevent: TComboBox
                  Left = 16
                  Top = 32
                  Width = 257
                  Height = 22
                  TabOrder = 0
                end
                object discontinueworldevent: TComboBox
                  Left = 16
                  Top = 80
                  Width = 257
                  Height = 22
                  TabOrder = 1
                end
                object CheckBox7: TCheckBox
                  Left = 280
                  Top = 32
                  Width = 137
                  Height = 17
                  Caption = 'Enable this override'
                  TabOrder = 2
                end
                object CheckBox8: TCheckBox
                  Left = 280
                  Top = 80
                  Width = 137
                  Height = 17
                  Caption = 'Enable this override'
                  TabOrder = 3
                end
              end
            end
            object hasinputoutput: TCheckBox
              Left = 16
              Top = 216
              Width = 201
              Height = 17
              Caption = 'Has Inputs/Outputs'
              TabOrder = 9
              OnClick = hasinputoutputClick
            end
            object hasattached: TCheckBox
              Left = 16
              Top = 240
              Width = 161
              Height = 17
              Caption = 'Has attached hardware'
              TabOrder = 10
              OnClick = hasattachedClick
            end
            object Button132: TButton
              Left = 448
              Top = 24
              Width = 73
              Height = 25
              Caption = 'ProductPage'
              TabOrder = 11
              OnClick = Button132Click
            end
          end
          object Button131: TButton
            Left = 152
            Top = 584
            Width = 113
            Height = 17
            Caption = 'init subdata'
            TabOrder = 4
            OnClick = Button131Click
          end
          object Button133: TButton
            Left = 152
            Top = 600
            Width = 113
            Height = 17
            Caption = 'Delete all'
            TabOrder = 5
            OnClick = Button133Click
          end
          object Button175: TButton
            Left = 3
            Top = 607
            Width = 126
            Height = 17
            Caption = 'Clone this item'
            TabOrder = 6
            OnClick = Button175Click
          end
          object hwfilter: TComboBox
            Left = 9
            Top = 23
            Width = 257
            Height = 22
            Sorted = True
            TabOrder = 7
            OnClick = hwfilterClick
            Items.Strings = (
              'All'
              'Computer Cases'
              'Computer Packages'
              'Display Cards'
              'DJ Equipment'
              'Hard Disks'
              'Memory'
              'Microphones'
              'Mixers'
              'Processors'
              'Synths')
          end
        end
        object TabSheet21: TTabSheet
          Caption = 'Sound Libraries'
          ImageIndex = 2
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label232: TLabel
            Left = 8
            Top = 16
            Width = 83
            Height = 14
            Caption = 'Sound library list:'
          end
          object soundlibrarylist: TListBox
            Left = 8
            Top = 32
            Width = 257
            Height = 417
            ItemHeight = 14
            TabOrder = 0
            OnClick = soundlibrarylistClick
          end
          object Button159: TButton
            Left = 8
            Top = 456
            Width = 57
            Height = 17
            Caption = 'Add'
            TabOrder = 1
            OnClick = Button159Click
          end
          object Button160: TButton
            Left = 72
            Top = 456
            Width = 57
            Height = 17
            Caption = 'Delete'
            TabOrder = 2
            OnClick = Button160Click
          end
          object GroupBox14: TGroupBox
            Left = 272
            Top = 0
            Width = 529
            Height = 481
            Caption = 'Sound library data:'
            TabOrder = 3
            object Label233: TLabel
              Left = 16
              Top = 24
              Width = 68
              Height = 14
              Caption = 'Manufacturer:'
            end
            object Label234: TLabel
              Left = 16
              Top = 56
              Width = 66
              Height = 14
              Caption = 'Library name:'
            end
            object Label235: TLabel
              Left = 16
              Top = 88
              Width = 47
              Height = 14
              Caption = 'Category:'
            end
            object Label236: TLabel
              Left = 16
              Top = 120
              Width = 27
              Height = 14
              Caption = 'Price:'
            end
            object Label238: TLabel
              Left = 16
              Top = 152
              Width = 67
              Height = 14
              Caption = 'Release year:'
            end
            object Label239: TLabel
              Left = 216
              Top = 152
              Width = 78
              Height = 14
              Caption = 'Disk space (kb):'
            end
            object Label243: TLabel
              Left = 216
              Top = 120
              Width = 36
              Height = 14
              Caption = 'Format:'
            end
            object Label242: TLabel
              Left = 16
              Top = 184
              Width = 54
              Height = 14
              Caption = 'Disc count:'
            end
            object totalsizemb: TLabel
              Left = 232
              Top = 176
              Width = 105
              Height = 14
              AutoSize = False
              Caption = '0 mb'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object libmanufacturer: TComboBox
              Left = 128
              Top = 16
              Width = 297
              Height = 22
              TabOrder = 0
              OnClick = libmanufacturerClick
            end
            object libname: TEdit
              Left = 128
              Top = 48
              Width = 233
              Height = 22
              TabOrder = 1
              OnKeyUp = libnameKeyUp
            end
            object libcategory: TComboBox
              Left = 128
              Top = 80
              Width = 369
              Height = 22
              TabOrder = 2
              OnClick = libcategoryClick
            end
            object libprice: TEdit
              Left = 128
              Top = 112
              Width = 65
              Height = 22
              TabOrder = 3
              OnKeyUp = libpriceKeyUp
            end
            object PageControl8: TPageControl
              Left = 8
              Top = 200
              Width = 513
              Height = 281
              ActivePage = TabSheet41
              TabOrder = 4
              object TabSheet42: TTabSheet
                Caption = 'Content Flags'
                ImageIndex = 3
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object libflags_loops: TCheckBox
                  Left = 8
                  Top = 16
                  Width = 209
                  Height = 17
                  Caption = 'Loops'
                  TabOrder = 0
                  OnClick = libflags_loopsClick
                end
                object libflags_oneshots: TCheckBox
                  Left = 8
                  Top = 40
                  Width = 209
                  Height = 17
                  Caption = 'One shots'
                  TabOrder = 1
                  OnClick = libflags_oneshotsClick
                end
                object libflags_ckits: TCheckBox
                  Left = 8
                  Top = 88
                  Width = 209
                  Height = 17
                  Caption = 'Construction Kits'
                  TabOrder = 2
                end
                object libflags_multisamples: TCheckBox
                  Left = 8
                  Top = 64
                  Width = 209
                  Height = 17
                  Caption = 'Multisamples'
                  TabOrder = 3
                  OnClick = libflags_multisamplesClick
                end
              end
              object TabSheet40: TTabSheet
                Caption = 'Diary action text'
                ImageIndex = 1
                object Label240: TLabel
                  Left = 8
                  Top = 6
                  Width = 141
                  Height = 14
                  Caption = 'Purchase diary TextDB entry:'
                end
                object Label241: TLabel
                  Left = 8
                  Top = 56
                  Width = 43
                  Height = 14
                  Caption = 'Preview:'
                end
                object sldiaryprev: TLabel
                  Left = 8
                  Top = 72
                  Width = 489
                  Height = 153
                  AutoSize = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Verdana'
                  Font.Style = []
                  ParentFont = False
                  WordWrap = True
                end
                object slibaction: TComboBox
                  Left = 8
                  Top = 22
                  Width = 489
                  Height = 22
                  TabOrder = 0
                  OnClick = slibactionClick
                end
              end
              object TabSheet41: TTabSheet
                Caption = 'Product Description'
                ImageIndex = 2
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object samplelibdesc: TMemo
                  Left = 0
                  Top = 3
                  Width = 505
                  Height = 198
                  TabOrder = 0
                  OnKeyUp = samplelibdescKeyUp
                end
                object Button282: TButton
                  Left = 3
                  Top = 207
                  Width = 150
                  Height = 25
                  Caption = 'Generate text with Ollama'
                  TabOrder = 1
                  OnClick = Button282Click
                end
              end
              object TabSheet39: TTabSheet
                Caption = 'Content'
                ImageIndex = 2
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Label237: TLabel
                  Left = 8
                  Top = 8
                  Width = 39
                  Height = 14
                  Caption = 'Folders:'
                end
                object libfolders: TListBox
                  Left = 8
                  Top = 24
                  Width = 225
                  Height = 169
                  ItemHeight = 14
                  TabOrder = 0
                  OnClick = libfoldersClick
                end
                object GroupBox15: TGroupBox
                  Left = 240
                  Top = 0
                  Width = 257
                  Height = 249
                  Caption = 'folder data'
                  TabOrder = 1
                  object Label244: TLabel
                    Left = 8
                    Top = 56
                    Width = 24
                    Height = 14
                    Caption = 'BPM:'
                  end
                  object Label245: TLabel
                    Left = 8
                    Top = 120
                    Width = 64
                    Height = 14
                    Caption = 'Content type:'
                  end
                  object Label246: TLabel
                    Left = 8
                    Top = 16
                    Width = 57
                    Height = 14
                    Caption = 'Description:'
                  end
                  object Label247: TLabel
                    Left = 64
                    Top = 56
                    Width = 40
                    Height = 14
                    Caption = 'Amount:'
                  end
                  object Label248: TLabel
                    Left = 8
                    Top = 160
                    Width = 88
                    Height = 14
                    Caption = 'Filename template:'
                  end
                  object Label249: TLabel
                    Left = 8
                    Top = 200
                    Width = 62
                    Height = 14
                    Caption = 'Folder name:'
                  end
                  object Label250: TLabel
                    Left = 136
                    Top = 56
                    Width = 109
                    Height = 14
                    Caption = 'Size per loop (kbytes):'
                  end
                  object foldbpm: TEdit
                    Left = 8
                    Top = 72
                    Width = 49
                    Height = 22
                    TabOrder = 0
                    OnKeyUp = foldbpmKeyUp
                  end
                  object folddesc: TEdit
                    Left = 8
                    Top = 32
                    Width = 233
                    Height = 22
                    TabOrder = 1
                    OnKeyUp = folddescKeyUp
                  end
                  object foldtype: TComboBox
                    Left = 8
                    Top = 136
                    Width = 177
                    Height = 22
                    TabOrder = 2
                    OnClick = foldtypeClick
                    Items.Strings = (
                      'drum_loops'
                      'oneshots'
                      'constructionkits'
                      'multisamples_pads'
                      'multisamples_bass'
                      'multisamples_lead'
                      'multisamples_keyboard'
                      'sound_effects'
                      'vocal_hooks'
                      'vocal_loops'
                      'vocal_fx')
                  end
                  object foldcnt: TEdit
                    Left = 64
                    Top = 72
                    Width = 65
                    Height = 22
                    TabOrder = 3
                    OnKeyUp = foldcntKeyUp
                  end
                  object fntempl: TEdit
                    Left = 8
                    Top = 176
                    Width = 233
                    Height = 22
                    TabOrder = 4
                    OnKeyUp = fntemplKeyUp
                  end
                  object foldname: TEdit
                    Left = 8
                    Top = 216
                    Width = 233
                    Height = 22
                    TabOrder = 5
                    OnKeyUp = foldnameKeyUp
                  end
                  object sizeperloop: TEdit
                    Left = 136
                    Top = 72
                    Width = 105
                    Height = 22
                    TabOrder = 6
                    OnKeyUp = sizeperloopKeyUp
                  end
                  object applyvariance: TCheckBox
                    Left = 8
                    Top = 96
                    Width = 137
                    Height = 17
                    Caption = 'apply random variance'
                    TabOrder = 7
                    OnClick = applyvarianceClick
                  end
                  object variancetype: TComboBox
                    Left = 152
                    Top = 96
                    Width = 89
                    Height = 22
                    TabOrder = 8
                    OnClick = variancetypeClick
                    Items.Strings = (
                      'random_filesizes'
                      'random_filesizes_2'
                      'random_filesizes_3'
                      'multiply_basesize'
                      'tiny_variance'
                      'small_variance'
                      'medium_variance'
                      'medium_variance_2'
                      'huge_variance'
                      'long_vocals')
                  end
                end
                object Button161: TButton
                  Left = 8
                  Top = 200
                  Width = 57
                  Height = 17
                  Caption = 'Add'
                  TabOrder = 2
                  OnClick = Button161Click
                end
                object Button162: TButton
                  Left = 72
                  Top = 200
                  Width = 57
                  Height = 17
                  Caption = 'Delete'
                  TabOrder = 3
                  OnClick = Button162Click
                end
                object Button171: TButton
                  Left = 8
                  Top = 224
                  Width = 121
                  Height = 25
                  Caption = 'Import folder structure'
                  TabOrder = 4
                  OnClick = Button171Click
                end
                object Button261: TButton
                  Left = 176
                  Top = 200
                  Width = 57
                  Height = 17
                  Caption = 'Clear'
                  TabOrder = 5
                  OnClick = Button261Click
                end
              end
              object TabSheet43: TTabSheet
                Caption = 'Additional Files'
                ImageIndex = 4
                object Label251: TLabel
                  Left = 8
                  Top = 8
                  Width = 39
                  Height = 14
                  Caption = 'Folders:'
                end
                object Label252: TLabel
                  Left = 240
                  Top = 8
                  Width = 22
                  Height = 14
                  Caption = 'Files'
                end
                object Label253: TLabel
                  Left = 240
                  Top = 144
                  Width = 30
                  Height = 14
                  Caption = 'Name:'
                end
                object Label254: TLabel
                  Left = 240
                  Top = 184
                  Width = 24
                  Height = 14
                  Caption = 'Size:'
                end
                object Label255: TLabel
                  Left = 8
                  Top = 184
                  Width = 30
                  Height = 14
                  Caption = 'Name:'
                end
                object ad_folderlist: TListBox
                  Left = 8
                  Top = 24
                  Width = 225
                  Height = 153
                  ItemHeight = 14
                  TabOrder = 0
                  OnClick = ad_folderlistClick
                end
                object Button166: TButton
                  Left = 8
                  Top = 232
                  Width = 65
                  Height = 17
                  Caption = 'Add'
                  TabOrder = 1
                  OnClick = Button166Click
                end
                object Button167: TButton
                  Left = 80
                  Top = 232
                  Width = 65
                  Height = 17
                  Caption = 'Delete'
                  TabOrder = 2
                  OnClick = Button167Click
                end
                object ad_filelist: TListBox
                  Left = 240
                  Top = 24
                  Width = 257
                  Height = 121
                  ItemHeight = 14
                  TabOrder = 3
                  OnClick = ad_filelistClick
                end
                object Button168: TButton
                  Left = 240
                  Top = 232
                  Width = 73
                  Height = 17
                  Caption = 'Add'
                  TabOrder = 4
                  OnClick = Button168Click
                end
                object Button169: TButton
                  Left = 320
                  Top = 232
                  Width = 65
                  Height = 17
                  Caption = 'Delete'
                  TabOrder = 5
                end
                object adfile_name: TEdit
                  Left = 240
                  Top = 160
                  Width = 257
                  Height = 22
                  TabOrder = 6
                  OnKeyUp = adfile_nameKeyUp
                end
                object adfile_size: TEdit
                  Left = 240
                  Top = 200
                  Width = 73
                  Height = 22
                  TabOrder = 7
                  OnKeyUp = adfile_sizeKeyUp
                end
                object adfolder_name: TEdit
                  Left = 8
                  Top = 200
                  Width = 225
                  Height = 22
                  TabOrder = 8
                  OnKeyUp = adfolder_nameKeyUp
                end
                object Button262: TButton
                  Left = 160
                  Top = 232
                  Width = 65
                  Height = 17
                  Caption = 'Clear'
                  TabOrder = 9
                  OnClick = Button262Click
                end
              end
              object TabSheet44: TTabSheet
                Caption = 'Tools'
                ImageIndex = 5
                ExplicitLeft = 0
                ExplicitTop = 0
                ExplicitWidth = 0
                ExplicitHeight = 0
                object Button165: TButton
                  Left = 16
                  Top = 24
                  Width = 113
                  Height = 25
                  Caption = 'Rebuild Filesystem'
                  TabOrder = 0
                  OnClick = Button165Click
                end
                object Button173: TButton
                  Left = 16
                  Top = 56
                  Width = 113
                  Height = 25
                  Caption = 'Flush Filesystem'
                  TabOrder = 1
                  OnClick = Button173Click
                end
              end
            end
            object libreleaseyear: TEdit
              Left = 128
              Top = 144
              Width = 65
              Height = 22
              TabOrder = 5
              OnKeyUp = libreleaseyearKeyUp
            end
            object libdiskspace: TEdit
              Left = 296
              Top = 144
              Width = 161
              Height = 22
              TabOrder = 6
              OnChange = libdiskspaceChange
              OnKeyUp = libdiskspaceKeyUp
            end
            object slibformat: TComboBox
              Left = 288
              Top = 112
              Width = 169
              Height = 22
              TabOrder = 7
              OnClick = slibformatClick
              Items.Strings = (
                'cd-rom'
                'dvd-rom'
                'cdaudio'
                'akai')
            end
            object disccnt: TEdit
              Left = 128
              Top = 176
              Width = 65
              Height = 22
              TabOrder = 8
              OnKeyUp = disccntKeyUp
            end
            object Button163: TButton
              Left = 344
              Top = 168
              Width = 113
              Height = 25
              Caption = 'Calculate from folders'
              TabOrder = 9
              OnClick = Button163Click
            end
            object Button164: TButton
              Left = 432
              Top = 16
              Width = 89
              Height = 25
              Caption = 'View Contents'
              TabOrder = 10
              OnClick = Button164Click
            end
          end
          object Button170: TButton
            Left = 184
            Top = 456
            Width = 81
            Height = 25
            Caption = 'data -> bin'
            TabOrder = 4
            OnClick = Button170Click
          end
        end
        object TabSheet29: TTabSheet
          Caption = 'Category Editor'
          ImageIndex = 3
          object Label104: TLabel
            Left = 16
            Top = 8
            Width = 77
            Height = 14
            Caption = 'Main Categories'
          end
          object Label105: TLabel
            Left = 384
            Top = 8
            Width = 70
            Height = 14
            Caption = 'Subcategories'
          end
          object Label106: TLabel
            Left = 600
            Top = 8
            Width = 30
            Height = 14
            Caption = 'Name:'
          end
          object Label107: TLabel
            Left = 216
            Top = 8
            Width = 30
            Height = 14
            Caption = 'Name:'
          end
          object Label126: TLabel
            Left = 216
            Top = 48
            Width = 12
            Height = 14
            Caption = 'ID:'
          end
          object Label127: TLabel
            Left = 600
            Top = 56
            Width = 12
            Height = 14
            Caption = 'ID:'
          end
          object Label139: TLabel
            Left = 16
            Top = 200
            Width = 123
            Height = 14
            Caption = 'Hardware Manufacturers'
          end
          object Label140: TLabel
            Left = 272
            Top = 216
            Width = 51
            Height = 14
            Caption = 'Entry Text:'
          end
          object maincategorylist: TListBox
            Left = 16
            Top = 24
            Width = 193
            Height = 161
            ItemHeight = 14
            TabOrder = 0
            OnClick = maincategorylistClick
          end
          object Button81: TButton
            Left = 216
            Top = 112
            Width = 49
            Height = 25
            Caption = 'Add'
            TabOrder = 1
            OnClick = Button81Click
          end
          object Button82: TButton
            Left = 216
            Top = 144
            Width = 49
            Height = 25
            Caption = 'Del'
            TabOrder = 2
          end
          object subcategorylist: TListBox
            Left = 384
            Top = 24
            Width = 209
            Height = 153
            ItemHeight = 14
            TabOrder = 3
            OnClick = subcategorylistClick
          end
          object scatname: TEdit
            Left = 600
            Top = 24
            Width = 193
            Height = 22
            TabOrder = 4
            OnKeyUp = scatnameKeyUp
          end
          object mcatname: TEdit
            Left = 216
            Top = 24
            Width = 161
            Height = 22
            TabOrder = 5
            OnKeyUp = mcatnameKeyUp
          end
          object Button83: TButton
            Left = 600
            Top = 120
            Width = 65
            Height = 25
            Caption = 'Add'
            TabOrder = 6
            OnClick = Button83Click
          end
          object Button84: TButton
            Left = 600
            Top = 152
            Width = 65
            Height = 25
            Caption = 'Delete'
            TabOrder = 7
            OnClick = Button84Click
          end
          object mcatID: TEdit
            Left = 216
            Top = 64
            Width = 161
            Height = 22
            TabOrder = 8
            OnKeyUp = mcatIDKeyUp
          end
          object scatID: TEdit
            Left = 600
            Top = 72
            Width = 193
            Height = 22
            TabOrder = 9
            OnKeyUp = scatIDKeyUp
          end
          object manufacturlist: TListBox
            Left = 16
            Top = 216
            Width = 241
            Height = 185
            ItemHeight = 14
            TabOrder = 10
          end
          object Edit12: TEdit
            Left = 272
            Top = 232
            Width = 257
            Height = 22
            TabOrder = 11
          end
          object Button120: TButton
            Left = 16
            Top = 408
            Width = 57
            Height = 25
            Caption = 'Add'
            TabOrder = 12
            OnClick = Button120Click
          end
          object Button121: TButton
            Left = 80
            Top = 408
            Width = 65
            Height = 25
            Caption = 'Delete'
            TabOrder = 13
            OnClick = Button121Click
          end
        end
      end
    end
    object TabSheet30: TTabSheet
      Caption = 'Random compilation names'
      ImageIndex = 12
      object Label205: TLabel
        Left = 16
        Top = 8
        Width = 49
        Height = 14
        Caption = 'Genre list:'
      end
      object Label206: TLabel
        Left = 16
        Top = 304
        Width = 49
        Height = 14
        Caption = 'Label List:'
      end
      object Label207: TLabel
        Left = 296
        Top = 8
        Width = 132
        Height = 14
        Caption = 'Selected label compilations:'
      end
      object Label208: TLabel
        Left = 520
        Top = 8
        Width = 30
        Height = 14
        Caption = 'Name:'
      end
      object Label209: TLabel
        Left = 520
        Top = 64
        Width = 54
        Height = 14
        Caption = 'vol. format:'
      end
      object Label299: TLabel
        Left = 520
        Top = 184
        Width = 183
        Height = 14
        Caption = 'Automatic cover Image for compilation'
      end
      object compnamescoverimg: TImage
        Left = 528
        Top = 200
        Width = 256
        Height = 256
      end
      object Label300: TLabel
        Left = 520
        Top = 104
        Width = 83
        Height = 14
        Caption = 'filename_pattern:'
      end
      object Label301: TLabel
        Left = 528
        Top = 504
        Width = 166
        Height = 14
        Caption = 'Number of cover images available:'
      end
      object coverimagesavail: TLabel
        Left = 696
        Top = 504
        Width = 70
        Height = 14
        AutoSize = False
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label363: TLabel
        Left = 520
        Top = 144
        Width = 76
        Height = 14
        Caption = 'minimum_tracks'
      end
      object Label366: TLabel
        Left = 600
        Top = 144
        Width = 80
        Height = 14
        Caption = 'maximum_tracks'
      end
      object Label367: TLabel
        Left = 688
        Top = 152
        Width = 125
        Height = 28
        Caption = 'NOTE:'#13#10'Enter -1 for random count'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = cl3DDkShadow
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsItalic]
        ParentFont = False
      end
      object Label353: TLabel
        Left = 544
        Top = 576
        Width = 78
        Height = 14
        Caption = 'max_exclusives'
      end
      object cgenrelist: TListBox
        Left = 16
        Top = 24
        Width = 249
        Height = 257
        ItemHeight = 14
        TabOrder = 0
        OnClick = cgenrelistClick
      end
      object Button141: TButton
        Left = 160
        Top = 288
        Width = 105
        Height = 17
        Caption = 'Initialize namepools'
        TabOrder = 1
        OnClick = Button141Click
      end
      object clabellist: TListBox
        Left = 16
        Top = 320
        Width = 249
        Height = 169
        ItemHeight = 14
        TabOrder = 2
        OnClick = clabellistClick
      end
      object clabelcompilations: TListBox
        Left = 280
        Top = 24
        Width = 233
        Height = 465
        ItemHeight = 14
        TabOrder = 3
        OnClick = clabelcompilationsClick
      end
      object Button142: TButton
        Left = 160
        Top = 496
        Width = 105
        Height = 17
        Caption = 'Init labels'
        TabOrder = 4
        OnClick = Button142Click
      end
      object Button143: TButton
        Left = 400
        Top = 496
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 5
        OnClick = Button143Click
      end
      object Button144: TButton
        Left = 456
        Top = 496
        Width = 57
        Height = 17
        Caption = 'Delete'
        TabOrder = 6
      end
      object Edit13: TEdit
        Left = 520
        Top = 24
        Width = 289
        Height = 22
        TabOrder = 7
        OnKeyUp = Edit13KeyUp
      end
      object Edit14: TEdit
        Left = 520
        Top = 80
        Width = 289
        Height = 22
        TabOrder = 8
        OnKeyUp = Edit14KeyUp
      end
      object Button215: TButton
        Left = 528
        Top = 464
        Width = 113
        Height = 25
        Caption = 'Change'
        TabOrder = 9
        OnClick = Button215Click
      end
      object volfmt: TEdit
        Left = 520
        Top = 120
        Width = 289
        Height = 22
        TabOrder = 10
        OnKeyUp = volfmtKeyUp
      end
      object preview_back: TButton
        Left = 704
        Top = 464
        Width = 33
        Height = 25
        Caption = '<<'
        TabOrder = 11
        OnClick = preview_backClick
      end
      object preview_forward: TButton
        Left = 744
        Top = 464
        Width = 33
        Height = 25
        Caption = '>>'
        TabOrder = 12
        OnClick = preview_forwardClick
      end
      object Button227: TButton
        Left = 160
        Top = 520
        Width = 105
        Height = 17
        Caption = 'Init flags'
        TabOrder = 13
        OnClick = Button227Click
      end
      object labelsampler: TCheckBox
        Left = 528
        Top = 528
        Width = 281
        Height = 17
        Caption = 'This compilation is a label sampler'
        TabOrder = 14
        OnClick = labelsamplerClick
      end
      object oneshot: TCheckBox
        Left = 520
        Top = 48
        Width = 289
        Height = 17
        Caption = 'One-shot compilation (generated only once)'
        TabOrder = 15
        OnClick = oneshotClick
      end
      object mintrackcnt: TEdit
        Left = 520
        Top = 160
        Width = 73
        Height = 22
        TabOrder = 16
        OnKeyUp = mintrackcntKeyUp
      end
      object maxtrackcnt: TEdit
        Left = 600
        Top = 160
        Width = 73
        Height = 22
        OEMConvert = True
        TabOrder = 17
        OnKeyUp = maxtrackcntKeyUp
      end
      object exclusivetrks: TCheckBox
        Left = 528
        Top = 552
        Width = 281
        Height = 17
        Caption = 'Compilation can contain exclusive tracks / remixes'
        TabOrder = 18
        OnClick = exclusivetrksClick
      end
      object maxexclusives: TEdit
        Left = 544
        Top = 592
        Width = 73
        Height = 22
        OEMConvert = True
        TabOrder = 19
        OnKeyUp = maxexclusivesKeyUp
      end
      object Button279: TButton
        Left = 16
        Top = 288
        Width = 105
        Height = 17
        Caption = 'Delete  GRP'
        TabOrder = 20
        OnClick = Button279Click
      end
    end
    object TabSheet34: TTabSheet
      Caption = 'Name Database Editor'
      ImageIndex = 13
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label211: TLabel
        Left = 16
        Top = 16
        Width = 83
        Height = 14
        Caption = 'Name groups list:'
      end
      object Label212: TLabel
        Left = 248
        Top = 16
        Width = 79
        Height = 14
        Caption = 'Group Contents:'
      end
      object Label213: TLabel
        Left = 528
        Top = 16
        Width = 53
        Height = 14
        Caption = 'Name Text:'
      end
      object Label214: TLabel
        Left = 16
        Top = 384
        Width = 39
        Height = 14
        Caption = 'Gender:'
      end
      object Label215: TLabel
        Left = 16
        Top = 432
        Width = 26
        Height = 14
        Caption = 'Type:'
      end
      object namecntr: TLabel
        Left = 264
        Top = 488
        Width = 83
        Height = 14
        Caption = '0 names in group'
      end
      object Label216: TLabel
        Left = 16
        Top = 344
        Width = 63
        Height = 14
        Caption = 'Language ID:'
      end
      object namegrplist: TListBox
        Left = 16
        Top = 32
        Width = 217
        Height = 305
        ItemHeight = 14
        TabOrder = 0
        OnClick = namegrplistClick
      end
      object namegrpdata: TListBox
        Left = 248
        Top = 32
        Width = 273
        Height = 449
        ItemHeight = 14
        TabOrder = 1
      end
      object nametext: TEdit
        Left = 528
        Top = 32
        Width = 241
        Height = 22
        TabOrder = 2
      end
      object Button148: TButton
        Left = 392
        Top = 488
        Width = 65
        Height = 17
        Caption = 'Add'
        TabOrder = 3
        OnClick = Button148Click
      end
      object Button149: TButton
        Left = 464
        Top = 488
        Width = 57
        Height = 17
        Caption = 'Delete'
        TabOrder = 4
        OnClick = Button149Click
      end
      object Button150: TButton
        Left = 16
        Top = 480
        Width = 65
        Height = 25
        Caption = 'Add'
        TabOrder = 5
        OnClick = Button150Click
      end
      object Button151: TButton
        Left = 528
        Top = 56
        Width = 121
        Height = 25
        Caption = 'Import from list'
        TabOrder = 6
        OnClick = Button151Click
      end
      object Button152: TButton
        Left = 728
        Top = 488
        Width = 81
        Height = 25
        Caption = 'Compile Data'
        TabOrder = 7
        OnClick = Button152Click
      end
      object namegender: TComboBox
        Left = 16
        Top = 400
        Width = 217
        Height = 22
        ItemIndex = 0
        TabOrder = 8
        OnClick = namegenderClick
        Items.Strings = (
          ''
          'male'
          'female')
      end
      object nametype: TComboBox
        Left = 16
        Top = 448
        Width = 217
        Height = 22
        ItemIndex = 0
        TabOrder = 9
        Text = 'first_names'
        OnClick = nametypeClick
        Items.Strings = (
          'first_names'
          'last_names')
      end
      object lang_id: TEdit
        Left = 16
        Top = 360
        Width = 217
        Height = 22
        TabOrder = 10
        OnKeyUp = lang_idKeyUp
      end
      object Button153: TButton
        Left = 464
        Top = 504
        Width = 57
        Height = 17
        Caption = 'Clear grp'
        TabOrder = 11
        OnClick = Button153Click
      end
    end
    object TabSheet38: TTabSheet
      Caption = 'Music Shops'
      ImageIndex = 14
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label227: TLabel
        Left = 8
        Top = 8
        Width = 75
        Height = 14
        Caption = 'Music store list:'
      end
      object Label228: TLabel
        Left = 312
        Top = 8
        Width = 30
        Height = 14
        Caption = 'Name:'
      end
      object Label229: TLabel
        Left = 312
        Top = 56
        Width = 99
        Height = 14
        Caption = 'Media types on sale:'
      end
      object Label230: TLabel
        Left = 584
        Top = 192
        Width = 84
        Height = 14
        Caption = 'Available genres:'
      end
      object Label231: TLabel
        Left = 312
        Top = 192
        Width = 89
        Height = 14
        Caption = 'Restricted genres:'
      end
      object Label274: TLabel
        Left = 312
        Top = 336
        Width = 114
        Height = 14
        Caption = 'Order receipt message:'
      end
      object Label275: TLabel
        Left = 312
        Top = 368
        Width = 143
        Height = 14
        Caption = 'Periodic newsletter message:'
      end
      object Label276: TLabel
        Left = 448
        Top = 56
        Width = 49
        Height = 14
        Caption = 'Founders:'
      end
      object Label277: TLabel
        Left = 312
        Top = 520
        Width = 47
        Height = 14
        Caption = 'About us:'
      end
      object Label278: TLabel
        Left = 312
        Top = 400
        Width = 193
        Height = 14
        Caption = 'World event message when store is up:'
      end
      object Label279: TLabel
        Left = 560
        Top = 8
        Width = 68
        Height = 14
        Caption = 'Date founded:'
      end
      object digitformatslbl: TLabel
        Left = 648
        Top = 56
        Width = 71
        Height = 14
        Caption = 'Digital formats:'
      end
      object availlbl: TLabel
        Left = 512
        Top = 152
        Width = 117
        Height = 14
        Caption = 'Available digital formats:'
      end
      object orderisok: TLabel
        Left = 776
        Top = 336
        Width = 31
        Height = 14
        Caption = 'id=OK'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object newsisok: TLabel
        Left = 776
        Top = 368
        Width = 31
        Height = 14
        Caption = 'id=OK'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object wemsgok: TLabel
        Left = 776
        Top = 400
        Width = 31
        Height = 14
        Caption = 'id=OK'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label356: TLabel
        Left = 312
        Top = 464
        Width = 138
        Height = 14
        Caption = 'Physical copy price modifier:'
      end
      object Label357: TLabel
        Left = 312
        Top = 488
        Width = 126
        Height = 14
        Caption = 'Max shipping time in days:'
      end
      object Label359: TLabel
        Left = 608
        Top = 488
        Width = 109
        Height = 14
        Caption = 'Shipping cost per item:'
      end
      object musicshoplist: TListBox
        Left = 8
        Top = 24
        Width = 289
        Height = 457
        ItemHeight = 14
        TabOrder = 0
        OnClick = musicshoplistClick
      end
      object Button154: TButton
        Left = 8
        Top = 488
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 1
        OnClick = Button154Click
      end
      object Button155: TButton
        Left = 64
        Top = 488
        Width = 57
        Height = 17
        Caption = 'Delete'
        TabOrder = 2
        OnClick = Button155Click
      end
      object storename: TEdit
        Left = 312
        Top = 24
        Width = 233
        Height = 22
        TabOrder = 3
        OnKeyUp = storenameKeyUp
      end
      object mediatypessale: TCheckListBox
        Left = 312
        Top = 72
        Width = 105
        Height = 57
        ItemHeight = 14
        Items.Strings = (
          'Vinyl'
          'CD'
          'Digital')
        TabOrder = 4
        OnClick = mediatypessaleClick
      end
      object allowallgenres: TRadioButton
        Left = 312
        Top = 144
        Width = 129
        Height = 17
        Caption = 'Allow all genres'
        TabOrder = 5
        OnClick = allowallgenresClick
      end
      object restrictgenres: TRadioButton
        Left = 312
        Top = 168
        Width = 241
        Height = 17
        Caption = 'Restrict to these genres:'
        TabOrder = 6
        OnClick = restrictgenresClick
      end
      object restrgenr: TListBox
        Left = 312
        Top = 208
        Width = 225
        Height = 113
        ItemHeight = 14
        TabOrder = 7
      end
      object availgenr: TListBox
        Left = 584
        Top = 208
        Width = 225
        Height = 113
        ItemHeight = 14
        TabOrder = 8
      end
      object Button156: TButton
        Left = 544
        Top = 256
        Width = 33
        Height = 17
        Caption = '>>'
        TabOrder = 9
        OnClick = Button156Click
      end
      object Button157: TButton
        Left = 544
        Top = 232
        Width = 33
        Height = 17
        Caption = '<<'
        TabOrder = 10
        OnClick = Button157Click
      end
      object receiptmsg: TComboBox
        Left = 512
        Top = 328
        Width = 257
        Height = 22
        TabOrder = 11
        OnClick = receiptmsgClick
      end
      object newslettermsg: TComboBox
        Left = 512
        Top = 360
        Width = 257
        Height = 22
        TabOrder = 12
        OnClick = newslettermsgClick
      end
      object shopfounders: TListBox
        Left = 448
        Top = 72
        Width = 137
        Height = 57
        ItemHeight = 14
        TabOrder = 13
      end
      object Button191: TButton
        Left = 592
        Top = 72
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 14
        OnClick = Button191Click
      end
      object Button192: TButton
        Left = 592
        Top = 96
        Width = 49
        Height = 17
        Caption = 'Delete'
        TabOrder = 15
        OnClick = Button192Click
      end
      object aboutus: TMemo
        Left = 312
        Top = 536
        Width = 497
        Height = 105
        ScrollBars = ssVertical
        TabOrder = 16
        OnKeyUp = aboutusKeyUp
      end
      object worldeventmsg: TComboBox
        Left = 512
        Top = 392
        Width = 257
        Height = 22
        TabOrder = 17
        OnClick = worldeventmsgClick
      end
      object datefounded: TEdit
        Left = 560
        Top = 24
        Width = 113
        Height = 22
        TabOrder = 18
        OnKeyUp = datefoundedKeyUp
      end
      object digitformatslist: TListBox
        Left = 648
        Top = 72
        Width = 153
        Height = 57
        ItemHeight = 14
        TabOrder = 19
      end
      object digiformatslist: TComboBox
        Left = 632
        Top = 144
        Width = 169
        Height = 22
        TabOrder = 20
      end
      object add_digifmt: TButton
        Left = 680
        Top = 168
        Width = 57
        Height = 17
        Caption = 'add'
        TabOrder = 21
        OnClick = add_digifmtClick
      end
      object Button193: TButton
        Left = 744
        Top = 168
        Width = 57
        Height = 17
        Caption = 'del'
        TabOrder = 22
        OnClick = Button193Click
      end
      object Button265: TButton
        Left = 512
        Top = 424
        Width = 113
        Height = 25
        Caption = 'Clear message id'#39's'
        TabOrder = 23
        OnClick = Button265Click
      end
      object pricemod: TEdit
        Left = 512
        Top = 456
        Width = 81
        Height = 22
        TabOrder = 24
        OnKeyUp = pricemodKeyUp
      end
      object Button267: TButton
        Left = 16
        Top = 624
        Width = 89
        Height = 17
        Caption = 'Init new data'
        TabOrder = 25
        OnClick = Button267Click
      end
      object maxshiptime: TEdit
        Left = 512
        Top = 480
        Width = 81
        Height = 22
        TabOrder = 26
        OnKeyUp = maxshiptimeKeyUp
      end
      object shippingcost: TEdit
        Left = 720
        Top = 480
        Width = 81
        Height = 22
        TabOrder = 27
        OnKeyUp = shippingcostKeyUp
      end
      object digifilenaming: TButton
        Left = 688
        Top = 24
        Width = 121
        Height = 25
        Caption = 'Digital file naming'
        Enabled = False
        TabOrder = 28
      end
    end
    object TabSheet46: TTabSheet
      Caption = 'NPC characters'
      ImageIndex = 15
      object Label258: TLabel
        Left = 16
        Top = 16
        Width = 71
        Height = 14
        Caption = 'Character List:'
      end
      object ListBox8: TListBox
        Left = 16
        Top = 32
        Width = 289
        Height = 457
        ItemHeight = 14
        TabOrder = 0
      end
      object Button130: TButton
        Left = 160
        Top = 496
        Width = 65
        Height = 17
        Caption = 'Add'
        TabOrder = 1
      end
      object Button178: TButton
        Left = 232
        Top = 496
        Width = 65
        Height = 17
        Caption = 'Delete'
        TabOrder = 2
      end
    end
    object TabSheet50: TTabSheet
      Caption = 'Script Editor'
      ImageIndex = 17
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label280: TLabel
        Left = 8
        Top = 16
        Width = 47
        Height = 14
        Caption = 'Script list:'
      end
      object scriptlist: TTreeView
        Left = 8
        Top = 32
        Width = 521
        Height = 185
        AutoExpand = True
        Images = ImageList1
        Indent = 27
        TabOrder = 0
        OnClick = scriptlistClick
      end
      object scripteditor: TSynEdit
        Left = 8
        Top = 224
        Width = 801
        Height = 401
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Courier New'
        Font.Style = []
        TabOrder = 1
        CodeFolding.GutterShapeSize = 11
        CodeFolding.CollapsedLineColor = clGrayText
        CodeFolding.FolderBarLinesColor = clGrayText
        CodeFolding.IndentGuidesColor = clGray
        CodeFolding.IndentGuides = True
        CodeFolding.ShowCollapsedLine = False
        CodeFolding.ShowHintMark = True
        UseCodeFolding = False
        Gutter.Font.Charset = DEFAULT_CHARSET
        Gutter.Font.Color = clWindowText
        Gutter.Font.Height = -11
        Gutter.Font.Name = 'Courier New'
        Gutter.Font.Style = []
        Gutter.ShowLineNumbers = True
        Highlighter = SynPasSyn1
        WordWrap = True
        FontSmoothing = fsmNone
      end
      object Button197: TButton
        Left = 96
        Top = 632
        Width = 65
        Height = 25
        Caption = 'Save script'
        TabOrder = 2
        OnClick = Button197Click
      end
      object Button198: TButton
        Left = 536
        Top = 64
        Width = 113
        Height = 25
        Caption = 'New game script'
        TabOrder = 3
        OnClick = Button198Click
      end
      object Button199: TButton
        Left = 536
        Top = 32
        Width = 113
        Height = 25
        Caption = 'New editor script'
        TabOrder = 4
        OnClick = Button199Click
      end
      object Button200: TButton
        Left = 8
        Top = 632
        Width = 73
        Height = 25
        Caption = 'Delete script'
        TabOrder = 5
        OnClick = Button200Click
      end
      object Button249: TButton
        Left = 536
        Top = 128
        Width = 113
        Height = 25
        Caption = 'Test script'
        TabOrder = 6
        OnClick = Button249Click
      end
    end
    object TabSheet52: TTabSheet
      Caption = 'Music Scene Groups'
      ImageIndex = 18
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label291: TLabel
        Left = 16
        Top = 16
        Width = 81
        Height = 14
        Caption = 'Scene group list:'
      end
      object insertmodestate: TLabel
        Left = 248
        Top = 8
        Width = 161
        Height = 14
        AutoSize = False
        Caption = '<< OVERWRITE MODE OFF >>'
      end
      object selchars: TLabel
        Left = 536
        Top = 8
        Width = 161
        Height = 14
        AutoSize = False
        Caption = 'Selected chars: 0'
      end
      object scenegrouplist: TListBox
        Left = 16
        Top = 32
        Width = 217
        Height = 513
        ItemHeight = 14
        TabOrder = 0
        OnClick = scenegrouplistClick
      end
      object Button78: TButton
        Left = 24
        Top = 552
        Width = 97
        Height = 25
        Caption = 'Add'
        TabOrder = 1
        OnClick = Button78Click
      end
      object Button80: TButton
        Left = 128
        Top = 552
        Width = 97
        Height = 25
        Caption = 'Delete'
        TabOrder = 2
        OnClick = Button80Click
      end
      object PageControl9: TPageControl
        Left = 240
        Top = 24
        Width = 569
        Height = 633
        ActivePage = TabSheet64
        TabOrder = 3
        object TabSheet54: TTabSheet
          Caption = 'Group Info'
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label293: TLabel
            Left = 8
            Top = 16
            Width = 62
            Height = 14
            Caption = 'Group name:'
          end
          object Label294: TLabel
            Left = 8
            Top = 64
            Width = 64
            Height = 14
            Caption = 'Abbreviation:'
          end
          object Label295: TLabel
            Left = 10
            Top = 112
            Width = 135
            Height = 14
            Caption = 'Genres this group releases:'
          end
          object Label296: TLabel
            Left = 267
            Top = 112
            Width = 54
            Height = 14
            Caption = 'Add genre:'
          end
          object Label297: TLabel
            Left = 8
            Top = 280
            Width = 66
            Height = 14
            Caption = 'Input formats:'
          end
          object Label298: TLabel
            Left = 230
            Top = 280
            Width = 75
            Height = 14
            Caption = 'Output formats:'
          end
          object Label303: TLabel
            Left = 5
            Top = 408
            Width = 148
            Height = 14
            Caption = 'Comment to insert into ID3 tags'
          end
          object Label352: TLabel
            Left = 336
            Top = 16
            Width = 78
            Height = 14
            Caption = 'Group skill level:'
          end
          object skillindicator: TLabel
            Left = 424
            Top = 16
            Width = 121
            Height = 14
            Alignment = taRightJustify
            AutoSize = False
            Caption = '0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object scenegroupname: TEdit
            Left = 8
            Top = 32
            Width = 313
            Height = 22
            TabOrder = 0
            OnKeyUp = scenegroupnameKeyUp
          end
          object grpabbr: TEdit
            Left = 8
            Top = 80
            Width = 145
            Height = 22
            TabOrder = 1
            OnKeyUp = grpabbrKeyUp
          end
          object grpreleasegenres: TListBox
            Left = 8
            Top = 128
            Width = 201
            Height = 145
            ItemHeight = 14
            TabOrder = 2
          end
          object grpavailgenres: TListBox
            Left = 264
            Top = 128
            Width = 209
            Height = 145
            ItemHeight = 14
            TabOrder = 3
          end
          object Button213: TButton
            Left = 216
            Top = 136
            Width = 41
            Height = 25
            Caption = '<<'
            TabOrder = 4
            OnClick = Button213Click
          end
          object Button214: TButton
            Left = 216
            Top = 168
            Width = 41
            Height = 25
            Caption = '>>'
            TabOrder = 5
            OnClick = Button214Click
          end
          object infmt: TCheckListBox
            Left = 8
            Top = 296
            Width = 201
            Height = 105
            ItemHeight = 14
            Items.Strings = (
              'CD'
              'Vinyl'
              'Digital')
            TabOrder = 6
            OnClick = infmtClick
          end
          object outfmt: TCheckListBox
            Left = 224
            Top = 296
            Width = 249
            Height = 105
            ItemHeight = 14
            Items.Strings = (
              'MP3 VBR'
              'MP3 320'
              'MP3 192'
              'FLAC HIGH'
              'FLAC LOW'
              'WAVPACK'
              'WAV'
              'APE')
            TabOrder = 7
            OnClick = outfmtClick
          end
          object grpcomment: TMemo
            Left = 8
            Top = 427
            Width = 465
            Height = 81
            TabOrder = 8
            OnKeyUp = grpcommentKeyUp
          end
          object includecatalogno: TCheckBox
            Left = 176
            Top = 88
            Width = 305
            Height = 17
            Caption = 'Include catalog number in release name'
            TabOrder = 9
            OnClick = includecatalognoClick
          end
          object SkillLevel: TTrackBar
            Left = 336
            Top = 32
            Width = 217
            Height = 33
            TabOrder = 10
            OnChange = SkillLevelChange
          end
        end
        object TabSheet55: TTabSheet
          Caption = 'NFO template'
          ImageIndex = 1
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object nfotemplatetxt: TMemo
            Left = 0
            Top = 0
            Width = 553
            Height = 601
            Font.Charset = OEM_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Lucida Console'
            Font.Style = []
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 0
            WordWrap = False
            OnClick = nfotemplatetxtClick
            OnKeyDown = nfotemplatetxtKeyDown
            OnKeyPress = nfotemplatetxtKeyPress
            OnKeyUp = nfotemplatetxtKeyUp
            OnMouseMove = nfotemplatetxtMouseMove
          end
        end
        object TabSheet62: TTabSheet
          Caption = 'Proper reason messages'
          ImageIndex = 2
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Button255: TButton
            Left = 16
            Top = 16
            Width = 105
            Height = 25
            Caption = 'Generate fields'
            TabOrder = 0
            OnClick = Button255Click
          end
          object properreasonlist: TListView
            Left = 16
            Top = 48
            Width = 537
            Height = 497
            Columns = <
              item
                Caption = 'Message_ID'
                Width = 270
              end
              item
                Caption = 'Message count'
                Width = 262
              end>
            GridLines = True
            RowSelect = True
            TabOrder = 1
            ViewStyle = vsReport
            OnClick = properreasonlistClick
          end
          object Button256: TButton
            Left = 24
            Top = 560
            Width = 121
            Height = 25
            Caption = 'Add'
            TabOrder = 2
          end
          object Button257: TButton
            Left = 152
            Top = 560
            Width = 121
            Height = 25
            Caption = 'Delete'
            TabOrder = 3
          end
          object Button273: TButton
            Left = 424
            Top = 560
            Width = 121
            Height = 25
            Caption = 'Edit messages'
            TabOrder = 4
            OnClick = Button273Click
          end
          object Button277: TButton
            Left = 136
            Top = 16
            Width = 113
            Height = 25
            Caption = 'Add new field'
            TabOrder = 5
            OnClick = Button277Click
          end
        end
        object TabSheet63: TTabSheet
          Caption = 'Field formatting'
          ImageIndex = 3
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label347: TLabel
            Left = 8
            Top = 8
            Width = 88
            Height = 14
            Caption = 'Tracklist - Header:'
          end
          object Label348: TLabel
            Left = 8
            Top = 192
            Width = 95
            Height = 14
            Caption = 'Tracklist - CD Totals'
          end
          object Label349: TLabel
            Left = 8
            Top = 312
            Width = 162
            Height = 14
            Caption = 'Maximum width for wrapped text:'
          end
          object Label350: TLabel
            Left = 8
            Top = 344
            Width = 139
            Height = 14
            Caption = 'Maximum marker data length:'
          end
          object Label351: TLabel
            Left = 8
            Top = 88
            Width = 99
            Height = 14
            Caption = 'Tracklist - Track line:'
          end
          object Label354: TLabel
            Left = 8
            Top = 376
            Width = 99
            Height = 14
            Caption = 'Centered title space:'
          end
          object tracklistheader: TMemo
            Left = 8
            Top = 24
            Width = 545
            Height = 57
            Font.Charset = OEM_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Terminal'
            Font.Style = []
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 0
            WordWrap = False
            OnKeyUp = nfotemplatetxtKeyUp
          end
          object cdtotals: TMemo
            Left = 8
            Top = 208
            Width = 545
            Height = 81
            Font.Charset = OEM_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Terminal'
            Font.Style = []
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 1
            WordWrap = False
            OnKeyUp = nfotemplatetxtKeyUp
          end
          object maxwrapsize: TEdit
            Left = 184
            Top = 304
            Width = 97
            Height = 22
            TabOrder = 2
            OnKeyUp = maxwrapsizeKeyUp
          end
          object tracklistline: TMemo
            Left = 8
            Top = 104
            Width = 545
            Height = 81
            Font.Charset = OEM_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Terminal'
            Font.Style = []
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 3
            WordWrap = False
            OnKeyUp = nfotemplatetxtKeyUp
          end
          object maxdatalength: TEdit
            Left = 184
            Top = 336
            Width = 97
            Height = 22
            TabOrder = 4
            OnKeyUp = maxdatalengthKeyUp
          end
          object centeredtitlespace: TEdit
            Left = 184
            Top = 368
            Width = 97
            Height = 22
            TabOrder = 5
            OnKeyUp = centeredtitlespaceKeyUp
          end
        end
        object TabSheet64: TTabSheet
          Caption = 'Group comments'
          ImageIndex = 4
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Button258: TButton
            Left = 16
            Top = 16
            Width = 105
            Height = 25
            Caption = 'Generate fields'
            TabOrder = 0
            OnClick = Button258Click
          end
          object commentmsglist: TListView
            Left = 16
            Top = 48
            Width = 537
            Height = 497
            Columns = <
              item
                Caption = 'Message_ID'
                Width = 270
              end
              item
                Caption = 'Message count'
                Width = 262
              end>
            GridLines = True
            RowSelect = True
            TabOrder = 1
            ViewStyle = vsReport
            OnClick = commentmsglistClick
          end
          object Button260: TButton
            Left = 24
            Top = 560
            Width = 121
            Height = 25
            Caption = 'Add'
            TabOrder = 2
          end
          object Button274: TButton
            Left = 152
            Top = 560
            Width = 121
            Height = 25
            Caption = 'Delete'
            TabOrder = 3
          end
          object Button275: TButton
            Left = 424
            Top = 560
            Width = 121
            Height = 25
            Caption = 'Edit messages'
            TabOrder = 4
            OnClick = Button275Click
          end
          object Button278: TButton
            Left = 128
            Top = 16
            Width = 89
            Height = 25
            Caption = 'Clear fields'
            TabOrder = 5
            OnClick = Button278Click
          end
        end
      end
      object Button228: TButton
        Left = 152
        Top = 8
        Width = 73
        Height = 17
        Caption = 'Init flags'
        TabOrder = 4
        OnClick = Button228Click
      end
    end
    object TabSheet53: TTabSheet
      Caption = 'Scene Releases'
      ImageIndex = 19
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label304: TLabel
        Left = 16
        Top = 16
        Width = 140
        Height = 14
        Caption = 'List of releases in the scene:'
      end
      object Label306: TLabel
        Left = 448
        Top = 560
        Width = 121
        Height = 14
        AutoSize = False
        Caption = 'Scene data amount:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object scenedata: TLabel
        Left = 560
        Top = 560
        Width = 121
        Height = 13
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object Button218: TButton
        Left = 16
        Top = 552
        Width = 89
        Height = 25
        Caption = 'Add'
        TabOrder = 0
      end
      object Button219: TButton
        Left = 112
        Top = 552
        Width = 89
        Height = 25
        Caption = 'Delete'
        TabOrder = 1
      end
      object Button222: TButton
        Left = 360
        Top = 552
        Width = 73
        Height = 25
        Caption = 'Clear scene'
        TabOrder = 2
        OnClick = Button222Click
      end
      object scenerellist: TListView
        Left = 16
        Top = 32
        Width = 793
        Height = 505
        Columns = <
          item
            Caption = '#'
          end
          item
            Caption = 'Name'
            Width = 450
          end
          item
            Caption = 'Release group'
            Width = 114
          end
          item
            Caption = 'Total Size'
            Width = 80
          end
          item
            Caption = 'File count'
            Width = 80
          end>
        GridLines = True
        RowSelect = True
        TabOrder = 3
        ViewStyle = vsReport
        OnDblClick = scenerellistDblClick
      end
    end
    object TabSheet57: TTabSheet
      Caption = 'Livesets && Mixes'
      ImageIndex = 20
      object Label309: TLabel
        Left = 16
        Top = 16
        Width = 74
        Height = 14
        Caption = 'List of Livesets'
      end
      object Label310: TLabel
        Left = 368
        Top = 16
        Width = 51
        Height = 14
        Caption = 'Performer:'
      end
      object Label311: TLabel
        Left = 368
        Top = 64
        Width = 89
        Height = 14
        Caption = 'Performance type:'
      end
      object Label320: TLabel
        Left = 368
        Top = 256
        Width = 71
        Height = 14
        Caption = 'Tracks played:'
      end
      object Label327: TLabel
        Left = 368
        Top = 120
        Width = 113
        Height = 14
        Caption = 'Master BPM for the set:'
      end
      object Label360: TLabel
        Left = 368
        Top = 152
        Width = 113
        Height = 14
        AutoSize = False
        Caption = 'Venue Info:'
      end
      object livesetlist: TListBox
        Left = 16
        Top = 32
        Width = 345
        Height = 513
        ItemHeight = 14
        TabOrder = 0
        OnClick = livesetlistClick
      end
      object Button231: TButton
        Left = 24
        Top = 552
        Width = 81
        Height = 25
        Caption = 'Add'
        TabOrder = 1
      end
      object Button232: TButton
        Left = 112
        Top = 552
        Width = 97
        Height = 25
        Caption = 'Delete'
        TabOrder = 2
      end
      object livesetartist: TComboBox
        Left = 368
        Top = 32
        Width = 433
        Height = 22
        TabOrder = 3
      end
      object livesettype: TComboBox
        Left = 368
        Top = 80
        Width = 433
        Height = 22
        TabOrder = 4
      end
      object settracklist: TListBox
        Left = 368
        Top = 272
        Width = 433
        Height = 177
        ItemHeight = 14
        TabOrder = 5
        OnClick = settracklistClick
      end
      object GroupBox18: TGroupBox
        Left = 368
        Top = 456
        Width = 433
        Height = 185
        Caption = 'Track info:'
        TabOrder = 6
        object Label321: TLabel
          Left = 16
          Top = 32
          Width = 59
          Height = 14
          Caption = 'Track name:'
        end
        object Label322: TLabel
          Left = 16
          Top = 120
          Width = 81
          Height = 14
          Caption = 'Original duration:'
        end
        object Label323: TLabel
          Left = 200
          Top = 120
          Width = 93
          Height = 14
          Caption = 'Played percentage:'
        end
        object Label324: TLabel
          Left = 16
          Top = 152
          Width = 61
          Height = 14
          Caption = 'Set duration:'
        end
        object actualduration: TLabel
          Left = 112
          Top = 152
          Width = 89
          Height = 14
          AutoSize = False
        end
        object Label326: TLabel
          Left = 16
          Top = 88
          Width = 90
          Height = 14
          Caption = 'Track record label:'
        end
        object trackname: TEdit
          Left = 88
          Top = 24
          Width = 305
          Height = 22
          TabOrder = 0
        end
        object trackcdrflag: TCheckBox
          Left = 88
          Top = 48
          Width = 297
          Height = 17
          Caption = 'Track is from CDr (not on label)'
          TabOrder = 1
        end
        object origdur: TEdit
          Left = 112
          Top = 112
          Width = 81
          Height = 22
          TabOrder = 2
        end
        object playpercentage: TEdit
          Left = 296
          Top = 112
          Width = 97
          Height = 22
          TabOrder = 3
        end
        object trackreclabel: TEdit
          Left = 112
          Top = 80
          Width = 281
          Height = 22
          TabOrder = 4
        end
      end
      object setBPM: TEdit
        Left = 488
        Top = 112
        Width = 81
        Height = 22
        TabOrder = 7
      end
      object truelive: TCheckBox
        Left = 584
        Top = 120
        Width = 217
        Height = 17
        Caption = 'True live performance'
        TabOrder = 8
      end
      object venueinfo: TEdit
        Left = 488
        Top = 144
        Width = 145
        Height = 22
        TabOrder = 9
      end
    end
  end
  object Button1: TButton
    Left = 680
    Top = 776
    Width = 73
    Height = 25
    Caption = 'OK'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 760
    Top = 776
    Width = 65
    Height = 25
    Caption = 'Cancel'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button25: TButton
    Left = 0
    Top = 776
    Width = 129
    Height = 25
    Caption = 'Compile Data to BIN'
    TabOrder = 3
    OnClick = Button25Click
  end
  object Button44: TButton
    Left = 200
    Top = 776
    Width = 49
    Height = 25
    Caption = 'Random'
    TabOrder = 4
    OnClick = Button44Click
  end
  object Button62: TButton
    Left = 424
    Top = 776
    Width = 113
    Height = 25
    Caption = 'Save data'
    TabOrder = 5
    OnClick = Button62Click
  end
  object MainMenu1: TMainMenu
  end
  object PopupMenu1: TPopupMenu
    Left = 156
    Top = 648
    object Editbandmemberdata1: TMenuItem
      Caption = 'Edit band member data'
      OnClick = Editbandmemberdata1Click
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 92
    Top = 304
    object Generateremixesfromthissong1: TMenuItem
      Caption = 'Generate remixes from this song'
      OnClick = Generateremixesfromthissong1Click
    end
  end
  object digitalformatmenu: TPopupMenu
    Left = 188
    Top = 210
    object Editproperties1: TMenuItem
      Caption = 'Edit properties'
      OnClick = Editproperties1Click
    end
  end
  object songgenerator: TPopupMenu
    Left = 92
    Top = 144
    object GenerateSongsforthisartist1: TMenuItem
      Caption = 'Generate Songs for this artist'
      OnClick = GenerateSongsforthisartist1Click
    end
  end
  object OpenPictureDialog1: TOpenPictureDialog
    Filter = 
      'All (*.gif;*.png;*.jpg;*.jpeg;*.bmp;*.ico;*.emf;*.wmf;*.tif;*.ti' +
      'ff)|*.gif;*.png;*.jpg;*.jpeg;*.bmp;*.ico;*.emf;*.wmf;*.tif;*.tif' +
      'f|GIF Image (*.gif)|*.gif|Portable Network Graphics (*.png)|*.pn' +
      'g|JPEG Image File (*.jpg)|*.jpg|JPEG Image File (*.jpeg)|*.jpeg|' +
      'Bitmaps (*.bmp)|*.bmp|Icons (*.ico)|*.ico|Enhanced Metafiles (*.' +
      'emf)|*.emf|Metafiles (*.wmf)|*.wmf|TIFF Images (*.tif)|*.tif|TIF' +
      'F Images (*.tiff)|*.tiff'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 72
    Top = 202
  end
  object TextDBXML: TXMLDocument
    Left = 188
    Top = 492
    DOMVendorDesc = 'MSXML'
  end
  object importfolder: TJvSelectDirectory
    Left = 124
    Top = 422
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Script files (*.dws)|*.dws'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 208
    Top = 472
  end
  object PopupMenu3: TPopupMenu
    Left = 280
    Top = 467
    object ExecuteScript1: TMenuItem
      Caption = 'Execute Script'
      OnClick = ExecuteScript1Click
    end
  end
  object SynCompletionProposal1: TSynCompletionProposal
    EndOfTokenChr = '()[]. '
    TriggerChars = '.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clBtnText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    Columns = <>
    ShortCut = 16416
    Editor = scripteditor
    Left = 84
    Top = 231
  end
  object SynPasSyn1: TSynPasSyn
    Options.AutoDetectEnabled = False
    Options.AutoDetectLineLimit = 0
    Options.Visible = False
    CommentAttri.Foreground = clGreen
    IdentifierAttri.Foreground = clBlack
    KeyAttri.Foreground = clNavy
    NumberAttri.Foreground = clBlue
    StringAttri.Foreground = clBlue
    DelphiVersion = dvDelphi7
    Left = 228
    Top = 247
  end
  object ImageList1: TImageList
    Height = 24
    Width = 24
    Left = 180
    Top = 159
    Bitmap = {
      494C010102000400040018001800FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000600000001800000001002000000000000024
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C6E7EF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009CCEE700B5EFFF00EFFFFF000000000000000000000000000000
      0000000000000000000000000000B5DEEF0094DEFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFEFEF00D6D6D600C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008CE7FF008CE7FF0084E7FF0084DEFF007BDEFF007BDEFF0073D6F7007BD6
      EF00A5DEEF00EFF7FF0000000000B5DEEF006BD6FF006BD6FF008CDEFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F7F7F700EFEFEF00D6D6D600CECECE00BDBDBD00A5A5A500ADAD
      AD00BDBDBD00DEDEDE00F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F7000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008CE7FF008CE7FF0084E7FF0084DEFF007BDEFF007BDEFF0073D6F7006BCE
      EF006BC6E70063BDD60073BDD6007BBDD6006BD6FF006BD6FF006BD6FF00F7FF
      FF0000000000000000000000000000000000000000000000000000000000F7F7
      F700A5A5A500ADADAD00B5B5B500C6C6C600D6D6D600DEDEDE00EFEFEF00F7F7
      F700F7F7F700F7F7F700F7F7F700FFFFFF00EFEFEF00EFEFEF00EFEFEF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF008CE7FF008CE7FF0084E7FF007BDEFF007BDEFF007BDEFF0073D6F7006BCE
      EF006BC6E70063BDD6005AB5D60063ADCE0073D6FF0073D6FF0073D6FF0084DE
      FF00FFFFFF00000000000000000000000000000000000000000000000000F7F7
      F700DEDEDE00DEDEDE00DEDEDE00E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700EFEFEF00F7F7F700F7F7F700FFFFFF00F7F7F700EFEFEF00EFEFEF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF008CE7FF008CE7FF0084E7FF007BDEFF007BDEFF007BDEFF0073D6EF006BCE
      EF006BC6E70063BDD6005AB5D60063ADCE0073DEFF0073DEFF0073DEFF0073DE
      FF00F7FFFF000000000000000000000000000000000000000000000000000000
      0000DEDEDE00DEDEDE00DEDEDE00DEDEDE00E7E7E700E7E7E700EFEFEF00EFEF
      EF00F7F7F700F7F7F700FFFFFF00FFFFFF00EFEFEF00E7E7E700E7E7E700FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF008CE7FF008CE7FF0084E7FF007BDEFF007BDEFF007BDEFF0073D6EF006BCE
      EF006BC6E70063BDD6005AB5D60063ADCE007BDEFF007BDEFF007BDEFF007BDE
      FF00F7FFFF000000000000000000000000000000000000000000000000000000
      0000DEDEDE00DEDEDE00DEDEDE00E7E7E700EFEFEF00EFEFEF00EFEFEF00EFEF
      EF00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700EFEFEF00F7F7
      F700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF008CE7FF008CE7FF0084E7FF007BDEFF007BDEFF007BDEFF006BCEEF006BCE
      EF006BC6E70063BDD6005AB5D60063ADCE007BDEFF007BDEFF007BDEFF007BDE
      FF00F7FFFF000000000000000000000000000000000000000000000000000000
      0000DEDEDE00DEDEDE00DEDEDE00E7E7E700EFEFEF00EFEFEF00F7F7F700F7F7
      F700F7F7F700D6D6CE00C6BDB500C6B5AD00E7E7E700EFEFEF00EFEFEF00EFEF
      EF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF008CE7FF008CE7FF0084E7FF007BDEFF007BDEFF007BDEFF006BCEEF006BCE
      EF006BC6E70063BDD6005AB5D60063ADCE0084E7FF0084E7FF0084E7FF0084E7
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000E7E7E700DEDEDE00E7E7E700E7E7E700E7E7E700EFEFEF00F7F7F700DED6
      CE00946B4A005A2900004A4A180052391000732900008C523100C6BDB500DEDE
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008CDEF7008CE7FF0084E7FF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      EF006BC6E70063BDD60063B5CE0084DEF70084E7FF0084E7FF0084E7FF0084E7
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000DEDEDE00DEDEDE00E7E7E700E7E7E700E7E7E700EFEFEF00EFEFEF00AD8C
      6B007B310000632100004252180039632100523108006B2100008C634A00CECE
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DEEFF70084D6F70084E7FF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      E7006BC6E70063BDD60073C6DE008CE7FF008CE7FF008CE7FF008CE7FF008CE7
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000DEDEDE00DEDEDE00DEDEDE00E7E7E700E7E7E700EFEFEF00DED6CE009C5A
      21007B2900006B2900004A5A180042732100524A10006321000063391000BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF0084D6EF0084E7FF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      E7006BC6E70063BDD6007BC6DE0094E7FF0094E7FF0094E7FF0094E7FF0094E7
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000D6D6D600E7E7E700E7E7E700EFEFEF00EFEFEF00EFEFEF00D6C6AD00BD73
      1800A55208006B3110004A6B31004A84420073311000733108006B290800BDBD
      BD00F7F7F7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF0084D6EF0084DEFF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      E70063C6E70063B5D6007BC6DE0094E7FF0094E7FF0094E7FF0094E7FF0094E7
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000CECECE00E7E7E700E7E7E700E7E7E700EFEFEF00EFEFEF00E7DECE00D6A5
      4A00C6843900845A3900736B4A0073634200845231008C5231008C523100CECE
      CE00EFEFEF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF0084D6EF0084DEFF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      E70063C6E70063B5D6007BC6DE009CEFFF009CEFFF009CEFFF009CEFFF009CEF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000CECECE00E7E7E700E7E7E700EFEFEF00EFEFEF00EFEFEF00F7EFEF00E7C6
      8C00E7B563009C9C6B00948C6B009C7B5A009C735A00A5735A00BD947300D6D6
      D600DEDEDE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF0084D6EF0084DEFF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      E70063C6E70063B5D60084C6DE009CEFFF009CEFFF009CEFFF009CEFFF009CEF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000E7E7E700E7E7E700E7E7E700EFEFEF00EFEFEF00EFEFEF00FFFFFF00FFFF
      FF00EFE7D600C6DEAD00BDDEB500BDDEB500CEC6A500DECEBD00E7E7E700E7E7
      E700BDBDBD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF0084D6EF0084DEFF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      E70063C6E70063B5D60084CEDE00A5EFFF00A5EFFF00A5EFFF00A5EFFF00A5EF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000EFEFEF00D6D6D600EFEFEF00F7F7F700F7F7F700F7F7F700FFFFFF00FFFF
      FF00FFFFFF00E7DECE00DEDEC600DEDEC600E7DEDE00E7E7E700E7E7E700E7E7
      E700B5B5B5000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF0084D6EF0084DEFF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      E70063C6E70063B5D60084CEDE00A5EFFF00A5EFFF00A5EFFF00A5EFFF00A5EF
      FF00FFFFFF00000000000000000000000000000000000000000000000000BDBD
      BD00737373007373730084848400949494009C9C9C00A5A5A500D6D6D600EFEF
      EF00F7F7F700F7F7F700F7F7F700EFEFEF00EFEFEF00E7E7E700E7E7E700DEDE
      DE00BDBDBD00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF0084D6EF0084DEFF007BDEFF007BDEFF0073DEFF006BCEEF006BCE
      E70063C6E70063B5D6008CCEDE00ADF7FF00ADF7FF00ADF7FF00ADF7FF00ADF7
      FF00FFFFFF000000000000000000000000000000000000000000F7F7F7005A5A
      5A00A5A5A500636363009C9C9C008C8C8C009C9C9C00A5A5A5004A4A4A007373
      7300EFEFEF00F7F7F700F7F7F700EFEFEF00E7E7E700E7E7E700E7E7E700E7E7
      E700FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF007BD6EF0084DEFF007BDEFF007BDEFF0073DEFF006BCEEF006BC6
      E70063C6E70063B5D6008CCEDE00B5F7FF00B5F7FF00B5F7FF00B5F7FF00B5F7
      FF00FFFFFF000000000000000000000000000000000000000000EFEFEF007373
      7300C6C6C600BDBDBD00BDBDBD00C6C6C600ADADAD00CECECE006B6B6B007B7B
      7B00EFEFEF00F7F7F700EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00F7F7
      F700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF007BD6EF0084DEFF007BDEFF007BDEFF0073DEFF006BCEEF006BC6
      E70063C6E70063B5D6008CCEDE00B5F7FF00B5F7FF00B5F7FF00B5F7FF00B5F7
      FF00FFFFFF000000000000000000000000000000000000000000F7F7F7008C8C
      8C00CECECE00CECECE00C6C6C600B5B5B500BDBDBD00C6C6C6009C9C9C009C9C
      9C00EFEFEF00F7F7F700EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFF7FF007BD6EF0084DEFF007BDEFF007BDEFF0073DEF7006BCEEF006BC6
      E70063C6DE0063B5D60084C6DE00BDFFFF00BDFFFF00BDFFFF00BDFFFF00BDFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000FFFFFF00F7F7F700C6C6C600DEDEDE00DEDEDE00D6D6D600E7E7E700EFEF
      EF00F7F7F700EFEFEF00EFEFEF00EFEFEF00E7E7E700EFEFEF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7FFFF007BC6E70084DEFF007BDEFF007BDEFF0073DEF7006BCEEF006BC6
      E70063C6DE0063B5D60063B5CE008CD6E700BDFFFF00BDFFFF00BDFFFF00BDFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      00000000000000000000D6D6D600FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7
      F700F7F7F700EFEFEF00EFEFEF00EFEFEF00E7E7E700F7F7F700FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D6EFF700ADDEEF0084CEE70073CEEF0073D6F7006BCEEF006BC6
      E70063C6DE0063B5D6005AB5CE005AADCE008CCEDE00B5F7FF00C6FFFF00C6FF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      00000000000000000000E7E7E700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00E7F7F700BDDEE700ADCEDE0094C6D600B5E7
      EF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000060000000180000000100010000000000200100000000000000000000
      000000000000000000000000FFFFFF00FFFE7FFFFFFF000000000000F8FE3FFF
      FF1F000000000000F0021FF8001F000000000000F0000FE0001F000000000000
      E00007E0001F000000000000E00007F0000F000000000000E00007F0000F0000
      00000000E00007F0000F000000000000E00007F0000F000000000000F00007F0
      000F000000000000F00007F0000F000000000000F00007F00007000000000000
      F00007F00007000000000000F00007F00007000000000000F00007F000070000
      00000000F00007F00007000000000000F00007E00003000000000000F00007C0
      0007000000000000F00007C0000F000000000000F00007C0000F000000000000
      F00007F0001F000000000000F00007FC001F000000000000F80007FC003F0000
      00000000FFFC07FEFFFF00000000000000000000000000000000000000000000
      000000000000}
  end
  object MainMenu2: TMainMenu
    Left = 180
    Top = 527
    object ools1: TMenuItem
      Caption = 'Tools'
      object UpdateGraphicsDatabase1: TMenuItem
        Caption = 'Update Graphics Database'
        OnClick = UpdateGraphicsDatabase1Click
      end
      object UpdateXMLDatabase1: TMenuItem
        Caption = 'Update XML Database'
        OnClick = UpdateXMLDatabase1Click
      end
      object UpdateModGFX1: TMenuItem
        Caption = 'Update ModGFX'
        OnClick = UpdateModGFX1Click
      end
      object Generatescriptcodeforaliases1: TMenuItem
        Caption = 'Generate script code for aliases'
        OnClick = Generatescriptcodeforaliases1Click
      end
      object TestWebBrowser1: TMenuItem
        Caption = 'Test Web Browser'
        OnClick = TestWebBrowser1Click
      end
      object UpdateArtistCache1: TMenuItem
        Caption = 'Update Artist Cache'
        OnClick = UpdateArtistCache1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object ImportartistfromDiscoGS1: TMenuItem
        Caption = 'Import artist from DiscoGS'
        OnClick = ImportartistfromDiscoGS1Click
      end
      object ImportImagesforselectedartist1: TMenuItem
        Caption = 'Import Images for selected artist'
        OnClick = ImportImagesforselectedartist1Click
      end
      object Dumppregenreleasepool1: TMenuItem
        Caption = 'Dump pregen release pool'
        OnClick = Dumppregenreleasepool1Click
      end
      object Flushpregeneratedreleasepool1: TMenuItem
        Caption = 'Flush pregenerated release pool'
        OnClick = Flushpregeneratedreleasepool1Click
      end
      object Initpregenreleasepoolfields1: TMenuItem
        Caption = 'Init pre-gen release pool fields'
        OnClick = Initpregenreleasepoolfields1Click
      end
      object Autoassignphotos1: TMenuItem
        Caption = 'Refresh band member photos (Autodetected artists only)'
        OnClick = Autoassignphotos1Click
      end
    end
    object AdditionalTools1: TMenuItem
      Caption = 'Additional Tools'
      object Changeproductimagesfromgiftopng1: TMenuItem
        Caption = 'Change productimages from *.gif to *.png'
        OnClick = Changeproductimagesfromgiftopng1Click
      end
      object Clearallrecordlabellogos1: TMenuItem
        Caption = 'Clear all record label logos with *.gif extension'
        OnClick = Clearallrecordlabellogos1Click
      end
      object GenerateUIDforallpregenreleases1: TMenuItem
        Caption = 'Generate UID for all pre-gen releases'
        OnClick = GenerateUIDforallpregenreleases1Click
      end
      object Resetpriceoverridesinartistequipment1: TMenuItem
        Caption = 'Reset price overrides in artist equipment'
        OnClick = Resetpriceoverridesinartistequipment1Click
      end
      object ValidatePregenpool1: TMenuItem
        Caption = 'Validate Pregen pool'
        OnClick = ValidatePregenpool1Click
      end
      object RemoveDBXtagsfromartists1: TMenuItem
        Caption = 'Remove DBX tags from artists'
        OnClick = RemoveDBXtagsfromartists1Click
      end
      object Importportraits1: TMenuItem
        Caption = 'Import portraits'
        OnClick = Importportraits1Click
      end
      object Importprocessors1: TMenuItem
        Caption = 'Import processors'
        OnClick = Importprocessors1Click
      end
      object ImportGPUs1: TMenuItem
        Caption = 'Import GPUs'
        OnClick = ImportGPUs1Click
      end
    end
    object Scenestuff1: TMenuItem
      Caption = 'Scene stuff'
      object DumpNFOmarkers1: TMenuItem
        Caption = 'Dump NFO markers'
        OnClick = DumpNFOmarkers1Click
      end
      object DaysBetweenTest1: TMenuItem
        Caption = 'Days Between Test'
        OnClick = DaysBetweenTest1Click
      end
    end
  end
  object ImageSaveDir: TJvSelectDirectory
    ClassicDialog = False
    Left = 188
    Top = 351
  end
  object ImageList2: TImageList
    Left = 164
    Top = 263
    Bitmap = {
      494C010102000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00F7F7F700E7E7E700DEDEDE00D6D6D600D6D6D600D6D6D600DEDEDE00E7E7
      E700F7F7F700000000000000000000000000000000000000000000000000FFFF
      FF00F7F7F700E7E7E700DEDEDE00D6D6D600D6D6D600D6D6D600DEDEDE00E7E7
      E700F7F7F7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00D6D6D600B5B5
      B5009C9C9C009494940094949400B5B5B500CED6D600CEDEDE00BDC6BD009C94
      9C00A5A5A500E7E7E700000000000000000000000000FFFFFF00D6D6D600B5B5
      B5009C9C9C0094949400CE846B00F7BD9C00FFDEBD00FFDEBD00FFCEB500D673
      5A00A5A5A500E7E7E70000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00949494008C8C
      8C0084848400B5BDBD00DEEFEF00DEEFE700B5B5B500D6E7E700DEEFE700DEEF
      EF00ADADAD00EFEFEF00000000000000000000000000DEDEDE00949494008C8C
      8C008C848400F7C6AD00FFEFDE00FFE7D600FFE7C600FFDEBD00FFEFDE00FFEF
      D600EFA58400EFEFEF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00DEDEDE00B5B5
      B500C6CECE00DEEFE700DEEFE700E7F7F700737B7B00636B6B00C6C6C600D6EF
      E700DEEFE700B5B5B500000000000000000000000000FFFFFF00DEDEDE00BDB5
      B500FFE7DE00FFF7EF00FFEFE700FFEFDE00FFE7CE00FFDEC600FFEFDE00FFEF
      DE00FFEFD600EF8C730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00BDC6
      C600DEEFE700DEEFE700DEEFE700D6DEDE00DEE7E700DEEFEF005A635A00848C
      8C00D6DEDE00CED6D600FFFFFF0000000000000000000000000000000000FFD6
      BD00FFFFFF00FFFFF700FFF7EF00FFEFE700FFEFD600FFE7D600FFEFE700FFEF
      DE00FFEFDE00FFD6BD00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C600DEEF
      E700DEEFE700DEEFE700DEEFE700DEEFE700DEEFE700D6D6D600DEEFE7006B73
      7300636B6B00DEEFE700FFFFFF00000000000000000000000000FFCEAD00FFF7
      EF00FFFFF700FFFFFF00FFFFF700FFF7EF00FFEFDE00FFEFE700FFF7E700FFEF
      E700FFE7CE00FFDEB500FFF7F700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00CED6D600D6EF
      E700DEEFE700DEEFE700DEEFE700D6E7E700BDBDBD00BDBDBD00DEEFE700CED6
      D600D6E7E700DEEFEF00F7F7F700000000000000000000000000FFDEC600FFEF
      E700FFF7EF00FFFFF700FFFFFF00FFF7F700E7947300F7C6B500FFF7EF00FFE7
      CE00FFDEC600FFE7D600FFF7EF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00D6EFE700DEEF
      E700DEEFE700DEEFE700DEEFE700DEDEDE00BDBDBD00C6C6C600BDC6C600DEEF
      E700DEEFE700DEEFEF00F7F7F7000000000000000000FFEFDE00FFE7D600FFEF
      DE00FFF7E700FFF7EF00FFFFFF00EF946B00DE9C8400EFB5A500EFA58C00FFEF
      E700FFF7E700FFF7E700FFF7EF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600DEEFE700DEEF
      E700D6EFE700DEEFE700BDC6C600C6C6C600F7F7F700CECECE00C6C6C600DEEF
      E700DEEFE700DEEFEF00FFFFFF000000000000000000FFCEB500FFE7CE00FFE7
      D600FFEFDE00FFF7E700F7BDAD00E7A59400F7F7F700D6CECE00F7C6B500FFF7
      EF00FFF7EF00FFF7EF00FFF7F700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CECECE00DEEFE700DEEF
      EF00DEEFEF00DEEFEF00BDC6C600C6C6C600D6D6D600CECECE00CED6D600CECE
      CE00D6E7DE00CEDEDE00000000000000000000000000FFCEAD00FFDEC600FFE7
      CE00FFE7D600FFEFE700F7DECE00E7BDB500D6DEDE00DE8C7300FFE7DE00FFF7
      F700FFF7EF00FFEFDE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CED6D600DEEFEF00DEEF
      EF00E7EFEF00E7F7EF00D6DEDE00CECECE00CECECE00BDBDBD00D6E7E700CECE
      CE00D6DEDE00BDBDBD00000000000000000000000000FFD6AD00FFE7CE00FFF7
      EF00FFF7EF00FFF7F700FFF7EF00FFE7D600EF9C7300E7947300FFFFF700FFF7
      EF00FFF7EF00EFAD940000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600DEEFEF00E7F7
      EF00E7F7EF00E7F7F700E7F7EF00E7F7EF00DEEFEF00DEEFEF00DEEFE700DEEF
      E700D6E7E700FFFFFF00000000000000000000000000FFD6B500FFF7E700FFF7
      E700FFF7EF00FFF7EF00FFFFF700FFF7F700FFF7E700FFFFF700FFFFFF00FFF7
      F700FFF7EF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00E7EFEF00E7F7
      EF00EFF7F700EFF7F700EFF7F700E7F7EF00E7EFEF00DEEFEF00D6EFE700DEEF
      E700CECECE0000000000000000000000000000000000FFEFDE00FFEFE700FFEF
      E700FFF7EF00FFFFF700FFF7E700FFF7EF00FFEFE700FFF7EF00FFFFF700FFFF
      FF00F7B5A5000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000DEE7DE00EFF7
      F700EFF7F700EFF7F700EFF7F700E7F7EF00E7EFEF00DEEFEF00DEEFE700BDBD
      BD00000000000000000000000000000000000000000000000000FFDEC600FFF7
      EF00FFFFF700FFEFE700FFEFE700FFEFDE00FFEFDE00FFEFE700FFF7EF00EFB5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E7E7E700E7E7
      E700F7F7F700EFF7F700EFF7F700E7F7EF00E7EFEF00DEEFE700C6C6C6000000
      0000000000000000000000000000000000000000000000000000FFF7EF00FFEF
      E700FFF7EF00FFEFDE00FFEFDE00FFE7CE00FFE7D600FFEFDE00F7B59C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00DEDEDE00E7EFEF00E7EFEF00DEE7E700CECECE00F7F7F700000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFCEAD00FFE7CE00FFEFDE00FFD6B500F7C6A500FFF7EF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00E007E007000000008003800300000000
      80038003000000008003800300000000C001E00100000000C001C00100000000
      8001C00100000000800180010000000080018001000000008003800300000000
      800380030000000080038003000000008007800700000000C00FC00F00000000
      C01FC01F00000000E03FE03F0000000000000000000000000000000000000000
      000000000000}
  end
  object recordlabelmenu: TPopupMenu
    OnPopup = recordlabelmenuPopup
    Left = 172
    Top = 328
    object DiscoGSCheckforsublabels1: TMenuItem
      Caption = 'DiscoGS: Update Main label / Generate Label subtree'
      OnClick = DiscoGSCheckforsublabels1Click
    end
    object DiscoGSGenerateDiscographyreferencedata1: TMenuItem
      Caption = 'DiscoGS: Generate complete discography reference data'
      OnClick = DiscoGSGenerateDiscographyreferencedata1Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object eststuff1: TMenuItem
      Caption = 'Test stuff'
      object Getsublabelcount1: TMenuItem
        Caption = 'Get sublabel count'
        OnClick = Getsublabelcount1Click
      end
    end
    object DeactivateLabeltree1: TMenuItem
      Caption = 'Deactivate Label tree'
      OnClick = DeactivateLabeltree1Click
    end
    object SetlabeltreegenreQuickeditspecificsublabelslater1: TMenuItem
      Caption = 'Set label tree genre (Quick, edit specific sublabels later)'
      OnClick = SetlabeltreegenreQuickeditspecificsublabelslater1Click
    end
    object Deleteallsublabels1: TMenuItem
      Caption = 'Delete all sublabels'
      OnClick = Deleteallsublabels1Click
    end
  end
  object OpenDialog2: TOpenDialog
    Filter = 'Data export files|*_DataExport.xml'
    Left = 104
    Top = 512
  end
  object XPManifest1: TXPManifest
    Left = 92
    Top = 343
  end
  object dlgOpendbxopener: TOpenDialog
    Filter = 'DiscoGS DBX Files (*.dbx)|*.dbx'
    Left = 216
    Top = 416
  end
end
