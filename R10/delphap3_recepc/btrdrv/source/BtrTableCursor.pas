unit BtrTableCursor;

interface
uses
  BtrCursor, Btr, BtrDDF, DB, BtrTypes;

type
  BlobListType = class;

  TBtrTableCursor = class(TBtrCursor)
  protected
    FTable : TCustomBtrieve;          { tabela }
    FDDFId : Word;                    { Id iz DDF }

    { podatki o tekocem kljucu }
    FCKFirstSeg : Byte;        { indeks prvega segmenta tekocega kljuca }
    FCKNumSegs  : Byte;        { stevilo segmentov tekocega kljuca }

    { za range }
    FRangeBuf   : PChar;       { vmesnik za robne kljuce -
                                 FStartKey kaze na zacetek,
                                 FEndKey kaze na sredino vmesnika }
    FRgnType    : Byte;        { 0 - ni regije, $FF - zacetek in konec enaka }
                               { 1 - samo zacetek, 2 - samo konec, 3 - oboje }
    FStartKey   : PChar;
    FStartIncl  : Boolean;
    FStartFCnt  : Byte;

    FEndKey     : PChar;
    FEndIncl    : Boolean;
    FEndFCnt    : Byte;

    { za BLOB-e }
    BlobPosi    : AddressRec;   { pozicija zapisa za tekoci BLOB }
    BlobList    : BlobListType; { seznam blokov za insert }

    procedure InitFileDesc;
    function  TestKeyInRange(Key:PChar;Kind:Byte):Integer;
    procedure SetCKInfo(NewKey:Byte);

    function  InternalGet(Buffer:PChar;Ukaz:Word;WithLock:Boolean):Integer;override;

    procedure PrepareKeyBuf(FieldCount:Integer;Buf:PChar;KeyBuf:PChar;
                            SkipRangeFields:Boolean);
    function  InitKeyBuffer(Buffer: PChar): PChar;
    function  TestPartialKey(Key1,Key2:PChar;FieldNo,PartialKeyLen:Integer):Integer;
    function  InternalOpen(const Path:string;Id:Word):Integer;
    procedure InternalClose;
    function  InternalSwitchToIndex(KeyNo:Byte):Integer;
    procedure PrepareRangeKey(Buf:PChar;FieldCount:Byte;Key:PChar;Start:Boolean);
    procedure PrepareRangeKey1(FieldCount:Byte;Key:PChar;Start:Boolean);

    procedure AllocateRangeBuf;
    procedure DestroyRangeBuf;

    procedure DestroyBlobList;
  public
    constructor Create(DDF:TBtrDDF);override;
    destructor  Destroy;override;

    function Open(const TableName,IndexName:string):Integer;override;

    function GetRecordForKey(FieldCount,PartialKeyLen:Integer;
                             Buf,ResBuf:PChar;
                             SkipRangeFields:Boolean):Integer;override;
    function SetToKey(SearchCond:Word;FieldCount:Integer;Buf:PChar;SkipRangeFields:Boolean):Integer;override;

    function CloneCursor(var NewCursor:TBtrCursor):Integer;override;
    function SetToCursor(Source:TBtrCursor):Integer;override;

    function GetBookmark(Buffer:PChar):Integer;override;
    function SetToBookmark(Buffer:PChar):Integer;override;

    function ModifyRecord(Buffer:PChar):Integer;override;
    function InsertRecord(Buffer:PChar):Integer;override;
    function DeleteRecord:Integer;override;

    procedure UnlockRecord;override;

    function  GetExactRecordCount(var RecCo:Integer):Integer;override;

    procedure GetIndexInfo(var IndexFieldCount: Integer;var IndexFieldMap:DBIKey;
                           var CaseInsensitive:Boolean;var KeyLen:Word);override;
    function  SwitchToIndex(const IndexName:string):Integer;override;


    function  SetRange(KeyItself,SameKey : Boolean;
      StartFieldCount:Byte;StartKey:PChar;StartInclusive:Boolean;
      EndFieldCount:Byte;EndKey:PChar;EndInclusive:Boolean):Integer;override;
    function  ResetRange:Integer;override;
    function  NoOfRangeFields:Integer;override; { vrne stevilo polj v kjucu ranga }

    function OpenBlob(Buffer:PChar;OpenMode:DbiOpenMode;State:TDataSetState):Integer;override;
    function FreeBlob:Integer;override;
    function GetBlob(Position : Integer; NoOfBytes : Integer;
                     P : Pointer; var Readed : Integer):Integer;override;
    function PutBlob(Position : LongInt; NoOfBytes : Integer;
                     P : Pointer):Integer;override;
    function TruncateBlob(Position : Integer):Integer;override;
    function GetBlobSize(var BlobSize : Integer):Integer;override;

    property Table:TCustomBtrieve read FTable;
    property DDFId : Word read FDDFId;

    property CKFirstSeg : Byte read FCKFirstSeg; { indeks prvega segmenta tekocega kljuca }
    property CKNumSegs  : Byte read FCKNumSegs;  { stevilo segmentov tekocega kljuca }
  end;

  { za delo z blobi }
  PtrElBlobListType = ^ElBlobListType;
  ElBlobListType = record
    Size   : LongInt;
    Offset : LongInt;
    Buff   : Pointer;
    Next   : PtrElBlobListType;
  end;

  BlobListType = class
    First : PtrElBlobListType;
    constructor Create;
    destructor Destroy;override;
    function Add(Si,Off:LongInt;Bu:Pointer):Integer;
    function Read(Position : LongInt; NoOfBytes : LongInt;
                  P : Pointer; VAR Readed : LongInt):Integer;
    function BlobSize:LongInt;
    function Insert(Cursor:TBtrTableCursor):Integer;
    function Update(Cursor:TBtrTableCursor):Integer;
  end;

