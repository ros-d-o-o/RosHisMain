unit DataRacunFaktura;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Wwtable, wwidlg, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmRacFakt = class(TDataModule)
    tblRacuni: TFDTable;
    tblStrMesta: TFDTable;
    ListaRacunov: TwwLookupDialog;
    wstblRacuni_plac: TwwTable;
    tblRacuniRACUN_ID: TFloatField;
    tblRacuniRACUN_ZAP: TFloatField;
    tblRacuniHOTEL_PROST: TFloatField;
    tblRacuniSTATUS: TFloatField;
    tblRacuniPRIJAVA_ID: TFloatField;
    tblRacuniGOST_ID: TFloatField;
    tblRacuniOBRAT_ID: TFloatField;
    tblRacuniOSEBA_ID: TFloatField;
    tblRacuniDATUM_OD: TDateTimeField;
    tblRacuniDATUM_DO: TDateTimeField;
    tblRacuniDATUM_RACUNA: TDateTimeField;
    tblRacuniPOPUST_ID_1: TFloatField;
    tblRacuniPROC_POPUST_1: TFloatField;
    tblRacuniVR_PROC_POPUST_1: TFloatField;
    tblRacuniZNESEK_POPUST_1: TFloatField;
    tblRacuniPOPUST_ID_2: TFloatField;
    tblRacuniPROC_POPUST_2: TFloatField;
    tblRacuniVR_PROC_POPUST_2: TFloatField;
    tblRacuniZNESEK_POPUST_2: TFloatField;
    tblRacuniPOPUST_ID_3: TFloatField;
    tblRacuniPROC_POPUST_3: TFloatField;
    tblRacuniVR_PROC_POPUST_3: TFloatField;
    tblRacuniZNESEK_POPUST_3: TFloatField;
    tblRacuniPOPUST_ID_4: TFloatField;
    tblRacuniPROC_POPUST_4: TFloatField;
    tblRacuniVR_PROC_POPUST_4: TFloatField;
    tblRacuniZNESEK_POPUST_4: TFloatField;
    tblRacuniVRED_DAJATEV: TFloatField;
    tblRacuniSTARI_DOLG: TFloatField;
    tblRacuniDOLG_RACUNA: TFloatField;
    tblRacuniZNESEK_RACUNA: TFloatField;
    tblStrMestaSTR_MESTO_ID: TFloatField;
    tblStrMestaOCE_STR_MESTO_ID: TFloatField;
    tblStrMestaTIP_STR_MESTO: TFloatField;
    tblStrMestaNAZIV: TStringField;
    tblStrMestaPOD_NAZIV: TStringField;
    tblStrMestaNAS_ULICA: TStringField;
    tblStrMestaNAS_POSTA: TStringField;
    tblStrMestaNAS_KRAJ: TStringField;
    tblStrMestaTEL: TStringField;
    tblStrMestaFAX: TStringField;
    tblStrMestaKON_OSEBA: TStringField;
    tblStrMestaDIREKTOR: TStringField;
    tblStrMestaZIRO: TStringField;
    tblStrMestaSKLIC: TStringField;
    tblStrMestaKNJIG_SIFRA: TStringField;
    tblStrMestaBPIZD_ID: TFloatField;
    tblStrMestaOPOMBA: TStringField;
    tblGosti: TFDTable;
    tblRacuni_plac: TFDTable;
    tblRacuni_placRACUN_ID: TFloatField;
    tblRacuni_placRACUN_ZAP: TFloatField;
    tblRacuni_placPOZICIJA: TFloatField;
    tblRacuni_placTIP_PLACILO_ID: TFloatField;
    tblRacuni_placPARTNER_ID: TFloatField;
    tblRacuni_placSTEVILKA: TStringField;
    tblRacuni_placZNESEK: TFloatField;
    tblRacuni_placNETO_ZNESEK: TFloatField;
    tblRacuni_placPROVIZIJA: TFloatField;
    tblRacuni_placSTATUS: TFloatField;
    tblRacuni_placDATUM_PLAC: TDateTimeField;
    tblRacuni_placOBRAT_ID: TFloatField;
    tblRacuni_placOSEBA_ID: TFloatField;
    tblRacuni_placREZERVACIJA_ID: TFloatField;
    tblRacuni_placDEVIZNI_ZNESEK: TFloatField;
    tblRacuni_placVALUTA_ID: TFloatField;
    tblRacuni_placNazivPlacila: TStringField;
    tblRacuni_placNazivPartnerja: TStringField;
    tblTip_placil: TFDTable;
    tblTip_placilTIP_PLACILO_ID: TFloatField;
    tblTip_placilTIP_PLACILO: TStringField;
    tblTip_placilKNJ_SIFRA: TStringField;
    tblTip_placilMETODA: TFloatField;
    tblTip_placilTIP_PARTNER: TFloatField;
    ListaRacunFakture: TwwLookupDialog;
    tblPartner: TFDTable;
    tblPartnerPARTNER_ID: TFloatField;
    tblPartnerOCE_PARTNER_ID: TFloatField;
    tblPartnerTIP_PARTNER: TFloatField;
    tblPartnerNAZIV: TStringField;
    tblPartnerNAS_ULICA: TStringField;
    tblPartnerPOSTA_ID: TStringField;
    tblPartnerNAZIVPOSTA: TStringField;
    tblPartnerDAVCNASTEVILKA: TFloatField;
    tblPartnerDRZAVA_ID: TFloatField;
    tblPartnerOBCINA_ID: TFloatField;
    tblPartnerZZZS_OE_IZP: TStringField;
    tblPartnerTEL: TStringField;
    tblPartnerFAX: TStringField;
    tblPartnerKON_OSEBA: TStringField;
    tblPartnerZIRO: TStringField;
    tblPartnerSKLIC: TStringField;
    tblPartnerRABAT: TFloatField;
    tblPartnerNAC_OBRACUN: TFloatField;
    tblPartnerPROVIZIJA: TFloatField;
    tblPartnerKLAVZULA: TFloatField;
    tblPartnerKONTO_DOB: TStringField;
    tblPartnerKONTO_KUP: TStringField;
    tblPartnerVRS_PROMET_DOB: TFloatField;
    tblPartnerVRS_PROMET_KUP: TFloatField;
    tblPartnerDOB_ROK_PLA: TFloatField;
    tblPartnerKATEGORIJA_ID: TFloatField;
    tblPartnerEMAIL: TStringField;
    tblPartnerOPOMBA: TStringField;
    tblPartnerNAZIVMEMO: TStringField;
    wstblRacFakt: TwwTable;
    wstblRacFaktRACUN_ID: TFloatField;
    wstblRacFaktRACUN_ZAP: TFloatField;
    wstblRacFaktZNESEK: TFloatField;
    wstblRacFaktVRED_POPUST: TFloatField;
    wstblRacFaktPARTNER_ID: TFloatField;
    wstblRacFaktSTATUS_PRENOS: TStringField;
    wstblRacFaktSTATUS_FAKT: TStringField;
    wstblRacFaktOpis_zapored: TStringField;
    wstblRacFaktNazivPartnerja: TStringField;
    tblRacFakt: TFDTable;
    wstblRacFaktOBRAT_ID: TFloatField;
    wstblRacFaktDATUM_PLAC: TDateTimeField;
    wstblRacFaktPROVIZIJA: TFloatField;
    tblRacFaktRACUN_ID: TFloatField;
    tblRacFaktRACUN_ZAP: TFloatField;
    tblRacFaktZNESEK: TFloatField;
    tblRacFaktVRED_POPUST: TFloatField;
    tblRacFaktPARTNER_ID: TFloatField;
    tblRacFaktPROVIZIJA: TFloatField;
    tblRacFaktSTATUS_PRENOS: TStringField;
    tblRacFaktSTATUS_FAKT: TStringField;
    tblRacFaktOBRAT_ID: TFloatField;
    tblRacFaktDATUM_PLAC: TDateTimeField;
    wstblRacuni_placRACUN_ID: TFloatField;
    wstblRacuni_placRACUN_ZAP: TFloatField;
    wstblRacuni_placPOZICIJA: TFloatField;
    wstblRacuni_placTIP_PLACILO_ID: TFloatField;
    wstblRacuni_placPARTNER_ID: TFloatField;
    wstblRacuni_placSTEVILKA: TStringField;
    wstblRacuni_placZNESEK: TFloatField;
    wstblRacuni_placNETO_ZNESEK: TFloatField;
    wstblRacuni_placPROVIZIJA: TFloatField;
    wstblRacuni_placSTATUS: TFloatField;
    wstblRacuni_placDATUM_PLAC: TDateTimeField;
    wstblRacuni_placOBRAT_ID: TFloatField;
    wstblRacuni_placOSEBA_ID: TFloatField;
    wstblRacuni_placREZERVACIJA_ID: TFloatField;
    wstblRacuni_placDEVIZNI_ZNESEK: TFloatField;
    wstblRacuni_placVALUTA_ID: TFloatField;
    wstblRacuni_placNazivPlacila: TStringField;
    wstblRacuni_placOpis_zapored: TStringField;
    wstblRacuni_placNazivPartnerja: TStringField;
    procedure dmRacFaktCreate(Sender: TObject);
    procedure wstblRacuni_placCalcFields(DataSet: TDataSet);
    procedure ListaRacunovInitDialog(Dialog: TwwLookupDlg);
    procedure wstblRacFaktCalcFields(DataSet: TDataSet);
    procedure wstblRacuni_placFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
  private
    { Private declarations }
    FTekociObrat : Integer;
  public
    { Public declarations }
    property TekociObrat:Integer read FTekociObrat write FTekociObrat;

    function IzberiRacun(var Racun,Zapored,Pozicija : LongInt) : boolean;
  end;

