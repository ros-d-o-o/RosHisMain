unit BtrDDF;
{ Delo z DDF }

interface
uses
  Btr,BtrTypes,Classes,DbiTypes,DB,BtrFDesc;

const
  XtrFileInfo  = 'I2C20C64C1|1,2|4';
  XtrFieldInfo = 'I2I2C20C1I2I2C1C1|1,2,3,2 3|4';
  XtrFieldExtInfo = 'I2I2I2|1 2|4';
  XtrIndexInfo = 'I2I2I22I2I2|1,2|4';

type
  XtrNameType = array[1..20] of Char;
  XtrLocType  = array[1..64] of Char;

  { Files }
  XtrFileDataType = packed record
    Xf_Id    : Word;
    Xf_Name  : XtrNameType;
    Xf_Loc   : XtrLocType;
    Xf_Flags : Byte;
  end;

  XtrFileKeyType = packed record
    case Byte of
    0:(Xf_Id    : Word);
    1:(Xf_Name  : XtrNameType);
  end;

  { Fields }
  XtrFieldDataType = packed record
    Xe_Id       : Word;
    Xe_File     : Word;
    Xe_Name     : XtrNameType;
    Xe_DataType : Byte;
    Xe_Offset   : Word;
    Xe_Size     : Word;
    Xe_Dec      : Byte;
    Xe_Flags    : Byte;
  end;

  XtrFieldKeyType = packed record
    case Byte OF
    0:(Xe_Id    : Word);
    1:(Xe_File  : Word);
    2:(Xe_Name  : XtrNameType);
    3:(Xe_File3 : Word;
       Xe_Name3 : XtrNameType);
  end;

  { Ext Fields }
  XtrFieldExtDataType = packed record
    Xe_File     : Word;
    Xe_Field    : Word;
    Xe_DataType : Word;
  end;

  XtrFieldExtKeyType = packed record
    Xe_File     : Word;
    Xe_Field    : Word;
  end;

  { Indexs }
  XtrIndexDataType = packed record
    Xi_File   : Word;
    Xi_Field  : Word;
    Xi_Number : Word;
    Xi_Part   : Word;
    Xi_Flags  : Word;
  end;

  XtrIndexKeyType = packed record
    case Byte OF
    0:(Xi_File   : Word);
    1:(Xi_Field  : Word);
  end;

  { TBtrDDF }
  TBtrDDF = class(TCustomBtrieve)
  private
    FDDFPath     : PathStr;
    FFilePath    : PathStr;
    FSQLSession  : SmallInt;  { za SQL }

    XtrFileData : XtrFileDataType;
    XtrFileKey  : XtrFileKeyType;
    XtrFieldData: XtrFieldDataType;
    XtrFieldKey : XtrFieldKeyType;
    XtrFieldExtData: XtrFieldExtDataType;
    XtrFieldExtKey : XtrFieldExtKeyType;
    XtrIndexData: XtrIndexDataType;
    XtrIndexKey : XtrIndexKeyType;

    XtrField    : TCustomBtrieve;
    XtrFieldExt : TCustomBtrieve;
    XtrIndex    : TCustomBtrieve;

    { table list }
    FTableList  : AddressRec;     { previous table list }
    FShowSysT   : Boolean;
    { index list }
    FIndexList  : AddressRec;
    FIndexListFileId   : Word;           { tekoci FileId }
    { field list }
    FFieldList  : AddressRec;            { zadnji precitani zapis }
    FFieldListFileId   : Word;           { tekoci FileId }

  private
    function FindFileByName(const name:string):Boolean;
    function FindFileById(Id : Word):Boolean;
  protected
    procedure DoAfterOpen;override;
    procedure DoAfterClose;override;
  public
    constructor Create(AOwner: TComponent);override;
    destructor Destroy;override;
    function GetFileLoc(const name:String):PathStr;
    function GetFileId(const name:String):Word;
    function NoOfFields(Id:Word):Word;
    function NoOfIndexs(Id:Word):Word;
    function NoOfSegs(Id:Word):Word;

    function BeginTransaction(LockM : Word) : Integer;
    function EndTransaction:Integer;
    function AbortTransaction:Integer;

    function ExtendedDataType(FileId,FieldId,OrigDT:Word):Byte;

    { table list }
    procedure BeginTableList(SystemTables:Boolean);
    function  NextTableList(var Desc:TBLBaseDesc):Boolean;
    procedure EndTableList;

    { index list }
    procedure BeginIndexList(TableName : string);
    function  NextIndexList(var Name    : string;
                            var Fields  : string;
                            var Options : TIndexOptions):Boolean;
    procedure EndIndexList;

    { field list }
    procedure BeginFieldList(STableName : PChar);
    function  NextFieldList(var BtrFD : TBtrFieldDesc):Boolean;
    procedure EndFieldList;

    procedure InitDesc(FileId : Word;
                       var NoOfF:Word;var NoOfS,NoOfI:Byte;
                       var FieldD:PBtrFieldDescList;
                       var IndexD:PBtrIndexDescList);

    procedure InitFieldDesc(FileId : Word;
                            var NoOfF:Word;
                            var FieldD:PBtrFieldDescList);

    function AddIndex(FileId : Word; PosBlock:Pointer;
                      var NewIndexDesc:IDXDesc;
                      const TableName : string):Integer;
    function DeleteIndex(FileId : Word; PosBlock:Pointer;
                         const IndexName : String;
                         const TableName : string):Integer;

    { delo z DDF v celoti }
    procedure CreateNew(const FiLoc:String;WriteOver:Boolean);
    { kreira novi DDF - brez odpiranja }

    property DDFPath : PathStr read FDDFPath write FDDFPath;
    property FilePath : PathStr read FFilePath write FFilePath;
    property SQLSession : SmallInt read FSQLSession write FSQLSession; { za SQL }
  published
    property Active;
    property Path;
    property Status;
  end;

  function IsBtrieveDDF(const Name:String):Boolean;