implementation
uses
  BtrConst, BtrFDesc, BtrAPIW, Classes;

constructor TBtrTableCursor.Create(DDF:TBtrDDF);
begin
  inherited Create(DDF);
  FTable := TCustomBtrieve.Create(nil);
end;

destructor TBtrTableCursor.Destroy;
begin
  FTable.Free;
  InternalClose;
  inherited Destroy;
end;

procedure TBtrTableCursor.InternalClose;
begin
  FFileDesc.ClearDesc;  { deinicializacija definicije polj }
  DestroyRangeBuf;
  DestroyBlobList;
end;

procedure TBtrTableCursor.InitFileDesc;
var
  NoOfF:Word;
  NoOfS,NoOfI:Byte;
  FieldD:PBtrFieldDescList;
  IndexD:PBtrIndexDescList;
begin
  FDDF.InitDesc(FDDFId,NoOfF,NoOfS,NoOfI,FieldD,IndexD);
  FileDesc.SetData(Table.RecLen,SizeOf(AddressRec),NoOfF,FieldD,NoOfS,NoOfI,IndexD);
end;

function TBtrTableCursor.Open(const TableName,IndexName:string):Integer;
var
  Path : string;
  Id   : Word;
begin
  Path := FDDF.GetFileLoc(TableName);
  if Path='' then
    Result := 12
  else
    begin
      Id := DDF.GetFileId(TableName);
      Result := InternalOpen(Path,Id);
      if Result=0 then
        SwitchToIndex(IndexName);
    end;
end;

function TBtrTableCursor.InternalOpen(const Path:string;Id:Word):Integer;
begin
  Table.Path := Path;
  FDDFId := Id;
  Table.Open;
  Result := Table.Status;
  if Result=0 then
    begin
      InitFileDesc;
      SetCKInfo(Table.CurKey);
    end;
end;

function TBtrTableCursor.TestKeyInRange(Key:PChar;Kind:Byte):Integer;
var
  Cmp : Integer; { rezultat primerjave }
begin
  Result := 0;
  if FRgnType = $FF then { spodnja in zgornja meja sta enaki }
    begin
      { uporabimo hitrejso funkcijo }
      if not FileDesc.EqualKey(Key,FStartKey,FCKFirstSeg,FStartFCnt) then
        Result := beEND_OF_FILE;
    end
  else
    begin
      if (Kind and 1) <> 0 then { test zgornje meje }
        begin
          Cmp := FileDesc.CompareKey(Key,FStartKey,FCKFirstSeg,FStartFCnt);
          if (Cmp<0) or ((Cmp=0) and not FStartIncl) then  { ni v mejah }
            begin
              Result := beEND_OF_FILE;
              Exit;
            end;
        end;
      if (Kind AND 2) <> 0 then { test spodnje meje }
        begin
          Cmp := FileDesc.CompareKey(Key,FEndKey,FCKFirstSeg,FEndFCnt);
          if (Cmp>0) or ((Cmp=0) and not FEndIncl) THEN  { ni v mejah }
            Result := beEND_OF_FILE;
        end;
    end;
end;

function TBtrTableCursor.InternalGet(Buffer:PChar;Ukaz:Word;WithLock:Boolean):Integer;
var
  ChkType : Byte;
  Posi    : AddressRec;
  BUkaz   : Word; { ukaz za Btrieve }