var
  dmRacFakt: TdmRacFakt;

implementation

{$R *.DFM}

procedure TdmRacFakt.dmRacFaktCreate(Sender: TObject);
begin
  tblStrMesta.Open;
  tblPartner.Open;
  tblGosti.Open;
  tblTip_placil.Open;
  tblRacuni.Open;
  tblRacuni_plac.Open;
  tblRacFakt.Open;

  wstblRacuni_plac.Open;
  wstblRacFakt.Open;
end;

procedure TdmRacFakt.wstblRacuni_placCalcFields(DataSet: TDataSet);
begin
  if (wstblRacuni_plac.State in [dsEdit,dsBrowse,dsCalcFields]) then begin
    case wstblRacuni_placRACUN_ZAP.AsInteger of
      0 :  wstblRacuni_plac['Opis_zapored'] := 'konèni'
      else wstblRacuni_plac['Opis_zapored'] := IntToStr(wstblRacuni_plac['RACUN_ZAP']) + '. vmesni';
    end;
  end;
end;

procedure TdmRacFakt.wstblRacuni_placFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept := (wstblRacuni_placPARTNER_ID.Value <> 0) AND
            ((wstblRacuni_plac['STATUS'] = 1) OR
             (wstblRacuni_plac['STATUS'] = 2));
