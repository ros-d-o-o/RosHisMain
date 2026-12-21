unit ModulZdruzevanjeGostov;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, IniFiles, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, 
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Comp.Client;

type TPovezava = class
  private
  public
    var
    ConnectionName : string;
    Driver : string;
    Alias : string;
    Params : TStrings;
    constructor Create(_DBName : string; _Driver : string; _Params : TStrings; _Alias : string = '');
end;

type TSeznamPovezav = class
  private
  public
    var Povezave : TList;
    constructor Create;
end;

type
  TmdlZdruzevanjeGostov = class(TForm)
    DynamicDB: TFDConnection;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    var
    IniFile : TIniFile;
    SeznamPovezav : TSeznamPovezav;
    function PreberiDinamicnePovezave() : TSeznamPovezav;
  public
    { Public declarations }
    procedure TestnaOperacijaNadPovezavami();
  end;

var
  mdlZdruzevanjeGostov: TmdlZdruzevanjeGostov;
  function JeCrka(znak : char) : boolean;


implementation

{$R *.dfm}

uses
  BazeROS, AppGlob, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, 
  FireDAC.DApt, FireDAC.Comp.DataSet;

//redundant koda - je ze v BazeROS samo ni public - nisem hotel spreminjat tam.
function JeCrka(znak : char) : boolean;
begin
  Result := znak in ['G'..'Z','g'..'z'];   { kontrola prve èrke, ki naj ne bo iz nabora HEX-a - problem FAK0 }
end;

constructor TPovezava.Create(_DBName : string; _Driver : string; _Params : TStrings; _Alias : string = '');
begin
  ConnectionName := _DBName;
  Driver := _Driver;
  Params := _Params;
  Alias := _Alias;
end;

constructor TSeznamPovezav.Create;
begin
  Povezave := TList.Create;
end;

function TmdlZdruzevanjeGostov.PreberiDinamicnePovezave() : TSeznamPovezav;
var
PovezaveGroup : TStringList;
i : integer;
curImePovezave : string;
curDriverPovezave : string;
curAliasPovezave : string;
curParametriPovezave : TStringList;
curPovezava : TPovezava;
curSeznamPovezav : TSeznamPovezav;
IniFile : TIniFile;
begin
  curSeznamPovezav := TSeznamPovezav.Create;

  IniFile := TIniFile.Create(IniFileName);
  PovezaveGroup := TStringList.Create;
  IniFile.ReadSection('DINAMICNE_POVEZAVE',PovezaveGroup);

  for I := 0 to PovezaveGroup.Count - 1 do
  begin
    curImePovezave := PovezaveGroup[I];
    curDriverPovezave := IniFile.ReadString('DRIVER',curImePovezave,'');
    curAliasPovezave := IniFile.ReadString(curImePovezave,'ALIAS','');
    curParametriPovezave := TStringList.Create;
    IniFile.ReadSectionValues(curImePovezave,curParametriPovezave);

    curPovezava := TPovezava.Create(curImePovezave, curDriverPovezave,curParametriPovezave,curAliasPovezave);

    if(curPovezava <> nil) then
    begin
      curSeznamPovezav.Povezave.Add(curPovezava);
    end;
  end;

  Result := curSeznamPovezav;
end;

procedure TmdlZdruzevanjeGostov.FormCreate(Sender: TObject);
begin
  SeznamPovezav := PreberiDinamicnePovezave();
end;

procedure TmdlZdruzevanjeGostov.TestnaOperacijaNadPovezavami();
var
i : integer;
curPovezava : TPovezava;
curPass : string;
sqlQuery : TFDQuery; 
begin
  for I := 0 to SeznamPovezav.Povezave.Count - 1 do
  begin
    curPovezava := TPovezava(SeznamPovezav.Povezave[I]);

    //tukaj si vse shranimo v primeru da želeli roèno kaj upravljati kdaj drugiè, èeprav se bo kasneje èe uporabimo BazeROS nekaj na novo inicializiralo.
    DynamicDB.ConnectionName := curPovezava.ConnectionName + '_DYNAMIC';
    DynamicDB.DriverName := curPovezava.Driver;
    DynamicDB.Params.Clear;
    DynamicDB.Params := curPovezava.Params;
    
    if((curPovezava.Driver = 'MSSQL') or (curPovezava.Driver = 'ODBC'))
    then DynamicDB.ConnectionDefName := curPovezava.Alias;


    curPass := DynamicDB.Params.Values['PASSWORD'];

    if(Length(curPass) > 0) then
    begin
      if Encrypt_prm AND (not JeCrka(curPass[1])) then
      begin
        DynamicDB.Params.Values['PASSWORD'] := dmBazeROS.KodiranoGeslo(curPass);
      end;
    end;

    try
      DynamicDB.Connected := true;
    except
      on E : Exception do
      begin
        ShowMessage('Napaka pri povezovanju na bazo : ' + curPovezava.ConnectionName + ' pri Združevanju Gostov.');
        ShowMessage(E.ClassName+' error raised, with message : '+E.Message);
        Exit;
      end;
    end;

    //
    //    ZACETEK SKUPNIH OPERACIJ
    //

    sqlQuery := TFDQuery.Create(nil);
    sqlQuery.ConnectionName := DynamicDB.ConnectionName;
    sqlQuery.SQL.Text := 'SELECT NAZIV FROM GOST WHERE GOST_ID = :GOST_ID';

    if(curPovezava.Driver = 'ODBC')
    then sqlQuery.ParamByName('GOST_ID').AsInteger := 1000001
    else sqlQuery.ParamByName('GOST_ID').AsInteger := 3;

    sqlQuery.Open;

    ShowMessage(sqlQuery.FieldByName('NAZIV').AsString);

    sqlQuery.Free;

    //
    //    KONEC SKUPNIH OPERACIJ
    //
    
    DynamicDB.Connected := false;
  end;
end;

end.