begin
  { prekodiramo ukaz in postavimo ChkType }
  case Ukaz of
  { Current }
  0 : begin
        Result := Table.GetPosition(Posi);
        if Result<>0 then
          Exit;
        BUkaz := 0; { sluzi kot kriterij zaklepanja }
        ChkType := 3;
      end;
  { First }
  1 : begin
        if (FRgnType<>0) and (FRgnType<>2) then { podana je zgornja meja obmocja }
          begin
            Move(FStartKey[0],Table.KeyBuf^,Table.KeyLen);
            if FStartIncl then
              BUkaz := bcGetGreatEq
            else
              BUkaz := bcGetGreat;
          end
        else if Table.CurKey = $FF then { ni kljuca }
          BUkaz := bcStepFirst
        else
          BUkaz := bcGetFirst;
        ChkType := 2;
      end;
  { Next }
  2 : begin
        if Table.CurKey = $FF then { ni kljuca }
          BUkaz := bcStepNext
        else
          BUkaz := bcGetNext;
        ChkType := 2;
      end;
  { Prior }
  3 : begin
        if Table.CurKey = $FF then { ni kljuca }
          BUkaz := bcStepPrev
        else
          BUkaz := bcGetPrev;
        ChkType := 1;
      end;
  { Last }
  4 : begin
        if (FRgnType<>0) and (FRgnType<>1) then { podana je spodnja meja obmocja }
          begin
            Move(FEndKey[0],Table.KeyBuf^,Table.KeyLen);
            if FEndIncl then
              BUkaz := bcGetLessEq
            else
              BUkaz := bcGetLess;
          end
        else if Table.CurKey = $FF then { ni kljuca }
          BUkaz := bcStepLast
        else
          BUkaz := bcGetLast;
        ChkType := 1;
      end;
  else
    BUKaz := 0;
    ChkType := 3;
  end;

  { Upostevamo zaklepanje }
  if WithLock then
    BUkaz := BUkaz+blSingleNoWait;

  { splosni GET }
  if Ukaz=0 then  { Current }
    Result := Table.GetDirect(BUkaz, Posi)
  else
    begin
      Result := Table.Get(BUkaz,blNoLock);
      if (Result=0) and not Table.Found then
        Result := beEND_OF_FILE;
    end;

  { preverimo ali smo v obmocju }
  if (FRgnType<>0) and (Result=0) then
    Result := TestKeyInRange(Table.KeyBuf,ChkType);  { testiramo po potrebi }

  if Result=0 then
    begin
      if Buffer<>nil then
        Move(Table.DataBuf^,Buffer[0],Table.RecLen);
      FState := 0; { v normalno stanje }
    end;
end;

function TBtrTableCursor.InitKeyBuffer(Buffer: PChar): PChar;
begin
  if FRgnType=$FF then { zacetni in koncni kljuc sta enaka }
    Move(FStartKey^,Buffer^,Table.KeyLen)
  else
    FillChar(Buffer^,Table.KeyLen,0);
  Result := Buffer;
end;

procedure TBtrTableCursor.PrepareKeyBuf(FieldCount:Integer;Buf:PChar;KeyBuf:PChar;
                                        SkipRangeFields:Boolean);
{ uporablja se pri GetRecordForKey in SetToKey. Ce stevilo polj ni podano,
  se vzamejo vsa polja tekocega kljuca. V tem primeru se, ce je podan range
  $FF (spodnja in zgornja meja sta enaki) in ima ta manj polj kot je velikost
  kljuca, se inicializirajo samo polja, ki so nad segmenti iz ranga.
  Na ta nacin je mozno znotraj ranga iskati samo po visjih poljih. }
var
  Sseg : Byte; { stevilo segmentov, ki jih je potrebno preskociti }
begin
  { zgradimo osnovni kljuc }
  InitKeyBuffer(Table.KeyBuf); { v primeru regije $FF, so osnovna polja ze postavljena }
  Sseg := 0; { po defoltu prvi segment ne preskocimo nobenega segmenta }

  if SkipRangeFields and (FRgnType=$FF) then
    Sseg := FStartFCnt;   { preskocimo polja iz segmenta }

  if FieldCount=0 then { stevilo polj ni znano }
    begin
      FieldCount := FCKNumSegs; { vzamemo vsa polja }
      if FRgnType = $FF then  { dolocena regija z enakimi mejami }
        Sseg := FStartFCnt;   { preskocimo polja iz segmenta }
    end
  else if FieldCount>FCKNumSegs then { ni v mejah ? }
    FieldCount := FCKNumSegs;

  FileDesc.PrepareKeyBuf(FCKFirstSeg,Sseg,FieldCount,Buf,Table.KeyBuf);
end;

function TBtrTableCursor.TestPartialKey(Key1,Key2:PChar;FieldNo,PartialKeyLen:Integer):Integer;
{ preverimo ali del kljuca ustreza - samo za stringe. Case insensitive }
{ se dodelati !!! }
begin
  Result := 0;
end;