implementation

uses
  SysUtils,BtrConst,BtrErr,BtrApiW,BtrProcs;

function IsBtrieveDDF(const Name:String):Boolean;
begin
  IsBtrieveDDF := (Length(Name)>=8) and
                  (UpperCase(Copy(Name,Length(Name)-7,8))='FILE.DDF');
end;

(*****************************************************************************)
constructor TBtrDDF.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  AutoCreate := False;      { Datoteka mora obstajati }
  FSQLSession := -1;        { za SQL - session ni odprta }
  SetDataBuf(@XtrFileData);
  SetKeyBuf(@XtrFileKey);
end;

destructor TBtrDDF.Destroy;
begin
  Close;
  inherited;
end;

procedure TBtrDDF.DoAfterOpen;
var
  FieldExtPath : string;
begin
  { inicializiramo FDDFPath }
  FDDFPath := ExtractFilePath(Path);  { izlocimo direktorij }
  XtrField := TCustomBtrieve.Create(Self);
  XtrField.Init(GetFileLoc('X$Field'),XtrFieldData,XtrFieldKey,XtrFieldInfo);
  FieldExtPath := FDDFPath+'FIELDEXT.DDF';
  if FileExists(FieldExtPath) then
    begin
      XtrFieldExt := TCustomBtrieve.Create(Self);
      XtrFieldExt.Init(FieldExtPath,XtrFieldExtData,XtrFieldExtKey,XtrFieldExtInfo);
    end;
  XtrIndex := TCustomBtrieve.Create(Self);
  XtrIndex.Init(GetFileLoc('X$Index'),XtrIndexData,XtrIndexKey,XtrIndexInfo);
end;

procedure TBtrDDF.DoAfterClose;
begin
  XtrField.Close;
  XtrIndex.Close;
end;

function TBtrDDF.FindFileByName(const name:String):Boolean;
var
  TmpKey : Byte;
begin
  TmpKey := CurKey;
  SetKey(1);
  with XtrFileKey do
    begin
      Xf_Name := '                    ';
      Move(name[1],Xf_Name,Length(name));
    end;
  GetEqual(blNoLock);
  FindFileByName := Found;
  SetKey(TmpKey);
end;

function TBtrDDF.FindFileById(Id : Word):Boolean;
var
  TmpKey : Byte;
begin
  TmpKey := CurKey;
  SetKey(0);
  XtrFileKey.Xf_Id := Id;
  GetEqual(blNoLock);
  FindFileById := Found;
  SetKey(TmpKey);
end;

