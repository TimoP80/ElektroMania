unit Editor_GFXHelperFunctions;

interface

uses
  System.Classes, System.SysUtils,
  Vcl.ExtCtrls, Vcl.Graphics, Vcl.Dialogs, gamestructures, GameEngineConfig,
  Engine_ModManager,
  jclfileutils, Vcl.ExtDlgs, GR32, GR32_Layers, GR32_RangeBars, GR32_LowLevel,
  Engine_filesystemfunctions, vfsengine, GR32_System, GR32_Containers,
  GR32_RepaintOpt, GR32_Resamplers, GR32_Image,
  Vcl.Imaging.jpeg;

type
  TResamplerSelector = (rsNearest, rsLinear, rsDraft, rsKernel);

  TKernelSelector = (ksBox, ksLinear, ksCosine, ksSpline, ksCubic, ksMitchell,
    ksLanczos, ksGaussian, ksBlackman, ksHann, ksHamming,
    ksSinsh, ksHermite);

  TResamplingOptions = record
    Resampler: TResamplerSelector;
    PixelAccessMode: TPixelAccessMode;
    WrapMode: TWrapMode;
    Kernel: TKernelSelector;
    KernelMode: TKernelMode;
    TableSize: integer
  end;

procedure ResizeImage(srcimage: string; var storevalue: WideString;
  targetfilename: string; generatelarge: Boolean = true; imagepathoverride:
    string = '');
function GetProportionalHeight(originalheight, originalwidth: integer;
  Width: integer): integer;
procedure ExecuteResample(const DestBmp: TBitmap32; const NewWidth, NewHeight:
  integer;
  const Options: TResamplingOptions);
procedure SaveBitmap32ToJPEG(Src: TBitmap32; const Filename: string);
procedure CheckImage(Name: string; image: TImage);
procedure CheckImage32(Name: string; image: TImage32);

implementation

procedure ExecuteResample(const DestBmp: TBitmap32; const NewWidth, NewHeight:
  integer;
  const Options: TResamplingOptions);
var
  R: TCustomResampler;
  KR: TKernelResampler;
  SrcBmp: TBitmap32;
begin
  SrcBmp := TBitmap32.Create;

  try
    SrcBmp.Assign(DestBmp);
    SrcBmp.DrawMode := dmBlend;
    SrcBmp.WrapMode := Options.WrapMode;

    DestBmp.Width := NewWidth;
    DestBmp.Height := NewHeight;

    case Options.Resampler of
      rsNearest: R := TNearestResampler.Create(SrcBmp);
      rsLinear: R := TLinearResampler.Create(SrcBmp);
      rsDraft: R := TDraftResampler.Create(SrcBmp);

      rsKernel:
        begin
          R := TKernelResampler.Create(SrcBmp);
          KR := TKernelResampler(R);

          case Options.Kernel of
            ksBox: KR.Kernel := TBoxKernel.Create;
            ksLinear: KR.Kernel := TLinearKernel.Create;
            ksCosine: KR.Kernel := TCosineKernel.Create;
            ksSpline: KR.Kernel := TSplineKernel.Create;
            ksCubic: KR.Kernel := TCubicKernel.Create;
            ksMitchell: KR.Kernel := TMitchellKernel.Create;
            ksLanczos: KR.Kernel := TLanczosKernel.Create;
            ksGaussian: KR.Kernel := TGaussianKernel.Create;
            ksBlackman: KR.Kernel := TBlackmanKernel.Create;
            ksHann: KR.Kernel := THannKernel.Create;
            ksHamming: KR.Kernel := THammingKernel.Create;
            ksSinsh: KR.Kernel := TSinshKernel.Create;
            ksHermite: KR.Kernel := THermiteKernel.Create;
          end;

          KR.KernelMode := Options.KernelMode;
          KR.TableSize := Options.TableSize;
        end;
    end;

    TCustomResampler(SrcBmp.Resampler).PixelAccessMode :=
      Options.PixelAccessMode;
    DestBmp.Draw(DestBmp.Canvas.ClipRect, SrcBmp.Canvas.ClipRect, SrcBmp);
  finally
    SrcBmp.Free;
  end;
end; { ExecuteResampler }

function GetProportionalHeight(originalheight, originalwidth: integer;
  Width: integer): integer;
var
  scale: extended;
  newwidth: integer;
  newheight: integer;
begin
  newwidth := Width;
  scale := newwidth / originalwidth;
  debug('Image scale: ' + format('%0.3f', [scale]));
  newheight := round(originalheight * scale);
  debug('Image resize: ' + IntToStr(originalwidth) + 'x' + IntToStr(
    originalheight) + ' => ' + IntToStr(Width) + 'x' + IntToStr(newheight));
  Result := newheight;
end;

procedure SaveBitmap32ToJPEG(Src: TBitmap32; const Filename: string);
var
  JPEGImage: TJPEGImage;
  Bitmap: TBitmap;
begin
  JPEGImage := TJPEGImage.Create;
  try
    Bitmap := TBitmap.Create;
    try
      Bitmap.Assign(Src);
      JPEGImage.Assign(Bitmap);
    finally
      Bitmap.Free;
    end;

    // do additional operations on JPEGImage here...
    // e.g. JPEGImage.CompressionQuality
    jpegimage.CompressionQuality := 90;

    JPEGImage.SaveToFile(Filename);
  finally
    JPEGImage.Free;
  end;
end;

procedure CheckImage32(Name: string; image: TImage32);
var
  vfsdata: vfs_file_entry;
  Data: boolean;
  localmodifydate: TDateTime;
  vfs: integer;