function TBtrTableCursor.GetRecordForKey(FieldCount,PartialKeyLen:Integer;
                                         Buf,ResBuf:PChar;
                                         SkipRangeFields:Boolean):Integer;
{ ResBuf je naslov morebitnega rezultata (lahko je nil) }
{ PartialkKeyLen: >0 podan je del zadnjega segmenta (string) (FieldCnt je zmanjsan za 1)
                  <0 iscemo prvega vecjega ali enakega (FieldCnt je zmanjsan za 1)
                  =0 obicajno
}
var
  TmpKeyBuf : array[0..255] of Char; { rezervna kopija kljuca }
begin
  if SkipRangeFields and (FRgnType = $FF) then { dodamo polja iz ranga }
    Inc(FieldCount,FStartFCnt);
  if PartialKeyLen<>0 then { povecamo stevilo segmentov }
    PrepareKeyBuf(FieldCount+1,Buf,Table.KeyBuf,SkipRangeFields)
  else
    PrepareKeyBuf(FieldCount,Buf,Table.KeyBuf,SkipRangeFields);
  if (PartialKeyLen=0) and (FieldCount>=FCKNumSegs) then { iscemo po celotnem kljucu }
    Result := Table.GetEqual(blNoLock)
  else { zadnji segment je dolocen samo delno/niso doloceni vsi segmenti }
    begin
      Move(Table.KeyBuf^,TmpKeyBuf[0],Table.KeyLen); { naredimo rezervno kopijo kljuca }
      Result := Table.GetGreaterEq(blNoLock); { iscemo enakega ali vecjega }
    end;

  if (Result=0) and not Table.Found then
    Result := beEND_OF_FILE;

  { preverimo ali smo v obmocju }
  if (FRgnType<>0) and (Result=0) then
    Result := TestKeyInRange(Table.KeyBuf,3);  { testiramo zacetek in konec }

  if (Result=0) and (FieldCount<FCKNumSegs) then { nimamo vseh segmentov }
    if not FileDesc.EqualKey(Table.KeyBuf,TmpKeyBuf,FCKFirstSeg,FieldCount) then
      Result := beEND_OF_FILE;

  if (Result=0) and (PartialKeyLen>0) then { zadnji segment je bil podan samo delno }
    Result := TestPartialKey(Table.KeyBuf,TmpKeyBuf,FieldCount+1,PartialKeyLen);

  if Result=0 then
    begin
      FState := 0; { v normalno stanje }
      if ResBuf<>nil then { zahtevan je rezultat }
        Move(Table.DataBuf^,ResBuf[0],Table.RecLen);
    end;
end;

function TBtrTableCursor.SetToKey(SearchCond:Word;FieldCount:Integer;Buf:PChar;SkipRangeFields:Boolean):Integer;
begin
  PrepareKeyBuf(FieldCount,Buf,Table.KeyBuf,SkipRangeFields);
  Result := Table.Get(SearchCond,blNoLock);
  if (Result=0) and not Table.Found then
    Result := beEND_OF_FILE;

  { preverimo ali smo v obmocju }
  if (FRgnType<>0) and (Result=0) then
    Result := TestKeyInRange(Table.KeyBuf,3);  { testiramo zacetek in konec }
  if Result=9 then { EOF }
    begin
      Result := 0;
      FState := 2;
    end
  else if Result=0 then
    FState := 0; { v normalno stanje }
end;

function TBtrTableCursor.CloneCursor(var NewCursor:TBtrCursor):Integer;
begin
  NewCursor := TBtrTableCursor.Create(FDDF);
  Result := TBtrTableCursor(NewCursor).InternalOpen(Table.Path,FDDFId);
end;

function TBtrTableCursor.SetToCursor(Source:TBtrCursor):Integer;
var
  Posi : AddressRec;
begin
  Result := TBtrTableCursor(Source).Table.GetPosition(Posi);
  if Result=0 then
    begin
      Result := Table.GetDirect(blNoLock,Posi);
      if Result=0 then
        FState := 0; { v normalno stanje }
    end;
end;

function TBtrTableCursor.GetBookmark(Buffer:PChar):Integer;
var
  Posi : AddressRec;
begin
  Result := Table.GetPosition(Posi);
  if Result=0 then
    begin
      Move(Posi,Buffer[0],SizeOf(AddressRec));
    end;
end;

function TBtrTableCursor.SetToBookmark(Buffer:PChar):Integer;
var
  Posi : AddressRec;
begin
  Move(Buffer^,Posi,SizeOf(AddressRec));
  Result := Table.GetDirect(blNoLock,Posi);
end;

function TBtrTableCursor.ModifyRecord(Buffer:PChar):Integer;
var
  PutRec  : PutBlobRecord;
  DataLen : Integer;