procedure TBtrDDF.CreateNew(const FiLoc:String;WriteOver:Boolean);
{ kreira novi DDF - brez odpiranja }
begin
  if FileExists(FiLoc) and not WriteOver then
    Exit;
  CheckInactive;

  { inicializiramo FDDFPath }
  FDDFPath := ExtractFilePath(FiLoc);  { izlocimo direktorij }

  XtrField := TCustomBtrieve.Create(Self);
  XtrField.Path      := FDDFPath+'\FIELD.DDF';
  XtrField.FileInfo  := XtrFieldInfo;
  XtrField.WriteOver := True;
  XtrField.CreateFile;

  XtrIndex := TCustomBtrieve.Create(Self);
  XtrIndex.Path      := FDDFPath+'\INDEX.DDF';
  XtrIndex.FileInfo  := XtrIndexInfo;
  XtrIndex.WriteOver := True;
  XtrIndex.CreateFile;

  Path      := FiLoc;
  FileInfo  := XtrFileInfo;
  Self.WriteOver := True;
  CreateFile;
end;

function TBtrDDF.GetFileLoc(const name:String):PathStr;
var
  fname : PathStr;
begin
  if FindFileByName(name) then
    begin
      { iz imena izlocimo presledke }
      fname := Trim(XtrFileData.Xf_Loc);
      if ExtractFilePath(fname)='' then { ce direktorij ni podatn }
        GetFileLoc := FDDFPath+fname { dodamo sistemskega }
      else
        GetFileLoc := fname;
    end
  else
    GetFileLoc := ''; { neznano ime }
end;

function TBtrDDF.GetFileId(const name:String):Word;
begin
  if FindFileByName(name) then
    GetFileId := XtrFileData.Xf_Id
  else
    GetFileId := 0; { neznano ime }
end;

function TBtrDDF.NoOfFields(Id:Word):Word;
var
  TmpKey : Byte;
  NoOfF  : Word;
begin
  TmpKey := XtrField.CurKey;
  XtrField.SetKey(1);   { po Id tabele }
  NoOfF := 0;
  XtrFieldKey.Xe_File := Id;
  XtrField.GetEqual(blNoLock);
  WHILE not XtrField.EOF and (XtrFieldData.Xe_File=Id) do
    begin
      Inc(NoOfF);
      XtrField.GetNext(blNoLock);
    end;
  XtrField.SetKey(TmpKey);
  NoOfFields := NoOfF;
end;

function TBtrDDF.NoOfIndexs(Id:Word):Word;
var
  TmpKey : Byte;
  NoOfI  : Word;
  CurI   : Word;
begin
  TmpKey := XtrIndex.CurKey;
  XtrIndex.SetKey(0);   { po Id tabele }
  NoOfI := 0;
  XtrIndexKey.Xi_File := Id;
  XtrIndex.GetEqual(blNoLock);
  if XtrIndex.Found then
    begin
      WHILE not XtrIndex.EOF and (XtrIndexData.Xi_File=Id) do
        begin
          Inc(NoOfI);
          CurI := XtrIndexData.Xi_Number;
          WHILE not XtrIndex.EOF and (XtrIndexData.Xi_File=Id) and
            (XtrIndexData.Xi_Number=CurI) do
            begin
              XtrIndex.GetNext(blNoLock);
            end;
        end;
    end;
  NoOfIndexs := NoOfI;
  XtrIndex.SetKey(TmpKey);
end;

function TBtrDDF.NoOfSegs(Id:Word):Word;
var
  TmpKey : Byte;
  NoOfS  : Word;
begin
  TmpKey := XtrIndex.CurKey;
  XtrIndex.SetKey(0);   { po Id tabele }
  NoOfS := 0;
  XtrIndexKey.Xi_File := Id;
  XtrIndex.GetEqual(blNoLock);
  if XtrIndex.Found then
    begin
      WHILE not XtrIndex.EOF and (XtrIndexData.Xi_File=Id) do
        begin
          Inc(NoOfS);
          XtrIndex.GetNext(blNoLock);
        end;
    end;
  NoOfSegs := NoOfS;
  XtrIndex.SetKey(TmpKey);
end;

procedure TBtrDDF.BeginTableList(SystemTables:Boolean);
begin
  FTableList := 0;
  FShowSysT  := SystemTables;
end;

