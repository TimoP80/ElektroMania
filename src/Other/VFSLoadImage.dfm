object Form4: TForm4
  Left = 850
  Top = 72
  BorderIcons = []
  Caption = 'Select image from the Virtual File System'
  ClientHeight = 729
  ClientWidth = 815
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 16
    Width = 44
    Height = 13
    Caption = 'Folders:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 16
    Top = 264
    Width = 91
    Height = 13
    Caption = 'Folder contents:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object folderslist: TListBox
    Left = 16
    Top = 32
    Width = 273
    Height = 225
    ItemHeight = 13
    TabOrder = 0
    OnClick = folderslistClick
  end
  object fileslist: TListBox
    Left = 16
    Top = 283
    Width = 273
    Height = 393
    ItemHeight = 13
    Sorted = True
    TabOrder = 1
    OnClick = fileslistClick
  end
  object Button1: TButton
    Left = 568
    Top = 680
    Width = 113
    Height = 33
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 688
    Top = 680
    Width = 113
    Height = 33
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object fileinfo: TGroupBox
    Left = 296
    Top = 16
    Width = 505
    Height = 257
    Caption = 'File information'
    Enabled = False
    TabOrder = 4
    object Label3: TLabel
      Left = 8
      Top = 32
      Width = 72
      Height = 13
      Caption = 'Selected file:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object fullpath: TLabel
      Left = 8
      Top = 48
      Width = 489
      Height = 13
      AutoSize = False
    end
    object Label5: TLabel
      Left = 248
      Top = 64
      Width = 113
      Height = 13
      Caption = 'Uncompressed Size:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object uncmpsize: TLabel
      Left = 248
      Top = 80
      Width = 241
      Height = 13
      AutoSize = False
    end
    object cmpsize: TLabel
      Left = 8
      Top = 80
      Width = 233
      Height = 13
      AutoSize = False
    end
    object Label8: TLabel
      Left = 8
      Top = 64
      Width = 99
      Height = 13
      Caption = 'Compressed Size:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 8
      Top = 96
      Width = 86
      Height = 13
      Caption = 'Pack file offset:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object fileofs: TLabel
      Left = 8
      Top = 112
      Width = 233
      Height = 13
      AutoSize = False
    end
    object Label6: TLabel
      Left = 248
      Top = 96
      Width = 61
      Height = 13
      Caption = 'Checksum:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object filemd5: TLabel
      Left = 248
      Top = 112
      Width = 241
      Height = 13
      AutoSize = False
    end
    object Label7: TLabel
      Left = 8
      Top = 128
      Width = 75
      Height = 13
      Caption = 'File add date:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object add_date: TLabel
      Left = 8
      Top = 144
      Width = 233
      Height = 13
      AutoSize = False
    end
    object Label9: TLabel
      Left = 248
      Top = 128
      Width = 96
      Height = 13
      Caption = 'File original date:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object orig_date: TLabel
      Left = 248
      Top = 144
      Width = 241
      Height = 13
      AutoSize = False
    end
    object pinuse_lbl: TLabel
      Left = 8
      Top = 192
      Width = 145
      Height = 13
      Caption = 'Character portrait in use?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object portrait_in_use: TLabel
      Left = 248
      Top = 192
      Width = 233
      Height = 13
      AutoSize = False
    end
    object Label10: TLabel
      Left = 8
      Top = 160
      Width = 112
      Height = 13
      Caption = 'Filesystem location:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object vfsloc: TLabel
      Left = 8
      Top = 176
      Width = 233
      Height = 13
      AutoSize = False
    end
    object dimensions: TLabel
      Left = 248
      Top = 176
      Width = 241
      Height = 13
      AutoSize = False
    end
    object Label12: TLabel
      Left = 248
      Top = 160
      Width = 104
      Height = 13
      Caption = 'Image dimensions'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object Image321: TImage32
    Left = 295
    Top = 263
    Width = 512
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
    TabOrder = 5
  end
end