begin
  Move(Buffer[0],Table.DataBuf^,Table.RecLen);
  if (Table.FileFlags and 1)<>0 then { variable length record }
    begin { uporabimo update chunk }
      with PutRec do
        begin
          SubFunct  := $80000001;  { subfunkcija }
          NumChunks := 1;
          ChunkOffs := 0;
          ChunkLen  := Table.RecLen;
          UserData  := Table.DataBuf;
        end;
      DataLen := SizeOf(PutRec);
      Result := Btrv(53, Table.PosBlock^,PutRec, DataLen, Table.KeyBuf^, Table.CurKey);

      if BlobPosi = $FFFFFFFF then { obstaja Blob }
        if BlobList<>nil then
          begin
            if Result=0 then { ce prej ni bilo napake }
              Result := BlobList.Update(Self);
            DestroyBlobList;
          end;
    end
  else
    Result := Table.Update;
  FState := 0; { v normalno stanje }
end;

function TBtrTableCursor.InsertRecord(Buffer:PChar):Integer;
begin
  Move(Buffer[0],Table.DataBuf^,Table.RecLen); { prepisemo v podatkovni vmesnik }
  Result := Table.Insert;

  if BlobPosi = $FFFFFFFF then { obstaja Blob }
    if BlobList<>nil then
      begin
        if Result=0 then { ce prej ni bilo napake }
          Result := BlobList.Insert(Self);
        DestroyBlobList;
      end;

  FState := 0; { v normalno stanje }
end;

function TBtrTableCursor.DeleteRecord:Integer;
begin
  Result := Table.Delete;
  FState := 0; { v normalno stanje }
end;

procedure TBtrTableCursor.UnlockRecord;
begin
  Table.UnlockSingle;
end;

function TBtrTableCursor.GetExactRecordCount(var RecCo:Integer):Integer;

begin
  Result := 0;
  if FRgnType=0 then { ni mej }
    RecCo := Table.NoOfRec
  else
    Result := inherited GetExactRecordCount(RecCo);
end;

procedure TBtrTableCursor.GetIndexInfo(var IndexFieldCount: Integer;var IndexFieldMap:DBIKey;
                                       var CaseInsensitive:Boolean;var KeyLen:Word);
begin
  FileDesc.GetIndexInfo(Table.CurKey,IndexFieldCount,IndexFieldMap,CaseInsensitive);
  KeyLen := Table.KeyLen;
end;

function TBtrTableCursor.SwitchToIndex(const IndexName:string):Integer;
var
  KeyNo : Byte;
begin
  KeyNo := FileDesc.GetKeyNoByName(IndexName);
  if (KeyNo<>$FF) and (KeyNo > (FileDesc.NoOfIndexs)) then
    Result := beINVALID_KEYNUMBER
  else if KeyNo<>Table.CurKey then { samo ce se spremeni kljuc }
    Result := InternalSwitchToIndex(KeyNo)
  else
    Result := 0;
end;

function TBtrTableCursor.InternalSwitchToIndex(KeyNo:Byte):Integer;
var
  Posi : AddressRec;
begin
  Table.CurKey := KeyNo;
  Table.GetPos(Posi);
  Table.SetPos(Posi);
  SetCKInfo(KeyNo);
  Result := 0;
end;

procedure TBtrTableCursor.SetCKInfo(NewKey:Byte);
begin
  { dopolnimo podatke o kljucu }
  FCKNumSegs  := 0;
  FCKFirstSeg := 0;
  if NewKey<>$FF then { ni izklop kljuca }
    FileDesc.GetKeyInfo(NewKey,FCKNumSegs,FCKFirstSeg);

  { popravimo segmente }
  if FRgnType<>0 then
    begin
      PrepareRangeKey1(FStartFCnt,FStartKey,True);
      PrepareRangeKey1(FEndFCnt,FEndKey,False);
    end;
end;

procedure TBtrTableCursor.PrepareRangeKey(Buf:PChar;FieldCount:Byte;Key:PChar;Start:Boolean);
begin
  if FieldCount > FCKNumSegs then
    FieldCount := FCKNumSegs;
  FileDesc.PrepareRangeKey(FCKFirstSeg,FieldCount,FCKNumSegs,Buf,Key,Start,False);
end;

procedure TBtrTableCursor.PrepareRangeKey1(FieldCount:Byte;Key:PChar;Start:Boolean);
{ brez inicializacije zacetnega dela segmenta }
begin
  if FieldCount > FCKNumSegs then
    FieldCount := FCKNumSegs;
  FileDesc.PrepareRangeKey(FCKFirstSeg,FieldCount,FCKNumSegs,nil,Key,Start,True);
end;

function TBtrTableCursor.SetRange(KeyItself,SameKey : Boolean;
  StartFieldCount:Byte;StartKey:PChar;StartInclusive:Boolean;
  EndFieldCount:Byte;EndKey:PChar;EndInclusive:Boolean):Integer;