function  TBtrDDF.NextTableList(var Desc:TBLBaseDesc):Boolean;
var
  TmpPos : AddressRec;
  TmpKey : Byte;

  function IsSysT:Boolean;
  begin
    IsSysT := (XtrFileData.Xf_Name = 'X$File              ') OR
              (XtrFileData.Xf_Name = 'X$Field             ') OR
              (XtrFileData.Xf_Name = 'X$Index             ') OR
              (XtrFileData.Xf_Name = 'X$Attrib            ') OR
              (XtrFileData.Xf_Name = 'X$View              ');
  end;

begin
  NextTableList := False;
  { zapomnimo si tekoco pozicijo in kljuc }
  TmpKey := CurKey;
  GetPos(TmpPos);
  CurKey := 1;
  if FTableList = 0 then { prvic }
    begin
      First;
    end
  else
    begin
      SetPos(FTableList);
      Next;
    end;

  if not FShowSysT then
    WHILE not Self.EOF and IsSysT do
      Next;

  if not Self.EOF then
    begin
      GetPos(FTableList);
      NextTableList := True;
      with Desc,XtrFileData do
        begin
          StrPCopy(szName,Trim(Xf_Name));   { Table name(No extension or Dir) }
          StrPCopy(szFileName,Trim(Xf_Loc));{ File name }
          StrPCopy(szExt,'');         { File extension } { ne damo ekstenzije !}
          StrPCopy(szType,'Btrieve'); { Driver type }
          dtDate     := 0;            { Date on the table }
          tmTime     := 0;            { Time on the table }
          iSize      := 0;            { Size in bytes }
          bView      := False;        { if this a view }
        end;
    end;
  { obnovimo kljuc in pozicijo }
  CurKey := TmpKey;
  SetPos(TmpPos);
end;

procedure TBtrDDF.EndTableList;
begin
  FTableList := 0;
end;

{ field list }
procedure TBtrDDF.BeginFieldList(STableName : PChar);
begin
  FFieldListFileId  := GetFileId(StrPas(STableName)); { tekoci FileId }
  FFieldList := 0;
end;

function TBtrDDF.NextFieldList(var BtrFD : TBtrFieldDesc):Boolean;
var
  TmpPos  : AddressRec;
  TmpKey  : Byte;

begin
  NextFieldList := False;
  if FFieldListFileId = 0 then { neznana tabela }
    Exit;

  { zapomnimo si tekoco pozicijo in kljuc }
  TmpKey := XtrField.CurKey;
  XtrField.GetPos(TmpPos);
  XtrField.SetKey(1);    { po FileId }

  if FFieldList = 0 then { prvic }
    begin
      XtrFieldKey.Xe_File := FFieldListFileId;
      XtrField.GetEqual(blNoLock);
    end
  else
    begin
      XtrField.SetPos(FFieldList);
      XtrField.GetNext(blNoLock);
    end;

  if not XtrField.EOF and (XtrFieldData.Xe_File=FFieldListFileId) then
    begin
      with BtrFD,XtrFieldData do
        begin
          Name     := Trim(Xe_Name);
          if XtrFieldExt<>nil then
            DataType := ExtendedDataType(Xe_File,Xe_Id,Xe_DataType)
          else
            DataType := Xe_DataType;
          Offset   := Xe_Offset;
          Size     := Xe_Size;
          Dec      := Xe_Dec;
          Flags    := Xe_Flags;
        end;
      XtrField.GetPos(FFieldList);
      NextFieldList := True;
    end
  else
    FFieldListFileId := 0; { preprecimo ponoven prehod }

  { obnovimo kljuc in pozicijo }
  XtrField.CurKey := TmpKey;
  XtrField.SetPos(TmpPos);
end;

procedure TBtrDDF.EndFieldList;
begin
  FFieldList := 0;
end;

{ index list }
procedure TBtrDDF.BeginIndexList(TableName : string);
begin
  FIndexListFileId  := GetFileId(TableName); { tekoci FileId }
  FIndexList := 0;
end;

function TBtrDDF.NextIndexList(var Name    : string;
                               var Fields  : string;
                               var Options : TIndexOptions):Boolean;
var
  TmpPos  : AddressRec;
  TmpKey  : Byte;
  TmpPos1 : AddressRec;
  TmpKey1 : Byte;
  sestavljen : Boolean;
  CurI    : Word;
  imep    : String[20];

