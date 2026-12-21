unit DataTecaji;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, wwidlg, Db, wwDialog, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTecaji = class(TDataModule)
    sqlTecaji: TFDQuery;
    IsciTecaj: TwwLookupDialog;
    sqlVrniTecaj: TFDQuery;
    sqlTecajiVALUTA_ID: TFloatField;
    sqlTecajiOZNAKA: TStringField;
    sqlTecajiNAZIV: TStringField;
    sqlTecajiEM: TFloatField;
    sqlTecajiNAK_TEC_EFE: TFloatField;
    sqlTecajiNAK_TEC_CEK: TFloatField;
    sqlTecajiSRE_TEC: TFloatField;
    sqlTecajiPRO_TEC_EFE: TFloatField;
    sqlTecajiPRO_TEC_CEK: TFloatField;
    sqlTecajiTIP_PLACILO_ID: TFloatField;
    sqlVrniTecajEM: TFloatField;
    sqlVrniTecajNAK_TEC_EFE: TFloatField;
    sqlVrniTecajNAK_TEC_CEK: TFloatField;
    sqlVrniTecajSRE_TEC: TFloatField;
    sqlVrniTecajPRO_TEC_EFE: TFloatField;
    sqlVrniTecajPRO_TEC_CEK: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function IsciTec(Datum : TdateTime; Tip : Integer; Prov : boolean;
                     var Tecaj : Double;
                     var Valuta : Integer;
                     var Oznaka : string) : boolean;

    function VrniTec(Datum : TdateTime; Tip, Valuta : Integer) : Double;
    function VrniOznakoValute(Valuta : Integer) : string;
    function VrniValuta_ID(Oznaka : String) : Integer;
  end;

var
  dmTecaji: TdmTecaji;

implementation

uses
  Global_params, DataSQL, UnitPrevod;

{$R *.DFM}

function TdmTecaji.IsciTec(Datum : TdateTime; Tip : Integer; Prov : boolean;
                           var Tecaj : Double;
                           var Valuta : Integer;
                           var Oznaka : string) : boolean;
Begin
  Result := false;
  sqlTecaji.Close;
  sqlTecaji.paramByName('Datum').AsDateTime:=Datum+1;
  sqlTecaji.Open;

  IsciTecaj.Caption := PrevedenTekst('Iskanje');

  if IsciTecaj.execute then begin
    Result := true;

    if sqlTecaji.FieldByName('EM').AsFloat <> 0 then begin

      if (Recepcija_prm='LARIX') OR (Recepcija_prm='ADRIA') OR DvojniTecaj_prm then begin
        case Tip of
          1 :  begin
// obracun, devizne cene
                 if SrednjiTecaj_prm = 1 then
                   Tecaj := sqlTecaji.FieldByName('SRE_TEC').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat

                 else if (SrednjiTecaj_prm = 2) AND (sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat <> 0) then
                   Tecaj := sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat

                 else
                   Tecaj := sqlTecaji.FieldByName('NAK_TEC_EFE').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat;

               end
          else begin