begin
  { ce nismo postavljeni po kljucu, je napaka }
  if Table.CurKey=$FF then
    begin
      Result := 1;
      Exit;
    end;
  { dolocimo tip regije }
  if SameKey then { zacetni in koncni kljuc sta enaka }
    begin
      if StartKey=nil then { napaka }
        begin
          Result := 1;
          Exit;
        end;
      FRgnType := $FF;
    end
  else
    begin
      FRgnType := 0;
      if (StartFieldCount>0) and (StartKey<>nil) then
        FRgnType := 1;
      if (EndFieldCount>0) and (EndKey<>nil) then
        Inc(FRgnType,2);
    end;

  if FRgnType = 0 then { napaka - ni zacetka in konca ! }
    begin
      { sprostimo regijo }
      Result := 0;
      Exit;
    end;

  { po potrebi alociramo pomnilnik za mejne vrednosti }
  if FRangeBuf=nil then
    AllocateRangeBuf;
  FStartKey := FRangeBuf;
  FEndKey   := FRangeBuf+256;

  { zgradimo robne kljuce }
  if KeyItself then
    begin
      Move(StartKey[0],FStartKey[0],Table.KeyLen);
      Move(EndKey[0],FEndKey[0],Table.KeyLen);
    end
  else
    begin
      if StartKey<>nil then { obstaja zacetni kljuc }
        PrepareRangeKey(StartKey,StartFieldCount,FStartKey,True);
      if EndKey<>nil then { obstaja koncni kljuc }
        PrepareRangeKey(EndKey,EndFieldCount,FEndKey,False);
    end;

  { preverimo enakost kljucev za dodatno hitrost }
  if (FRgnType=3) and (StartFieldCount=EndFieldCount) then
    if FileDesc.EqualKey(FStartKey,FEndKey,FCKFirstSeg,StartFieldCount) then
      FRgnType := $FF; { zacetni in koncni kljuc sta enaka }

  FStartIncl := StartInclusive;
  FStartFCnt := StartFieldCount;
  FEndIncl   := EndInclusive;
  FEndFCnt   := EndFieldCount;
  Result     := 0;
end;

function TBtrTableCursor.ResetRange:Integer;
begin
  if FRgnType<>0 then
    begin
      FRgnType := 0;        { 0 - ni regije }
      FStartKey := nil;
      FEndKey := nil;
    end;
  Result := 0;
end;

function  TBtrTableCursor.NoOfRangeFields:Integer; { vrne stevilo polj v kjucu ranga }
begin
  if FRgnType<>$FF then
    Result := 0
  else
    Result := FStartFCnt;
end;


function TBtrTableCursor.OpenBlob(Buffer:PChar;OpenMode:DbiOpenMode;State:TDataSetState):Integer;
type
  IntPtr = ^Integer;
var
  Posi : AddressRec; { pomozni vmesnik }
begin
  Posi := IntPtr(Buffer)^;
  if {(OpenMode = dbiReadOnly) or }(State<>dsInsert) then
    begin
      BlobList := nil;
      Result := 0;
      BlobPosi := Posi;
{
      Result := Table.GetPosition(BlobPosi);
      if Result<>0 then
        BlobPosi := 0;}
    end
  else
    begin
      BlobList := BlobListType.Create;
      BlobPosi := $FFFFFFFF;
      Result := 0;
    end;
end;

function TBtrTableCursor.FreeBlob:Integer;
begin
  BlobPosi := 0;
  DestroyBlobList;
  Result := 0;
end;

function TBtrTableCursor.GetBlob(Position : Integer; NoOfBytes : Integer;
                 P : Pointer; var Readed : Integer):Integer;
var
  GetRec  : GetBlobRecord;
  DataLen : Integer;
  TmpKeyBuf  : array [0..1] of char;
begin
  Readed := 0;
  if (BlobPosi = 0) then { napaka }
    Result := DBIERR_ENDOFBLOB
  else if BlobPosi = $FFFFFFFF then { blob v pomnilniku }
    Result := BlobList.Read(Position,NoOfBytes,P,Readed)
  else
    begin
      with GetRec do
        begin
          Posi      := BlobPosi;   { pozicija zapisa }
          SubFunct  := $80000001;  { subfunkcija }
          NumChunks := 1;
          ChunkOffs := Position+Table.RecLen;
          ChunkLen  := NoOfBytes;
          UserData  := P;
        end;
      DataLen := SizeOf(GetRec);
      Result := Btrv(23, Table.PosBlock^,GetRec, DataLen, TmpKeyBuf[0], {0,} $FE);
      if Result=103 then
        Result := DBIERR_INVALIDBLOBOFFSET
      else if DataLen<NoOfBytes then { ni vse precitano }
        Result := DBIERR_ENDOFBLOB;
      Readed := DataLen;
    end;