begin
  NextIndexList := False;
  if FIndexListFileId = 0 then { neznana tabela }
    Exit;

  { zapomnimo si tekoco pozicijo in kljuc }
  TmpKey := XtrIndex.CurKey;
  XtrIndex.GetPos(TmpPos);
  XtrIndex.SetKey(0);   { po Id tabele }

  TmpKey1 := XtrField.CurKey;
  XtrField.GetPos(TmpPos1);
  XtrField.SetKey(0);   { po Id polja }

  if FIndexList = 0 then { prvic }
    begin
      XtrIndexKey.Xi_File := FIndexListFileId;
      XtrIndex.GetEqual(blNoLock);
    end
  else
    begin
      XtrIndex.SetPos(FIndexList);
    end;

  if not XtrIndex.EOF and (XtrIndexData.Xi_File=FIndexListFileId) then
    begin
      sestavljen := False; { zaenkrat ni sestavljen kljuc }
      CurI := XtrIndexData.Xi_Number;
      Options := [];
      Fields  := '';
      WHILE not XtrIndex.EOF and (XtrIndexData.Xi_File=FIndexListFileId) and
        (XtrIndexData.Xi_Number=CurI) do
        begin
          if Fields = '' then { prvic - poberemo opcije indeksa }
            with XtrIndexData do begin
              if CurI=0 then { primarni kljuc }
                Include(Options, ixPrimary);
              if (Xi_Flags and 1)=0 then { ni duplicate }
                Include(Options, ixUnique);
              if (Xi_Flags and $40)<>0 then { descending }
                Include(Options, ixDescending);
              if (Xi_Flags and $20)<>0 then { case insensitive }
                Include(Options, ixCaseInsensitive);
              if (Xi_Flags and $400)<>0 then { ima ACS }
                Include(Options, ixCaseInsensitive);
            end;
          { pri ACS dodamo CaseInsensitive }
          if (XtrIndexData.Xi_Flags and $20)<>0 then { ima ACS }
            Include(Options, ixCaseInsensitive);
          { dodamo ime polja }
          XtrFieldKey.Xe_Id := XtrIndexData.Xi_Field;
          XtrField.GetEqual(blNoLock);
          if XtrField.Found then { nasli }
            begin
              imep[0] := #20;
              Move(XtrFieldData.Xe_Name[1],imep[1],20);
              imep := Trim(imep);
            end
          else
            imep := '??';
          if Fields='' then { prvic }
            Fields := imep
          else
            begin
              Fields := Fields+';'+imep;
              sestavljen := True;
            end;
          XtrIndex.Next;
        end;

      { podatki o imenu }
      if sestavljen then { sestavljeni kljuc - vrnemo stevilko }
        Name := '@'+Trim(IntToStr(CurI))
      else
        Name := imep;  { vzamemo ime }

      XtrIndex.GetPos(FIndexList);
      NextIndexList := True;
    end
  else
    FIndexListFileId := 0; { preprecimo ponoven prehod }

  { obnovimo kljuc in pozicijo }
  XtrIndex.CurKey := TmpKey;
  XtrIndex.SetPos(TmpPos);
  XtrField.CurKey := TmpKey1;
  XtrField.SetPos(TmpPos1);
end;

procedure TBtrDDF.EndIndexList;
begin
  FIndexList := 0;
end;

procedure TBtrDDF.InitDesc(FileId : Word;
                           var NoOfF:Word;var NoOfS,NoOfI:Byte;
                           var FieldD:PBtrFieldDescList;
                           var IndexD:PBtrIndexDescList);
var
  TmpKey : Byte;
  i : Word;
  { za sort }
  sorted : Boolean;
  TmpD   : TBtrIndexDesc;

function FindFieldNo(FieldId:Word):Word;
var
  i : Integer;
begin
  FOR i:=0 TO NoOfF-1 do
    if FieldD^[i].FieldId=FieldId then
      begin
        FindFieldNo := i;
        Exit;
      end;
  FindFieldNo := 0;
end;