// devizna plaèila
                 if PlacilniTecaj_prm = 1 then
                   Tecaj := sqlTecaji.FieldByName('SRE_TEC').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat

                 else if (PlacilniTecaj_prm = 2) AND (sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat <> 0) then
                   Tecaj := sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat

                 else
                   Tecaj := sqlTecaji.FieldByName('NAK_TEC_EFE').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat;
               end;
        end;
      end
      else if Recepcija_prm='KRKA_ZDR' then begin
        case Tip of
          1 :  begin
                 if SrednjiTecaj_prm = 1 then
                   Tecaj := sqlTecaji.FieldByName('SRE_TEC').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat
                 else
                   Tecaj := sqlTecaji.FieldByName('NAK_TEC_EFE').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat;
               end
          else begin
                 if sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat <> 0 then
                   Tecaj := sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat /
                            sqlTecaji.FieldByName('EM').AsFloat

                 else begin
                   if SrednjiTecaj_prm = 1 then
                     Tecaj := sqlTecaji.FieldByName('SRE_TEC').AsFloat /
                              sqlTecaji.FieldByName('EM').AsFloat
                   else
                     Tecaj := sqlTecaji.FieldByName('NAK_TEC_EFE').AsFloat /
                              sqlTecaji.FieldByName('EM').AsFloat;
                 end;
               end;
        end;
      end
      else begin
        if SrednjiTecaj_prm = 1 then
          Tecaj := sqlTecaji.FieldByName('SRE_TEC').AsFloat /
                   sqlTecaji.FieldByName('EM').AsFloat

        else if (SrednjiTecaj_prm = 2) AND (sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat <> 0) then
          Tecaj := sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat /
                   sqlTecaji.FieldByName('EM').AsFloat

        else
          Tecaj := sqlTecaji.FieldByName('NAK_TEC_EFE').AsFloat /
                   sqlTecaji.FieldByName('EM').AsFloat;
      end;

            { if SrednjiTecaj_prm = 1 then
                Tecaj := sqlTecaji.FieldByName('SRE_TEC').AsFloat /
                         sqlTecaji.FieldByName('EM').AsFloat
              else if SrednjiTecaj_prm = 2 then
                Tecaj := sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat /
                         sqlTecaji.FieldByName('EM').AsFloat
              else
                Tecaj := sqlTecaji.FieldByName('NAK_TEC_EFE').AsFloat /
                         sqlTecaji.FieldByName('EM').AsFloat;
            }
    end
    else
      Tecaj := 1;


    if Prov AND (Tip=2) then     {provizija se upošteva samo pri plaèilu}
      Tecaj := Tecaj * (100-ProvizijaMenj_prm) / 100;

    Valuta := sqlTecaji.FieldByName('VALUTA_ID').AsInteger;
    Oznaka := sqlTecaji.FieldByName('OZNAKA').AsString;
  end;
  sqlTecaji.Close;
end;


function TdmTecaji.VrniTec(Datum : TdateTime; Tip, Valuta : Integer) : Double;
begin
  Result := 1;

  sqlVrniTecaj.Close;
  sqlVrniTecaj.paramByName('Datum').AsDateTime:=Datum+1;
  sqlVrniTecaj.paramByName('Valuta').AsInteger:=Valuta;
  sqlVrniTecaj.Open;

  if (not (sqlVrniTecaj.EOF AND sqlVrniTecaj.BOF)) AND
     (sqlVrniTecaj.FieldByName('EM').AsFloat <> 0) then begin

    if (Recepcija_prm='LARIX') OR (Recepcija_prm='ADRIA') OR DvojniTecaj_prm then begin
      case Tip of
        1 :  begin
// obracun, devizne cene
               if SrednjiTecaj_prm = 1 then
                 Result := sqlVrniTecaj.FieldByName('SRE_TEC').AsFloat /
                          sqlVrniTecaj.FieldByName('EM').AsFloat

               else if (SrednjiTecaj_prm = 2) AND (sqlVrniTecaj.FieldByName('PRO_TEC_CEK').AsFloat <> 0) then
                 Result := sqlVrniTecaj.FieldByName('PRO_TEC_CEK').AsFloat /
                          sqlVrniTecaj.FieldByName('EM').AsFloat

               else
                 Result := sqlVrniTecaj.FieldByName('NAK_TEC_EFE').AsFloat /
                          sqlVrniTecaj.FieldByName('EM').AsFloat;

             end
        else begin