begin
  if Name <> '' then
  begin
    if vfs_mod_file_exists('GFX\CoverImages\' + Name) = True then
    begin

      if fileexists(gamepath + '\Data\Mods\' + modpath +
        '\GFX\CoverImages\' + Name) then
      begin
        Data := get_vfs_mod_file('GFX\CoverImages\' + Name, vfsdata);

        GetFileLastWrite(gamepath + '\Data\Mods\' + modpath +
          '\GFX\CoverImages\' + Name, localmodifydate);
        if localmodifydate > vfsdata.file_date then
        begin
          debug('Local file is newer!');
          image.Bitmap.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
            '\GFX\CoverImages\' + Name);
          exit;
        end;

        // vfsdata.file_date
      end;
    end;

    // Check for local copy first
    if vfs_mod_file_exists('GFX\CoverImages\' + Name) = False then
    begin
      // debug('File is not in packfile, checking locally');
      if fileexists(gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages\' +
        Name) then
      begin
        //   debug('It exists! Assigning it');
        image.bitmap.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
          '\GFX\CoverImages\' + Name);
      end;
    end

      //GetImageFromDatabaseimg32('GFX\CoverImages\' + Name,
      //  image, image);
  end
  else
    image.bitmap.Assign(nil);
end;

procedure CheckImage(Name: string; image: TImage);
var
  vfsdata: vfs_file_entry;
  Data: boolean;
  localmodifydate: TDateTime;
  vfs: integer;
begin
  if Name <> '' then
  begin
    if vfs_mod_file_exists('GFX\CoverImages\' + Name) = True then
    begin

      if fileexists(gamepath + '\Data\Mods\' + modpath +
        '\GFX\CoverImages\' + Name) then
      begin
        Data := get_vfs_mod_file('GFX\CoverImages\' + Name, vfsdata);

        GetFileLastWrite(gamepath + '\Data\Mods\' + modpath +
          '\GFX\CoverImages\' + Name, localmodifydate);
        if localmodifydate > vfsdata.file_date then
        begin
          debug('Local file is newer!');
          image.picture.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
            '\GFX\CoverImages\' + Name);
          exit;
        end;

        // vfsdata.file_date
      end;
    end;

    // Check for local copy first
    if vfs_mod_file_exists('GFX\CoverImages\' + Name) = False then
    begin
      // debug('File is not in packfile, checking locally');
      if fileexists(gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages\' +
        Name) then
      begin
        //   debug('It exists! Assigning it');
        image.picture.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
          '\GFX\CoverImages\' + Name);
      end;
    end
    else
      LoadImageFromVFS('GFX\CoverImages\' + Name,
        image.Picture);
  end
  else
    image.picture.Assign(nil);
end;

procedure ResizeImage(srcimage: string; var storevalue: WideString;
  targetfilename: string; generatelarge: Boolean = true; imagepathoverride:
    string = '');
var
  numfiles, t: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  SourceImage: TBitMap32;
  DestImage: TBitmap32;
  newheight: integer;
  newfilename: string;
  smallimage: string;
  labelwasnew: boolean;
  options: TResamplingoptions;
  newname, ext: string;
  imagepath: string;
  inputname: string;
  index: integer;
begin

  options.Resampler := rsKernel;
  options.Kernel := ksLanczos;
  options.KernelMode := kmDynamic;
  numfiles := 0;
  newname := targetfilename;
  (*  if backcover = True then
      newname := format(theband.Name + ' DiscoGraphy %0.3d %s - %s BACK',
        [index + 1, GetPregenReleaseArtist(thegenrelease, thegenrelease.ReleaseArtists),
        thegenrelease.Title])
    else

      newname := format(theband.Name + ' DiscoGraphy %0.3d %s - %s',
        [index + 1, GetPregenReleaseArtist(thegenrelease, thegenrelease.ReleaseArtists),
        thegenrelease.Title]);*)

  if imagepathoverride <> '' then
    imagepath := imagepathoverride
  else
    imagepath := gamepath + '\Data\Mods\' + modpath + '\GFX\CoverImages';
  debug('Performing resize for small image...');
  SourceImage := TBitmap32.Create;
  inputname := srcimage;

  sourceimage.LoadFromFile(inputname);
  DestImage := TBItmap32.Create;
  DestImage.LoadFromFile(inputname);
  ext := '.jpg';
  newfilename := newname + ext;

  debug('Target filename: ' + newfilename);
  newheight := GetProportionalHeight(SourceImage.Height, sourceimage.Width,
    256);
  debug('New height: 256x' + IntToStr(newheight));
  executeresample(DestImage, 256, newheight, options);
  SaveBitmap32ToJPEG(destimage, imagepath + '\' + newfilename);
  storevalue := newfilename;
  smallimage := newfilename;
  sourceimage.Free;
  destimage.Free;
  if generatelarge = True then
  begin
    debug('Performing resize for large image...');
    SourceImage := TBitmap32.Create;
    sourceimage.LoadFromFile(inputname);
    DestImage := TBItmap32.Create;
    DestImage.LoadFromFile(inputname);
    newfilename := ExtractFileName(inputname);
    newfilename := changefileext(newfilename, '');
    newfilename := newname + '_Large' + ext;
    debug('Target filename: ' + newfilename);
    newheight := GetProportionalHeight(SourceImage.Height, sourceimage.Width,
      512);
    debug('New height: 512x' + IntToStr(newheight));
    executeresample(DestImage, 512, newheight, options);
    SaveBitmap32ToJPEG(destimage, imagepath + '\' + newfilename);
    sourceimage.Free;
    destimage.Free;
    // debugnoln('Updating graphics database ... ');
    // updatemodgfx_silent;
    // debug('OK');

    //GetImageFromDatabase('GFX\CoverImages\' + smallimage, Image1.picture);
  end;

end;

end.