begin
  { polja }
  NoOfF  := NoOfFields(FileId);  { stevilo polj }
  FieldD := AllocMem(NoOfF * SizeOf(TBtrFieldDesc));
  { se enkrat skozi }
  TmpKey := XtrField.CurKey;
  XtrField.SetKey(1);   { po Id tabele }
  XtrFieldKey.Xe_File := FileId;
  XtrField.GetEqual(blNoLock);
  i := 0;
  WHILE not XtrField.EOF and (XtrFieldData.Xe_File=FileId) do
    begin
      with FieldD^[i],XtrFieldData do
        begin
          Name     := Trim(Xe_Name);
          if XtrFieldExt<>nil then
            DataType := ExtendedDataType(Xe_File,Xe_Id,Xe_DataType)
          else
            DataType := Xe_DataType;
          Offset   := Xe_Offset;
          Size     := Xe_Size;
          Dec      := Xe_Dec;
          Flags    := Xe_Flags;
          FieldId  := Xe_Id;
        end;
      Inc(i);
      XtrField.GetNext(blNoLock);
    end;
  XtrField.SetKey(TmpKey);

  { kljuci }
  NoOfS := NoOfSegs(FileId);
  IndexD := AllocMem(NoOfS * SizeOf(TBtrIndexDesc));
  { se enkrat skozi }
  TmpKey := XtrIndex.CurKey;
  XtrIndex.SetKey(0);   { po Id tabele }
  i := 0;
  XtrIndexKey.Xi_File := FileId;
  XtrIndex.GetEqual(blNoLock);
  if XtrIndex.Found then
    begin
      WHILE not XtrIndex.EOF and (XtrIndexData.Xi_File=FileId) do
        begin
          with IndexD^[i],XtrIndexData do
            begin
              Number := Xi_Number;
              Part   := Xi_Part;
              Field  := FindFieldNo(Xi_Field);
              Flags  := Xi_Flags;
            end;
          Inc(i);
          XtrIndex.GetNext(blNoLock);
        end;
    end;
  XtrIndex.SetKey(TmpKey);
  { sortiramo podatke o kljucih - mogoce ni potrebno ? }
  if NoOfS>1 then { samo ce je vec kot eno polje }
  REPEAT
    Sorted := True;
    FOR i:=0 TO NoOfS-2 do  { buble sort }
      if (IndexD^[i].Number>IndexD^[i+1].Number) OR
        ((IndexD^[i].Number=IndexD^[i+1].Number) and
         (IndexD^[i].Part>IndexD^[i+1].Part)) then
        begin
          sorted := False;
          TmpD := IndexD^[i];
          IndexD^[i]   := IndexD^[i+1];
          IndexD^[i+1] := TmpD;
        end;
  UNTIL Sorted;

  { ugotovimo stevilo kljucev }
  NoOfI := 0;
  if NoOfS > 0 then
    begin
      NoOfI := 1;
      TmpKey := IndexD^[0].Number;  { tekoci kljuc }
      FOR i:=0 TO NoOfS-1 do
        if IndexD^[i].Number<>TmpKey then { novi kljuc }
          begin
            Inc(NoOfI);
            TmpKey := IndexD^[i].Number;  { novi tekoci kljuc }
          end;
    end;
end;

procedure TBtrDDF.InitFieldDesc(FileId : Word;
                            var NoOfF:Word;
                            var FieldD:PBtrFieldDescList);
var
  TmpKey : Byte;
  i : Word;

begin
  { polja }
  NoOfF  := NoOfFields(FileId);  { stevilo polj }
  FieldD := AllocMem(NoOfF * SizeOf(TBtrFieldDesc));
  { se enkrat skozi }
  TmpKey := XtrField.CurKey;
  XtrField.SetKey(1);   { po Id tabele }
  XtrFieldKey.Xe_File := FileId;
  XtrField.GetEqual(blNoLock);
  i := 0;
  WHILE not XtrField.EOF and (XtrFieldData.Xe_File=FileId) do
    begin
      with FieldD^[i],XtrFieldData do
        begin
          Name     := Trim(Xe_Name);
          if XtrFieldExt<>nil then
            DataType := ExtendedDataType(Xe_File,Xe_Id,Xe_DataType)
          else
            DataType := Xe_DataType;
          Offset   := Xe_Offset;
          Size     := Xe_Size;
          Dec      := Xe_Dec;
          Flags    := Xe_Flags;
          FieldId  := Xe_Id;
        end;
      Inc(i);
      XtrField.GetNext(blNoLock);
    end;
  XtrField.SetKey(TmpKey);
end;

function TBtrDDF.AddIndex(FileId : Word; PosBlock:Pointer;
                          var NewIndexDesc:IDXDesc;
                          const TableName : string):Integer;