// devizna plaèila
               if PlacilniTecaj_prm = 1 then
                 Result := sqlVrniTecaj.FieldByName('SRE_TEC').AsFloat /
                          sqlVrniTecaj.FieldByName('EM').AsFloat

               else if (PlacilniTecaj_prm = 2) AND (sqlVrniTecaj.FieldByName('PRO_TEC_CEK').AsFloat <> 0) then
                 Result := sqlVrniTecaj.FieldByName('PRO_TEC_CEK').AsFloat /
                          sqlVrniTecaj.FieldByName('EM').AsFloat

               else
                 Result := sqlVrniTecaj.FieldByName('NAK_TEC_EFE').AsFloat /
                          sqlVrniTecaj.FieldByName('EM').AsFloat;
             end;
      end;
    end
    else if Recepcija_prm='KRKA_ZDR' then begin
      case Tip of
        1 :  begin
               if SrednjiTecaj_prm = 1 then
                 Result := sqlVrniTecaj.FieldByName('SRE_TEC').AsFloat /
                           sqlVrniTecaj.FieldByName('EM').AsFloat
               else
                 Result := sqlVrniTecaj.FieldByName('NAK_TEC_EFE').AsFloat /
                           sqlVrniTecaj.FieldByName('EM').AsFloat;
             end
        else begin
               if sqlVrniTecaj.FieldByName('PRO_TEC_CEK').AsFloat <> 0 then
                 Result := sqlVrniTecaj.FieldByName('PRO_TEC_CEK').AsFloat /
                           sqlVrniTecaj.FieldByName('EM').AsFloat

               else begin
                 if SrednjiTecaj_prm = 1 then
                   Result := sqlVrniTecaj.FieldByName('SRE_TEC').AsFloat /
                             sqlVrniTecaj.FieldByName('EM').AsFloat
                 else
                   Result := sqlVrniTecaj.FieldByName('NAK_TEC_EFE').AsFloat /
                             sqlVrniTecaj.FieldByName('EM').AsFloat;
               end;
             end;
      end;
    end
    else begin
      if SrednjiTecaj_prm = 1 then
        Result := sqlVrniTecaj.FieldByName('SRE_TEC').AsFloat /
                  sqlVrniTecaj.FieldByName('EM').AsFloat

      else if (SrednjiTecaj_prm = 2) AND (sqlVrniTecaj.FieldByName('PRO_TEC_CEK').AsFloat <> 0) then
        Result := sqlVrniTecaj.FieldByName('PRO_TEC_CEK').AsFloat /
                  sqlVrniTecaj.FieldByName('EM').AsFloat

      else
        Result := sqlVrniTecaj.FieldByName('NAK_TEC_EFE').AsFloat /
                  sqlVrniTecaj.FieldByName('EM').AsFloat;
    end;

           { if SrednjiTecaj_prm = 1 then
               Result := sqlVrniTecaj.FieldByName('SRE_TEC').AsFloat /
                         sqlVrniTecaj.FieldByName('EM').AsFloat
             else if SrednjiTecaj_prm = 2 then
               Result := sqlTecaji.FieldByName('PRO_TEC_CEK').AsFloat /
                         sqlTecaji.FieldByName('EM').AsFloat
             else
               Result := sqlVrniTecaj.FieldByName('NAK_TEC_EFE').AsFloat /
                         sqlVrniTecaj.FieldByName('EM').AsFloat;
           }
  end
  else
    Result := 1;

  sqlVrniTecaj.Close;
end;

function TdmTecaji.VrniOznakoValute(Valuta : Integer) : string;
begin
  Result := '';
  try
    dmSQL.Query('select OZNAKA from VALUTA where VALUTA_ID='+IntToStr(Valuta), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('OZNAKA').AsString;
  except
  end;
end;

function TdmTecaji.VrniValuta_ID(Oznaka : String) : Integer;
begin
  Result := 0;
  try
    dmSQL.Query('select VALUTA_ID from VALUTA where OZNAKA='+#39+Oznaka+#39, 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger;
  except
  end;
end;

(*

 datum_1:='TO_DATE('''+DateToStr(Datum+1)+''',''DD.MM.YYYY'')';
st1:=
'SELECT TECAJ.VALUTA_ID, VALUTA.OZNAKA,  VALUTA.NAZIV, TECAJ.EM, TECAJ.NAK_TEC_EFE, TECAJ.NAK_TEC_CEK, '+
'TECAJ.SRE_TEC, TECAJ.PRO_TEC_EFE, TECAJ.PRO_TEC_CEK, VALUTA.TIP_PLACILO_ID '+
'FROM TECAJ, TECAJNICA, VALUTA WHERE TECAJ.VALUTA_ID=VALUTA.VALUTA_ID AND '+
'TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND '+
'TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA '+
'WHERE DAT_VELJ_OD <='+datum_1 +') ORDER BY VALUTA.VALUTA_ID';

*)

end.