end;

function TBtrTableCursor.PutBlob(Position : LongInt; NoOfBytes : Integer;
                 P : Pointer):Integer;
var
  PutRec  : PutBlobRecord;
  DataLen : Integer;
begin
  if BlobPosi=$FFFFFFFF then { obstaja blob seznam }
    begin
      Result := BlobList.Add(NoOfBytes,Position,P);
      Exit;
    end;
  if BlobPosi = 0 then { napaka }
    begin
      Result := 1;
      Exit;
    end;
  with PutRec do
    begin
      SubFunct  := $80000001;  { subfunkcija }
      NumChunks := 1;
      ChunkOffs := Position+Table.RecLen;
      ChunkLen  := NoOfBytes;
      UserData  := P;
    end;
  DataLen := SizeOf(PutRec);
  Result := Btrv(53, Table.PosBlock^,PutRec, DataLen, Table.KeyBuf^, Table.CurKey);
end;

function TBtrTableCursor.TruncateBlob(Position : Integer):Integer;
var
  TruncRec: TruncBlobRecord;
  DataLen : Integer;
begin
  Result := 0;
  if BlobPosi = $FFFFFFFF then
    begin
      DestroyBlobList;
      BlobList := BlobListType.Create;
      Exit;
    end;
  if BlobPosi = 0 then { napaka }
    begin
      Result := 1;
      Exit;
    end;
  with TruncRec do
    begin
      SubFunct  := $80000004;  { subfunkcija }
      ChunkOffs := Position+Table.RecLen;
    end;
  DataLen := SizeOf(TruncRec);
  Result := Btrv(53, Table.PosBlock^, TruncRec, DataLen, Table.KeyBuf^, Table.CurKey);
  IF Result=103 THEN
    Result := 0;
end;

function TBtrTableCursor.GetBlobSize(var BlobSize : Integer):Integer;
const
  TmpBufSize = 4096;
var
  TmpBuf : PChar;
  Readed : LongInt;
  Status : Integer;
begin
  Result := 1;
  BlobSize := 0;
  if BlobPosi=$FFFFFFFF then { insert buff }
    begin
      if BlobList<>nil then
        begin
          Result := 0;
          BlobSize := BlobList.BlobSize;
        end;
      Exit;
    end;
  TmpBuf := nil;
  try
    GetMem(TmpBuf,TmpBufSize);
    repeat
      Inc(BlobSize,TmpBufSize);
      Status := GetBlob(BlobSize,1,TmpBuf,Readed);
    until Status<>0;
    if (Status=DBIERR_INVALIDBLOBOFFSET) or
       (Status=DBIERR_ENDOFBLOB) then { prekoracli smo dolzino }
      begin
        Dec(BlobSize,TmpBufSize);
        Status := GetBlob(BlobSize,TmpBufSize,TmpBuf,Readed);
        if (Status=DBIERR_INVALIDBLOBOFFSET) and (BlobSize=0) then { prazen }
          Status := 0
        else
          Inc(BlobSize,Readed);
        if STatus = DBIERR_ENDOFBLOB then
          Status := 0;
      end;
    Result := Status;
  finally
    FreeMem(TmpBuf,TmpBufSize);
  end;
end;

procedure TBtrTableCursor.AllocateRangeBuf;
begin
  GetMem(FRangeBuf,512);
end;

procedure TBtrTableCursor.DestroyRangeBuf;
begin
  if FRangeBuf<>nil then
    FreeMem(FRangeBuf,512);
  FRangeBuf := nil;
end;

procedure TBtrTableCursor.DestroyBlobList;
begin
  BlobList.Free;
  BlobList := nil;
end;

{ delo z blobi }

constructor BlobListType.Create;
begin
  First := nil;
end;

destructor BlobListType.Destroy;
var
  P : PtrElBlobListType;
begin
  while First<>nil do
    begin
      P := First^.Next; { naslednji }
      with First^ do
        FreeMem(Buff,Size);
      Dispose(First);
      First := P;
    end;
end;

function BlobListType.Add(Si,Off:LongInt;Bu:Pointer):Integer;
var
  P : PtrElBlobListType;
begin
  New(P);
  GetMem(P^.buff,Si);
  P^.Size   := Si;
  P^.Offset := Off;
  P^.Next   := First;
  Move(Bu^,P^.Buff^,Si);
  First := P;
  Result := Ord((P=nil) or (P^.Buff=nil));
end;

function BlobListType.Read(Position : LongInt; NoOfBytes : LongInt;
                           P : Pointer; VAR Readed : LongInt):Integer;
