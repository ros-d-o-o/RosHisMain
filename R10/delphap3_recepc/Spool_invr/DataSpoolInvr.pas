unit DataSpoolInvr;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmSpoolInvr = class(TDataModule)
    tblStrMesta: TFDTable;
    tblInvr_polni: TFDTable;
    tblPrijave: TFDTable;
    tblPrijaveOBRAT_ID: TFloatField;
    tblPrijavePRIJAVA_ID: TFloatField;
    tblPrijaveGOST_ID: TFloatField;
    tblPrijaveSKUPINA_ID: TFloatField;
    tblPrijaveTIP_GOST_ID: TFloatField;
    tblPrijaveREZERVACIJA_ID: TFloatField;
    tblPrijavePOSTAVKA_ID: TFloatField;
    tblPrijaveDAT_PRI: TDateTimeField;
    tblPrijaveDAT_ODH: TDateTimeField;
    tblPrijaveTIP_OBROK_P: TStringField;
    tblPrijaveTIP_OBROK_O: TStringField;
    tblPrijaveALI_ZASEDA_LEZ: TStringField;
    tblPrijaveOSEBA_ID: TFloatField;
    tblPrijavePRIJAVLJEN: TStringField;
    tblPrijave_gib: TFDTable;
    tblPrijave_gibPRIJAVA_ID: TFloatField;
    tblPrijave_gibPREMESTITEV_ID: TFloatField;
    tblPrijave_gibOBRAT_ID: TFloatField;
    tblPrijave_gibVRSTA_PROSTORA: TFloatField;
    tblPrijave_gibTIP_PROSTOR_ID: TFloatField;
    tblPrijave_gibPROSTOR_ID: TFloatField;
    tblPrijave_gibSTATUS: TStringField;
    tblPrijave_gibDAT_ZAC: TDateTimeField;
    tblPrijave_gibDAT_KON: TDateTimeField;
    tblPrijave_gibVRSTA_STORITVE: TFloatField;
    tblPrijave_gibSTORITEV_ID: TFloatField;
    tblPrijave_gibCENIK_AI: TFloatField;
    tblPrijave_gibCENA_SIT: TFloatField;
    tblPrijave_gibCENA_VLT: TFloatField;
    tblPrijave_gibJEZIKOVNA_SKUPINA: TFloatField;
    tblPrijave_gibVALUTA_ID: TFloatField;
    tblPrijave_gibPOPUST_ID: TFloatField;
    tblPrijave_gibPOPUST_ODS: TFloatField;
    tblPrijave_gibAG_POPUST_ID: TFloatField;
    tblPrijave_gibAG_POPUST_ODS: TFloatField;
    tblPrijave_gibDAT_PLACILO: TDateTimeField;
    tblPrijave_gibPRIJAVLJEN: TStringField;
    tblPrijave_gibKOLICINA: TFloatField;
    tblPrijave_gibIZPIS_DANE: TFloatField;
    tblPrijave_gibNAC_OBR_STORITEV: TFloatField;
    tblPrijave_gibRACUN_ID_PLACILO: TFloatField;
    tblPrijave_gibRACUN_ZAP_PLACILO: TFloatField;
    tblPrijave_gibPOGODBA_ID: TFloatField;
    tblPrijave_gibOSEBA_ID: TFloatField;
    tblRezerv_doloc: TFDTable;
    tblRezerv_dolocREZERVACIJA_ID: TFloatField;
    tblRezerv_dolocDOLOCILO_ID: TFloatField;
    tblRezerv_dolocOBRAT_ID: TFloatField;
    tblRezerv_dolocDATUM_ZAC: TDateTimeField;
    tblRezerv_dolocDATUM_KON: TDateTimeField;
    tblRezerv_dolocPARTNER_ID: TFloatField;
    tblRezerv_dolocPOGODBA_ID: TFloatField;
    tblRezerv_dolocGOST_ID: TFloatField;
    tblRezerv_dolocNAZIV_OSEBA: TStringField;
    tblRezerv_dolocALI_ZASEDA_LEZ: TStringField;
    tblRezerv_dolocVRSTA_PROSTORA: TFloatField;
    tblRezerv_dolocTIP_PROSTORA: TFloatField;
    tblRezerv_dolocKOLIKO_SOB: TFloatField;
    tblRezerv_dolocKOLIKO_OSEB: TFloatField;
    tblRezerv_dolocKORISTI_OSEB: TFloatField;
    tblRezerv_dolocTIP_OBROK_P: TStringField;
    tblRezerv_dolocTIP_OBROK_O: TStringField;
    tblRezerv_dolocTIP_GOST_ID: TFloatField;
    tblRezerv_dolocPOPUST_ID: TFloatField;
    tblRezerv_dolocPOPUST_PROC: TFloatField;
    tblRezerv_dolocPOPUST_ZNES: TFloatField;
    tblRezerv_dolocPOP_VALUTA_ID: TFloatField;
    tblRezerv_dolocAKONTACIJA: TFloatField;
    tblRezerv_dolocAKONT_VALUTA_ID: TFloatField;
    tblRezerv_dolocDATUM_AKONT: TDateTimeField;
    tblRezerv_dolocTIP_PLACILO_ID: TFloatField;
    tblRezerv_dolocOSEBA_ID: TFloatField;
    tblRezerv_dolocSTATUS: TStringField;
    tblRezerv_dolocOPOMBA: TStringField;
    tblGosti: TFDTable;
    tblGostiGOST_ID: TFloatField;
    tblGostiTIP_GOST: TStringField;
    tblGostiSTALNOST: TStringField;
    tblGostiNAZIV: TStringField;
    tblGostiSPOL: TStringField;
    tblGostiDAT_ROJSTVA: TDateTimeField;
    tblGostiEMSO: TStringField;
    tblGostiKRAJ_ROJSTVA: TStringField;
    tblGostiNAS_ULICA: TStringField;
    tblGostiNAS_POSTA: TStringField;
    tblGostiNAS_KRAJ: TStringField;
    tblGostiOBCINA_ID: TFloatField;
    tblGostiDRZAVA_ID: TFloatField;
    tblGostiPODJETJE: TStringField;
    tblGostiPOKLIC_ID: TStringField;
    tblGostiDEJAVNOST_ID: TStringField;
    tblGostiSTOPNJA_IZOB: TFloatField;
    tblGostiSTAN: TFloatField;
    tblGostiTIP_OS_DOK: TStringField;
    tblGostiID_OS_DOK: TStringField;
    tblGostiIZD_OS_DOK: TStringField;
    tblGostiDAT_IZD_OS_DOK: TDateTimeField;
    tblGostiDAT_VELJ_OS_DOK: TDateTimeField;
    tblGostiSPOROCILA: TStringField;
    tblGostiINTERES: TFloatField;
    tblGostiOPOMBA: TStringField;
    tblRezerv_dolocSPOL: TStringField;
    tblRezerv_dolocDATUM_UPDATE: TDateTimeField;
    Rezerv_prostor: TFDTable;
    Rezerv_prostorREZERVACIJA_ID: TFloatField;
    Rezerv_prostorDOLOCILO_ID: TFloatField;
    Rezerv_prostorVRSTA_PROSTORA: TFloatField;
    Rezerv_prostorTIP_PROSTOR_ID: TFloatField;
    Rezerv_prostorPROSTOR_ID: TFloatField;
    Rezerv_prostorKOLIKO_OSEB: TFloatField;
    Rezerv_prostorKORISTI_OSEB: TFloatField;
    Rezerv_prostorDATUM_UPDATE: TDateTimeField;
    tblInvr_polniKLJUCNO_POLJE: TFloatField;
    tblInvr_polniOBRAT_ID: TFloatField;
    tblInvr_polniTIP_PROSTOR_ID: TFloatField;
    tblInvr_polniPROSTOR_ID: TFloatField;
    tblInvr_polniDATUM: TDateTimeField;
    tblInvr_polniKAPACITETA: TFloatField;
    tblInvr_polniZASEDENO: TFloatField;
    tblInvr_polniKAPACITETA_L: TFloatField;
    tblInvr_polniZASEDENO_M: TFloatField;
    tblInvr_polniZASEDENO_Z: TFloatField;
    tblInvr_polniREZERVIRANO: TFloatField;
    tblInvr_polniREZERVIRANO_M: TFloatField;
    tblInvr_polniREZERVIRANO_Z: TFloatField;
    tblInvr_polniPOTRJENO: TFloatField;
    tblInvr_polniPOTRJENO_M: TFloatField;
    tblInvr_polniPOTRJENO_Z: TFloatField;
    tblRezerv_glava: TFDTable;
    tblRezerv_glavaREZERVACIJA_ID: TFloatField;
    tblRezerv_glavaOBRAT_ID: TFloatField;
    tblRezerv_glavaSTATUS: TStringField;
    tblRezerv_glavaDAT_REZERVACIJA: TDateTimeField;
    tblRezerv_glavaDAT_OPCIJA: TDateTimeField;
    tblRezerv_glavaPARTNER_ID: TFloatField;
    tblRezerv_glavaPOGODBA_ID: TFloatField;
    tblRezerv_glavaNAZIV_OSEBA: TStringField;
    tblRezerv_glavaNAS_ULICA: TStringField;
    tblRezerv_glavaPOSTA_ID: TStringField;
    tblRezerv_glavaNAS_POSTA: TStringField;
    tblRezerv_glavaSPOL: TStringField;
    tblRezerv_glavaOSEBA_ID: TFloatField;
    tblRezerv_glavaNAC_OBRAC_PRO: TStringField;
    tblRezerv_glavaZNE_PROVIZIJA1: TFloatField;
    tblRezerv_glavaZNE_PROVIZIJA2: TFloatField;
    tblRezerv_glavaDATUM_UPDATE: TDateTimeField;
    sqlInverti_obrat: TFDQuery;
    sqlInverti_obratTIP_PROSTOR_ID: TFloatField;
    sqlInverti_obratPROSTOR_ID: TFloatField;
    sqlInvr_sobatip: TFDQuery;
    sqlInvr_insert: TFDQuery;
    sqlInvr_update: TFDQuery;
    tblProstor: TFDTable;
    tblProstorOBRAT_ID: TFloatField;
    tblProstorVRSTA_PROSTORA: TFloatField;
    tblProstorPROSTOR_ID: TFloatField;
    tblProstorTIP_PROSTOR_ID: TFloatField;
    tblProstorSTATUS_PROSTOR: TFloatField;
    tblProstorNADSTROPJE: TFloatField;
    tblProstorOPIS_LEGE: TStringField;
    tblProstorOPREMA: TStringField;
    tblProstorBIVANJE: TFloatField;
    tblProstorTEL: TFloatField;
    tblProstorKAPACITETA: TFloatField;
    sqlTipi: TFDQuery;
    sqlTipiTIP_PROSTOR_ID: TFloatField;
    sqlTipiKAPACITETA_L: TFloatField;
    sqlPrijave_gib: TFDQuery;
    tblRezerv_glavaOPOMBA: TMemoField;
    sqlNeuporabne: TFDQuery;
    sqlNeuporabneOBRAT_ID: TFloatField;
    sqlNeuporabneTIP_PROSTOR_ID: TFloatField;
    sqlNeuporabnePROSTOR_ID: TFloatField;
    sqlNeuporabneSTATUS_PROSTOR: TFloatField;
    sqlNeuporabneSTATUS_Z: TFloatField;
    sqlNeuporabneSTATUS_N: TFloatField;
    sqlNeuporabneDAT_NEUPORAB_OD: TDateTimeField;
    sqlNeuporabneDAT_NEUPORAB_DO: TDateTimeField;
    procedure dmSpoolInvrCreate(Sender: TObject);
    procedure tblInvr_polniPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
  private
    { Private declarations }
    FTekociObrat : Integer;
  public
    { Public declarations }
    SeznamObratov : TStringList;
    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;
  end;