var
  NoOfFields  : Word;
  NoOfSegs,NoOfIndexs : Byte;
  FieldDesc  : PBtrFieldDescList;
  IndexDesc  : PBtrIndexDescList;
  IdxFlags    : Word;

  CreIdxSpec  : MaxSpecification;
  CreSpecSize : Integer;
  Dummy       : Integer;

  i           : Integer;
  je_aktivna  : Boolean;
  TmpBaza     : TCustomBtrieve;

begin
  je_aktivna := FileId<>0;
  TmpBaza := nil;

  if not je_aktivna then { tabela se ni odprta }
    begin
      TmpBaza := TCustomBtrieve.Create(Self);
      TmpBaza.Path := GetFileLoc(TableName);
      if TmpBaza.Path='' then { neznana tabela - ni mozno ? }
        begin
          TmpBaza.Free;
          Result := 12;
          Exit;
        end
      else
        begin
          TmpBaza.Open;
          if TmpBaza.Status<>0 then
            begin
              Result := TmpBaza.Status;
              TmpBaza.Free;
              Exit;
            end
        end;
      PosBlock := TmpBaza.PosBlock;
      FileId   := GetFileId(TableName);
    end;

  InitDesc(FileId,NoOfFields,NoOfSegs,NoOfIndexs,FieldDesc,IndexDesc);

  { kreiramo osnovne flage }

  IdxFlags := 0;
  with NewIndexDesc do
    begin
      if not bUnique then
        IdxFlags := IdxFlags OR 1; { duplicate }

      IdxFlags := IdxFlags OR 2;   { modifiable }

      if bDescending then
        IdxFlags := IdxFlags OR $40;
    end;

  { kreiramo informacijo o kljucu }
  for i:=1 to NewIndexDesc.iFldsInKey do
    begin
      with XtrIndexData,NewIndexDesc,
           FieldDesc^[NewIndexDesc.aiKeyFld[i-1]-1] do
        begin
          Xi_File   := FileId;
          Xi_Field  := FieldId;
          Xi_Number := NoOfIndexs;
          Xi_Part   := i-1;
          Xi_Flags  := IdxFlags;
          { popravimo atribute }
          if i<>iFldsInKey then { segment kljuca }
            Xi_Flags := Xi_Flags OR $10;  { segmented }
          if DataType >= 2 then { extended tip }
            Xi_Flags := Xi_Flags OR $100; { extended }
          if DataType = 1 then { binary tip }
            Xi_Flags := Xi_Flags OR $04;  { binary }

          { informacija za create }
          with CreIdxSpec.KeySpec[i-1] do
            begin
              KeyPos     := Offset+1; { key position : 1..n }
              KeyLen     := Size;     { key length }
              KeyFlags   := Xi_Flags; { key flags }
              NumKey     := 0;        { # of keys - only for Status, Create: 0 }
              if DataType>=2 then { extended data type }
                ExtKeyType := DataType  { extended key type }
              else
                ExtKeyType := 0;        { stari key type }
              NullVal    := #0;       { null value }
              Reserved   := 0;        { should be 0 }
            end;
        end;
      XtrIndex.Insert;
    end;

  { kreiramo kljuc v bazi }
  CreSpecSize := NewIndexDesc.iFldsInKey*16; { velikost data buf }
  Dummy := 0;
  Result := Btrv (bcCreateSupIdx, PosBlock^, CreIdxSpec.KeySpec,
                  CreSpecSize, Dummy, {SizeOf(Dummy),} 0);
  if not je_aktivna then
    TmpBaza.Free;
end;

function TBtrDDF.DeleteIndex(FileId : Word; PosBlock:Pointer;
                             const IndexName : String;
                             const TableName : String):Integer;
var
  NoOfFields  : Word;
  NoOfSegs,NoOfIndexs : Byte;
  FieldDesc  : PBtrFieldDescList;
  IndexDesc  : PBtrIndexDescList;

  Dummy       : Integer;
  IndexNo     : Byte;
  je_aktivna  : Boolean;
  TmpKey      : Byte;
  TmpBaza     : TCustomBtrieve;
  brisano     : Boolean;

function GetKeyNoByName(const name:String):Byte;
var
  i : Word;
  j : Byte;

function NumberName(const num:String):Byte;
var
  Code : Integer;
begin
   Val(num,Result,Code);
end;

function IsNumber(const num:String):Boolean;
var
  i : Integer;
begin
  IsNumber := False;
  if not (num[1] IN ['-','0'..'9']) then
    Exit;
  FOR i:=2 TO Length(num) do
    if not (num[i] IN ['0'..'9']) then
      Exit;
  IsNumber := True;
end;

begin
  Result := 0;
  if name='' then
    Exit;
  if name[1]='@' then { oznaka sestavljenega kljuca }
    Result := NumberName(System.Copy(name,2,999))
  else if IsNumber(name) then
    Result := NumberName(name)
  else
    begin
      { poiscemo stevilko polja s tem imenom }
      if NoOfFields>0 then
        FOR i:=0 TO NoOfFields-1 do
          if FieldDesc^[i].Name = name then
            begin
              { poiscemo singelton kljuc, ki uporablja to polje }
              if NoOfSegs>0 then
                FOR j:=0 TO NoOfSegs-1 do
                  with IndexDesc^[j] do
                    if (Field = i) and (Part=0) and
                      ((j=(NoOfSegs-1)) OR (IndexDesc^[j+1].Number<>Number)) then
                      begin
                        Result := Number;
                        Exit;
                      end;
            end;
    end;
end;

begin
  je_aktivna := FileId<>0;
  TmpBaza := nil;

  if not je_aktivna then { tabela se ni odprta }
    begin
      TmpBaza := TCustomBtrieve.Create(Self);
      TmpBaza.Path := GetFileLoc(TableName);
      if TmpBaza.Path='' then { neznana tabela - ni mozno ? }
        begin
          TmpBaza.Free;
          Result := 12;
          Exit;
        end
      else
        begin
          TmpBaza.Open;
          if TmpBaza.Status<>0 then
            begin
              Result := TmpBaza.Status;
              TmpBaza.Free;
              Exit;
            end
        end;
      PosBlock := TmpBaza.PosBlock;
      FileId   := GetFileId(TableName);
    end;

  InitDesc(FileId,NoOfFields,NoOfSegs,NoOfIndexs,FieldDesc,IndexDesc);

  IndexNo := GetKeyNoByName(IndexName);

  { pobrisemo definicije za podani indeks in prestevilcimo vecje }
  brisano := False; { kontrola kljuca }
  TmpKey := XtrIndex.CurKey;
  XtrIndex.SetKey(0);   { po Id tabele }
  XtrIndexKey.Xi_File := FileId;
  XtrIndex.GetEqual(blNoLock);
  if XtrIndex.Found then
    begin
      WHILE not XtrIndex.EOF and (XtrIndexData.Xi_File=FileId) do
        begin
          if XtrIndexData.Xi_Number = IndexNo then
            begin
              XtrIndex.Delete;
              brisano := True;
            end
          else if XtrIndexData.Xi_Number > IndexNo then
            begin
              Dec(XtrIndexData.Xi_Number);
              XtrIndex.Update;
            end;
          XtrIndex.GetNext(blNoLock);
        end;
    end;
  XtrIndex.SetKey(TmpKey);

  if not brisano then { napacen kljuc }
    Result := beINVALID_KEYNUMBER
  else
    begin
      { odstranimo kljuc v bazi }
      Dummy := 0;
      Result := Btrv (bcDropSupIdx, PosBlock^, Dummy,
                      Dummy, Dummy, {SizeOf(Dummy),} IndexNo);
    end;

  if not je_aktivna then
    TmpBaza.Free;
end;

function TBtrDDF.ExtendedDataType(FileId,FieldId,OrigDT:Word):Byte;
begin
  Result := 0;
  if XtrFieldExt<>nil then
    begin
      with XtrFieldExtKey do
        begin
          Xe_File  := FileId;
          Xe_Field := FieldId;
        end;
      XtrFieldExt.GetEqual(blNoLock);
      if XtrFieldExt.Found then
        Result := XtrFieldExtData.Xe_DataType and $FF
      else
        Result := OrigDT;
    end;
end;

function TBtrDDF.BeginTransaction(LockM : Word) : Integer;
begin
  Result := BtrProcs.BeginTransaction(LockM);
end;

function TBtrDDF.EndTransaction:Integer;
begin
  Result := BtrProcs.EndTransaction;
end;

function TBtrDDF.AbortTransaction:Integer;
begin
  Result := BtrProcs.AbortTransaction;
end;



end.