end;

function TdmRacFakt.IzberiRacun(var Racun,Zapored,Pozicija : LongInt) : boolean;
begin
  with ListaRacunov do begin
    wstblRacuni_plac.Refresh;
    if Execute AND (wstblRacuni_placRACUN_ID.Value <> 0) then begin
      Racun := wstblRacuni_plac['RACUN_ID'];
      Zapored := wstblRacuni_plac['RACUN_ZAP'];
      Pozicija := wstblRacuni_plac['POZICIJA'];
      Result := true;
    end
    else begin
      Racun := 0;
      Zapored := 0;
      Pozicija := 0;
      Result := false;
    end;

    wstblRacuni_plac.CancelRange;
  end;
end;

procedure TdmRacFakt.ListaRacunovInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.Caption := 'Pregled raèunov';
  wstblRacuni_plac.IndexFieldNames := 'OBRAT_ID;DATUM_PLAC;TIP_PLACILO_ID;PARTNER_ID';
  wstblRacuni_plac.SetRange([TekociObrat],[TekociObrat]);
  {Dialog.Options := [opShowOKCancel,opShowSearchBy,opGroupControls];}
end;

{---------------------------------------------------------------}
procedure TdmRacFakt.wstblRacFaktCalcFields(DataSet: TDataSet);
begin
  if (wstblRacFakt.State in [dsEdit,dsBrowse,dsCalcFields]) then begin
    case wstblRacFaktRACUN_ZAP.AsInteger of
      0 :  wstblRacFakt['Opis_zapored'] := 'konèni'
      else wstblRacFakt['Opis_zapored'] := IntToStr(wstblRacFakt['RACUN_ZAP']) + '. vmesni';
    end;
  end;
end;

end.