var
  Tekoci : PtrElBlobListType;
  BufPos,RezPos : PChar;
  Nasli : Boolean;
  PozicijaOd,ZaPremaknit : LongInt;
begin
  Result := 0;
  Readed := 0;
  RezPos := PChar(P);
  { poiscemo blok v katerem je zacetna pozicija }
  Tekoci := First;

  Nasli := True;
  while (NoOfBytes > 0) and Nasli do
    begin
      Nasli := False;
      while (Tekoci<>nil) and not Nasli do
        with Tekoci^ do
          if (Position < Offset) or (Position>(Offset+Size)) then
            Tekoci := Tekoci^.Next
          else
            Nasli := True;

      if Nasli then
        with Tekoci^ do
          begin
            { precitamo blok podatkov }
            BufPos := PChar(buff); { zacetek bloka }
            PozicijaOd := Position-Offset;  { odmik od zacetka bloka }
            ZaPremaknit := Size-PozicijaOd; { velikost do konca bloka }
            if ZaPremaknit>NoOfBytes then
              ZaPremaknit := NoOfBytes;
            { premaknemo blok }
            Move(BufPos[PozicijaOd],RezPos[0],ZaPremaknit);
            { poazuriramo stevce }
            Dec(NoOfBytes,ZaPremaknit);
            Inc(RezPos,ZaPremaknit);
            Inc(Position,ZaPremaknit);
            Inc(Readed,ZaPremaknit);
          end;
    end;
  if NoOfBytes<>0 then
    Result := DBIERR_ENDOFBLOB;
end;

function BlobListType.BlobSize:LongInt;
var
  P : PtrElBlobListType;
begin
  Result := 0;
  P := First;
  while P<>nil do
    begin
      Result := Result+P^.size;
      P := P^.next;
    end;
end;

function BlobListType.Insert(Cursor:TBtrTableCursor):Integer;
var
  Posi : AddressRec; { pomozni vmesnik }
  PutRec  : PutBlobRecord;
  DataLen : Integer;

function InsertPrim(P : PtrElBlobListType):Integer;
begin
  if p = nil then
    Result := 0
  else
    begin
      Result := InsertPrim(p^.next);
      if Result = 0 then
        begin
          with PutRec,P^,Cursor.Table do
            begin
              SubFunct  := $80000001;  { subfunkcija }
              NumChunks := 1;
              ChunkOffs := Offset+RecLen;
              ChunkLen  := Size;
              UserData  := Buff;

              DataLen := SizeOf(PutRec);
              Result := Btrv(53, PosBlock^,PutRec, DataLen, KeyBuf^, CurKey);
            end;
        end;
    end;
end;

begin
  Result := Cursor.Table.GetPosition(Posi);
  if Result=0 then
    begin
      Move(Posi,Cursor.BlobPosi,SizeOf(Cursor.BlobPosi));
      Result := InsertPrim(first);
    end
  else
    Cursor.BlobPosi := 0;
end;

function BlobListType.Update(Cursor:TBtrTableCursor):Integer;
var
  Posi     : AddressRec; { pomozni vmesnik }
  PutRec   : PutBlobRecord;
  TruncRec : TruncBlobRecord;
  DataLen  : Integer;
  BSize    : LongInt;

function UpdatePrim(P : PtrElBlobListType):Integer;
begin
  if P = nil then
    Result := 0
  else
    begin
      Result := UpdatePrim(P^.Next);
      if Result = 0 then
        begin
          with PutRec,P^,Cursor.Table do
            begin
              SubFunct  := $80000001;  { subfunkcija }
              NumChunks := 1;
              ChunkOffs := Offset+RecLen;
              ChunkLen  := Size;
              UserData  := Buff;
              if BSize<ChunkOffs+Size then
                BSize := ChunkOffs+Size;
              DataLen := SizeOf(PutRec);
              Result := Btrv(53, PosBlock^,PutRec, DataLen, KeyBuf^, CurKey);
            end;
        end;
    end;
end;

begin
  Result := Cursor.Table.GetPosition(Posi);
  if Result=0 then
    begin
      BSize := 0;
      Move(Posi,Cursor.BlobPosi,SizeOf(Cursor.BlobPosi));
      UpdatePrim(First);
      { zakljucimo }
      with TruncRec do
        begin
          SubFunct  := $80000004;  { subfunkcija }
          ChunkOffs := BSize;
        end;
      DataLen := SizeOf(TruncRec);
      with Cursor.Table do
        Result := Btrv(53, PosBlock^, TruncRec, DataLen, KeyBuf^, CurKey);
      if Result = 103 then
        Result := 0;
    end
  else
    Cursor.BlobPosi := 0;
end;

initialization
  RegisterClass(TBtrTableCursor);
end.