var
  dmSpoolInvr: TdmSpoolInvr;

implementation

uses
  IniFiles, AppGlob, DataSQL;

{$R *.DFM}

procedure TdmSpoolInvr.KreirajSeznamObratov;
var
  TipSTRM,OceObrat : Integer;
  KontrolaOce_prm : boolean;
begin
  TekociObrat := 1;
  OceObrat := 1;
  TipSTRM := 14;
  KontrolaOce_prm := true;

  if IniFileName<>'' then
    with TIniFile.Create(IniFileName) do
      begin
        TekociObrat := ReadInteger('PARAMETRI','TekociObrat',1);
        OceObrat    := ReadInteger('PARAMETRI','OceObrat',1);
        TipSTRM     := ReadInteger('PARAMETRI','TipSTRM',14);
        KontrolaOce_prm := ReadString('PARAMETRI','KontrolaOce','1') = '1';
        Free;
      end;

  SeznamObratov := TStringList.Create;
  SeznamObratov.Clear;
  if KontrolaOce_prm then
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
                  ' and OCE_STR_MESTO_ID='+IntToStr(OceObrat), 'dbRecepc')
  else
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM), 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

function TdmSpoolInvr.PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function TdmSpoolInvr.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TdmSpoolInvr.dmSpoolInvrCreate(Sender: TObject);
begin
  tblStrMesta.Open;
  tblInvr_polni.Open;
  tblProstor.Open;

  {tblGosti.Open;}
  {tblPrijave.Open;}
  {tblPrijave_gib.Open;}
  tblRezerv_glava.Open;
  tblRezerv_doloc.Open;
//  Rezerv_prostor.Open;

  KreirajSeznamObratov;
end;

procedure TdmSpoolInvr.tblInvr_polniPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if (E is EFDDBEngineException) then
    if (E as EFDDBEngineException).Errors[0].ErrorCode = 9729 then
      DataSet.Cancel;
end;

end.
