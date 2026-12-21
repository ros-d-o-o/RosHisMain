unit DataPartner;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, wwDialog, wwidlg, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPartner = class(TDataModule)
    ListaPartner: TwwLookupDialog;
    dsPartner: TwwDataSource;
    wstblPartner: TFDQuery;
    wstblPartnerPARTNER_ID: TFloatField;
    wstblPartnerOCE_PARTNER_ID: TFloatField;
    wstblPartnerTIP_PARTNER: TFloatField;
    wstblPartnerNAZIV: TStringField;
    wstblPartnerNAS_ULICA: TStringField;
    wstblPartnerPOSTA_ID: TStringField;
    wstblPartnerNAZIVPOSTA: TStringField;
    wstblPartnerDAVCNASTEVILKA: TFloatField;
    wstblPartnerDRZAVA_ID: TFloatField;
    wstblPartnerOBCINA_ID: TFloatField;
    wstblPartnerZZZS_OE_IZP: TStringField;
    wstblPartnerKON_OSEBA: TStringField;
    wstblPartnerZIRO: TStringField;
    wstblPartnerSKLIC: TStringField;
    wstblPartnerRABAT: TFloatField;
    wstblPartnerNAC_OBRACUN: TFloatField;
    wstblPartnerPROVIZIJA: TFloatField;
    wstblPartnerKLAVZULA: TFloatField;
    wstblPartnerKONTO_DOB: TStringField;
    wstblPartnerKONTO_KUP: TStringField;
    wstblPartnerVRS_PROMET_DOB: TFloatField;
    wstblPartnerVRS_PROMET_KUP: TFloatField;
    wstblPartnerDOB_ROK_PLA: TFloatField;
    wstblPartnerKATEGORIJA_ID: TFloatField;
    wstblPartnerEMAIL: TStringField;
    wstblPartnerOPOMBA: TStringField;
    wstblPartnerNAZIVMEMO: TStringField;
    wstblPartnerDAT_PP: TDateTimeField;
    wstblPartnerDAT_ZP: TDateTimeField;
    wstblPartnerIZVOR: TStringField;
    wstblPartnerTIP_DAVCNEGA_ZAV: TFloatField;
    wstblPartnerDAVCNAST: TStringField;
    wstblPartnerTEL: TStringField;
    wstblPartnerFAX: TStringField;
    procedure dmPartnerCreate(Sender: TObject);
    procedure ListaPartnerInitDialog(Dialog: TwwLookupDlg);
    procedure wstblPartnerBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
    Oblika : integer;
  public
    { Public declarations }
    AktivenPart:Integer;
    function PartnerObstaja(Part:Integer; var pozor : boolean):Boolean;
    function IzberiPartnerja(Tip : LongInt; var Partner : LongInt) : boolean;
  end;

var
  dmPartner: TdmPartner;

implementation

uses
  Global_params, UnitListeREC, UnitPrevod;

{$R *.DFM}

procedure TdmPartner.dmPartnerCreate(Sender: TObject);
begin
  AktivenPart:=0;
  wstblPartner.UpdateOptions.RequestLive := NoviKreditor_prm;
  wstblPartner.Open;
end;

function TdmPartner.PartnerObstaja(Part:Integer; var pozor : boolean):Boolean;
begin
  Result := false;
  pozor := false;
  if Part=0 then Exit;

  if (wstblPartner.State=dsInactive) OR (AktivenPart<>Part) then begin
    AktivenPart:=Part;
    wstblPartner.Close;
    wstblPartner.Open;
  end;

  Result := wstblPartnerPARTNER_ID.AsInteger = Part;
  if Result then
    pozor := wstblPartnerKATEGORIJA_ID.AsInteger = 2;

end;


{------------------ Lista partnerjev ----------------------------}
function TdmPartner.IzberiPartnerja(Tip : LongInt; var Partner : LongInt) : boolean;
var Sifra:integer;
    Naziv:string;
begin
  with ListaPartner do begin
    Oblika := Tip;

    if Oblika <> TipKreditor_prm then begin
      if ListaPartnerjevTip(Oblika,Sifra,Naziv) then begin
        Partner := Sifra;
        Result := true;
      end
      else begin
        Partner := 0;
        Result := false;
      end;
    end
    else begin
      if ListaKredKartic(Sifra,Naziv) then begin
        Partner := Sifra;
        Result := true;
      end
      else begin
        Partner := 0;
        Result := false;
      end;
      {if Oblika = TipKreditor_prm then begin
        wstblPartner.IndexFieldNames := 'TIP_PARTNER;NAZIV';
        wstblPartner.SetRange([Oblika],[Oblika]);
      end
      else
        wstblPartner.IndexFieldNames := 'NAZIV';

      wstblPartner.Refresh;
      if Execute AND (wstblPartnerPARTNER_ID.Value <> 0) then begin
        Partner := wstblPartner['PARTNER_ID'];
        Result := true;
      end
      else begin
        Partner := 0;
        Result := false;
      end;}
    end;
    {wstblPartner.CancelRange;}
  end;
end;

procedure TdmPartner.ListaPartnerInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];

  Dialog.Caption := PrevedenTekst('Pregled partnerjev');

  {wstblPartner.IndexFieldNames := 'NAZIV';}
end;

procedure TdmPartner.wstblPartnerBeforeOpen(DataSet: TDataSet);
begin
  wstblPartner.ParamByName('TekociPart').AsInteger:=AktivenPart;
end;

end.
