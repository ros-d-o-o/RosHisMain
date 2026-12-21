unit FormIzbiraStoritev;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Mask, DBCtrls, ExtCtrls, Grids, DBGrids, Buttons, Wwdbigrd, 
  Wwdbgrid, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmIzbiraStoritev = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    grdPrenos: TDBGrid;
    sqlIzbiraDS: TFDQuery;
    dsIzbiraDS: TDataSource;
    sqlIzbiraDSPRIJAVA_ID: TFloatField;
    sqlIzbiraDSPREMESTITEV_ID: TFloatField;
    sqlIzbiraDSOBRAT_ID: TFloatField;
    sqlIzbiraDSVRSTA_PROSTORA: TFloatField;
    sqlIzbiraDSTIP_PROSTOR_ID: TFloatField;
    sqlIzbiraDSPROSTOR_ID: TFloatField;
    sqlIzbiraDSSTATUS: TStringField;
    sqlIzbiraDSDAT_ZAC: TDateTimeField;
    sqlIzbiraDSDAT_KON: TDateTimeField;
    sqlIzbiraDSVRSTA_STORITVE: TFloatField;
    sqlIzbiraDSSTORITEV_ID: TFloatField;
    sqlIzbiraDSCENIK_AI: TFloatField;
    sqlIzbiraDSCENA_SIT: TFloatField;
    sqlIzbiraDSCENA_VLT: TFloatField;
    sqlIzbiraDSJEZIKOVNA_SKUPINA: TFloatField;
    sqlIzbiraDSVALUTA_ID: TFloatField;
    sqlIzbiraDSPOPUST_ID: TFloatField;
    sqlIzbiraDSPOPUST_ODS: TFloatField;
    sqlIzbiraDSAG_POPUST_ID: TFloatField;
    sqlIzbiraDSAG_POPUST_ODS: TFloatField;
    sqlIzbiraDSDAT_PLACILO: TDateTimeField;
    sqlIzbiraDSPRIJAVLJEN: TStringField;
    sqlIzbiraDSKOLICINA: TFloatField;
    sqlIzbiraDSIZPIS_DANE: TFloatField;
    sqlIzbiraDSNAC_OBR_STORITEV: TFloatField;
    sqlIzbiraDSRACUN_ID_PLACILO: TFloatField;
    sqlIzbiraDSRACUN_ZAP_PLACILO: TFloatField;
    sqlIzbiraDSPOGODBA_ID: TFloatField;
    sqlIzbiraDSOSEBA_ID: TFloatField;
    sqlIzbiraDSOBLIKA_STORITVE: TFloatField;
    sqlIzbiraDSOBROKI: TStringField;
    sqlIzbiraDSImeGosta: TStringField;
    sqlIzbiraDSStoritev: TStringField;
    sqlIzbiraDSCena: TFloatField;
    sqlIzbiraDSZnesek: TFloatField;
    sqlIzbiraDSOznaka: TStringField;
    Label2: TLabel;
    Label3: TLabel;
    procedure sqlIzbiraDSCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    function IzberiStoritve : boolean;
  end;

var
  frmIzbiraStoritev: TfrmIzbiraStoritev;

implementation

uses
  Globals, UnitListeREC, DataOdjava, DataStor_Cenik, DataSQL, Global_params;

{$R *.DFM}

function TfrmIzbiraStoritev.IzberiStoritve : boolean;
var
  I : Integer;

  procedure OznaciZapis;
  begin
    dmSQL.Exec('update PREMESTITEV set RACUN_ZAP_PLACILO = 99 '+
               ' where PRIJAVA_ID='+IntToStr(sqlIzbiraDSPRIJAVA_ID.AsInteger)+
                 ' and PREMESTITEV_ID='+IntToStr(sqlIzbiraDSPREMESTITEV_ID.AsInteger),'DBRECEPC');

    {sqlIzbiraDS.Edit;
    sqlIzbiraDSRACUN_ZAP_PLACILO.AsInteger := 99;
    sqlIzbiraDS.Post;}
  end;

begin
  if dmOdjava.Hotelski_prosti = 0 then
    Label2.Caption := AnsiUpperCase(Hotelski_str)
  else
    Label2.Caption := AnsiUpperCase(Prosti_str);  {'PROSTI';}

  sqlIzbiraDS.Close;
  sqlIzbiraDS.paramByName('Prijava').AsInteger := dmOdjava.tblRacuniPRIJAVA_ID.AsInteger;
  sqlIzbiraDS.paramByName('Racun').AsInteger := dmOdjava.tblRacuniRACUN_ID.AsInteger;
  sqlIzbiraDS.paramByName('NacObr').AsInteger := dmOdjava.Hotelski_prosti;
  sqlIzbiraDS.Open;
{
where PREMESTITEV.VRSTA_STORITVE>4 and
      nvl(PREMESTITEV.OBLIKA_STORITVE,0)=0 and
      PREMESTITEV.RACUN_ZAP_PLACILO is NULL and
      PREMESTITEV.PRIJAVLJEN='D' and
      PREMESTITEV.PRIJAVA_ID = :Prijava
order by PREMESTITEV.PRIJAVA_ID,PREMESTITEV.DAT_ZAC
}

  ActiveControl := grdPrenos;
                                                  
  Result := ShowModal = mrOK;

  if Result then begin
    with grdPrenos, grdPrenos.datasource.dataset do begin
      if SelectedRows.Count > 0 then begin
        for I:= 0 to SelectedRows.Count-1 do begin
          GotoBookmark(TBookmark(SelectedRows.items[i]));

          OznaciZapis;

        end;
      end
      else begin
        sqlIzbiraDS.First;
        while not sqlIzbiraDS.EOF do begin

          OznaciZapis;

          sqlIzbiraDS.Next;
        end;
      end;
    end;

  end;
  sqlIzbiraDS.Close;
end;

procedure TfrmIzbiraStoritev.sqlIzbiraDSCalcFields(DataSet: TDataSet);
begin
  if sqlIzbiraDSVALUTA_ID.AsInteger = VodilnaValuta_prm then
    sqlIzbiraDS['Cena'] := sqlIzbiraDSCENA_SIT.AsFloat
  else
    sqlIzbiraDS['Cena'] := sqlIzbiraDSCENA_VLT.AsFloat;

  sqlIzbiraDSZnesek.AsFloat := sqlIzbiraDSKOLICINA.AsFloat * sqlIzbiraDSCena.AsFloat;

  sqlIzbiraDS['Oznaka'] := OznakaValute(sqlIzbiraDSVALUTA_ID.AsInteger);

  sqlIzbiraDS['ImeGosta'] := NazivGosta_prijava(sqlIzbiraDSPRIJAVA_ID.AsInteger);
  sqlIzbiraDS['Storitev'] := NazivStoritve(sqlIzbiraDSVRSTA_STORITVE.AsInteger,sqlIzbiraDSSTORITEV_ID.AsInteger);

end;

end.
