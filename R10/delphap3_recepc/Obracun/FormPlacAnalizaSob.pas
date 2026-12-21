unit FormPlacAnalizaSob;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, 
  MipsComp, Db, Wwdbigrd, Wwdbgrid, Wwdatsrc, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPlacAnalizaSob = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EditObrat: TEdit;
    EditDatumDo: TMaskEdit;
    EditDatumOd: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj_S: TBitBtn;
    Label5: TLabel;
    edtDoSobe: TEdit;
    Label6: TLabel;
    edtOdSobe: TEdit;
    pnlSkupaj: TPanel;
    grdAnaliza: TwwDBGrid;
    sqlPlacAnaliza: TFDQuery;
    dsPlacAnaliza: TwwDataSource;
    sqlPlacAnalizaPRIJAVA_ID: TFloatField;
    sqlPlacAnalizaIMEGOSTA: TStringField;
    sqlPlacAnalizaPROSTOR_ID: TFloatField;
    sqlPlacAnalizaDAT_ZAC: TDateTimeField;
    sqlPlacAnalizaDAT_KON: TDateTimeField;
    sqlPlacAnalizaVRSTA_STORITVE: TFloatField;
    sqlPlacAnalizaSTORITEV_ID: TFloatField;
    sqlPlacAnalizaNAZIV: TStringField;
    sqlPlacAnalizaVALUTA_ID: TFloatField;
    sqlPlacAnalizaOZNAKA: TStringField;
    sqlPlacAnalizaCENA_NOCITVE: TFloatField;
    sqlPlacAnalizaCENA_VLT: TFloatField;
    sqlPlacAnalizaVALUTA: TStringField;
    sqlPlacAnalizaPOPUST_ODS: TFloatField;
    sqlPlacAnalizaKOLICINA: TFloatField;
    sqlPlacAnalizaVRED_NOCITVE: TFloatField;
    sqlPlacAnalizaVRED_VLT: TFloatField;
    sqlPlacAnalizaRACUN_ID_PLACILO: TFloatField;
    sqlPlacAnalizaRACUN_ZAP_PLACILO: TFloatField;
    sqlPlacAnalizaZNESEK_RACUNA: TFloatField;
    sqlPlacAnalizaZNESEK_BIVANJA: TFloatField;
    sqlPlacAnalizaPOPUST_BIVANJA: TFloatField;
    sqlPlacAnalizaPROCENT_POPUSTOV: TFloatField;
    sqlPlacAnalizaPLAC_BIVANJE: TFloatField;
    sqlPlacAnalizaOBLIKA_STORITVE: TFloatField;
    sqlPA_MS: TFDQuery;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    sqlPlacAnaliza_old: TFDQuery;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskaj_SClick(Sender: TObject);
    procedure grdAnalizaEnter(Sender: TObject);
    procedure sqlPlacAnalizaCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    OdSobe,DoSobe : LongInt;
    TipProstora : LongInt;
  public
    { Public declarations }
    procedure ObdelajAnalizoSob;
  end;

var
  frmPlacAnalizaSob: TfrmPlacAnalizaSob;

implementation

uses
  DataStor_Cenik, DataSQL, UnitKonvertSQL, Global_params, DataObracun, AppGlob, 
  FormQR_AnalizaSob, FormQR_AnalizaPlacSob, OdjavaGlob, AsciiStandard, FormStylesRcp;

{$R *.DFM}

procedure TfrmPlacAnalizaSob.ObdelajAnalizoSob;
var
  D : TDateTime;

  procedure PostaviSobe;
  begin
    with dmObracun do begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select MIN(PROSTOR_ID) as Od_S from PROSTOR '+
                  ' where VRSTA_PROSTORA=0 AND OBRAT_ID='+IntToStr(TekociObrat)), 'dbRecepc');
      if not dmSQL.Prazno then
        OdSobe := dmSQL.SQL.FieldByName('Od_S').AsInteger
      else
        OdSobe := 0;

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select MAX(PROSTOR_ID) as Do_S from PROSTOR '+
                  ' where VRSTA_PROSTORA=0 AND OBRAT_ID='+IntToStr(TekociObrat)), 'dbRecepc');
      if not dmSQL.Prazno then
        DoSobe := dmSQL.SQL.FieldByName('Do_S').AsInteger
      else
        DoSobe := 0;
    end;
  end;

begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    PostaviSobe;
    edtOdSobe.Text := IntToStr(OdSobe);
    edtDoSobe.Text := IntToStr(DoSobe);

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);
    ActiveControl := edtOdSobe;

    DatumOd := Int(D);
    DatumDo := Int(D);

    TipProstora := 1;
    try
      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                  'where inverti.prostor_id=0 '+
                   ' and inverti.OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and inverti.datum >= '+FormatSQLDate(DatumOd)+
                   ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
    except
    end;


   { PostaviPregled(Self); }

    ShowModal;

  end;
end;

{
select PREM.PRIJAVA_ID, PREM.PROSTOR_ID, 
       PREM.IMEGOSTA, PREM.DAT_PRI, PREM.DAT_ODH, 
       PREM.VRSTA_STORITVE, PREM.STORITEV_ID, PREM.STORITEV_NAZIV, 
       PREM.NOCITVE, 
       PREM.KOLICINA,
       PREM.CENA_SIT,
       RAC_STOR.PROC_POP,
       (PREM.KOLICINA*PREM.CENA_SIT) * (100-RAC_STOR.PROC_POP) / 100 as PROMET,
       PREM.STR_MESTO, PREM.STR_MESTO_NAZIV,
       PREM.RACUN_ID,PREM.RACUN_ZAP
from (
select PRIJAVA.PRIJAVA_ID, PREM_SOBA.PROSTOR_ID,
       GOST.NAZIV IMEGOSTA, Trunc(PRIJAVA.DAT_PRI) as DAT_PRI, PRIJAVA.DAT_ODH,
       PREM_STOR.VRSTA_STORITVE, PREM_STOR.STORITEV_ID, STORITEV.NAZIV STORITEV_NAZIV,
       PREM_STOR.NOCITVE,
       PREM_STOR.KOLICINA,
       PREM_STOR.CENA_SIT,
       PREM_STOR.STR_MESTO, STR_MESTO.NAZIV STR_MESTO_NAZIV,
       PREM_STOR.RACUN_ID,PREM_STOR.RACUN_ZAP
from PRIJAVA,GOST,STR_MESTO,STORITEV,
     (select PREMESTITEV.PRIJAVA_ID,PREMESTITEV.PROSTOR_ID
        from PREMESTITEV
       where PREMESTITEV.VRSTA_STORITVE = 3
         and PREMESTITEV.STATUS = 'A') PREM_SOBA,
     (select PRIJAVA_ID,VRSTA_STORITVE,STORITEV_ID,
             sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve,
             sum(KOLICINA) as KOLICINA,
      	     CENA_SIT,
      	     STR_MESTO,
             RACUN_ID,RACUN_ZAP
      from (select PREMESTITEV.PRIJAVA_ID,
            	   PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,
                   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),
                          1, decode(PREMESTITEV.OBLIKA_STORITVE, 1, PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC), PREMESTITEV.KOLICINA),
                          PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)) as KOLICINA,
            	   PREMESTITEV.CENA_SIT, PREMESTITEV.POPUST_ODS, PREMESTITEV.VALUTA_ID,
            	   PREMESTITEV.OSEBA_ID as STR_MESTO,
                   PREMESTITEV.RACUN_ID_PLACILO as RACUN_ID, PREMESTITEV.RACUN_ZAP_PLACILO RACUN_ZAP
            from PREMESTITEV)
      group by PRIJAVA_ID,VRSTA_STORITVE,STORITEV_ID,
               CENA_SIT,STR_MESTO,RACUN_ID, RACUN_ZAP
      having sum(KOLICINA) <> 0 OR CENA_SIT <> 0) PREM_STOR
where PRIJAVA.GOST_ID = GOST.GOST_ID
  and PREM_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)
  and PREM_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+)
  and PREM_STOR.STR_MESTO = STR_MESTO.STR_MESTO_ID(+)
  and PRIJAVA.PRIJAVA_ID = PREM_SOBA.PRIJAVA_ID
  and PRIJAVA.PRIJAVA_ID = PREM_STOR.PRIJAVA_ID
  and PRIJAVA.PRIJAVA_ID in ( select RACUNI.PRIJAVA_ID
								  from RACUNI
								  where RACUNI.STATUS <> 3
								    and RACUNI.PRIJAVA_ID <> 0
								    and RACUNI.OBRAT_ID = :Obrat
              							    and RACUNI.DATUM_RACUNA >= :DatOd
								    and RACUNI.DATUM_RACUNA <= :DatDo
								  union
								  select RACUN_PRIJAVE.PRIJAVA_ID
						     	  from RACUN_PRIJAVE,RACUNI
						     	  where RACUN_PRIJAVE.STATUS <> 3
								    and RACUNI.STATUS <> 3
								    and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID
								    and RACUNI.OBRAT_ID = :Obrat
								    and RACUNI.DATUM_RACUNA >= :DatOd
								    and RACUNI.DATUM_RACUNA <= :DatDo
								 )
) PREM,
(
SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,
       RACUN_STORITVE.VRSTA_STORITVE,
       RACUN_STORITVE.STORITEV_ID,
       decode(sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT),0,0,
              sum(RACUN_STORITVE.VREDNOST_POPUSTA)*100/sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)) as PROC_POP
FROM RACUNI,RACUN_STORITVE
WHERE RACUNI.OBRAT_ID = :Obrat
  and RACUNI.DATUM_RACUNA >= :DatOd
  and RACUNI.DATUM_RACUNA <= :DatDo
  and RACUNI.STATUS <> 3
  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID
  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP
GROUP BY RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,
       RACUN_STORITVE.VRSTA_STORITVE,
       RACUN_STORITVE.STORITEV_ID
) RAC_STOR
WHERE PREM.RACUN_ID = RAC_STOR.RACUN_ID
  and PREM.RACUN_ZAP = RAC_STOR.RACUN_ZAP
  and PREM.VRSTA_STORITVE = RAC_STOR.VRSTA_STORITVE
  and PREM.STORITEV_ID = RAC_STOR.STORITEV_ID
  and PREM.PROSTOR_ID >= :SobaOd
  and PREM.PROSTOR_ID <= :SobaDo


--------------------------------------

select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH,PROSTOR_ID,
       PREM.RACUN_ID,PREM.RACUN_ZAP, 
	   Nocitve, 
	   Promet_H, Proc_H, Promet_H * (100-Proc_H) / 100 as Real_H, 
	   Promet_D, Proc_D, Promet_D * (100-Proc_D) / 100 as Real_D, 
	   Promet_Z, Proc_Z, Promet_Z * (100-Proc_Z) / 100 as Real_Z, 
	   Promet_T, Proc_T, Promet_T * (100-Proc_T) / 100 as Real_T 
from ( 
select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH,RACUN_ID,RACUN_ZAP, 
       max(PROSTOR_ID) as PROSTOR_ID, 
       sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve, 
       sum(decode(VRSTA_STORITVE,3, 
                  KOLICINA*CENA_SIT,0)) as Promet_H, 
       sum(decode(VRSTA_STORITVE, 
                  5,KOLICINA*CENA_SIT, 
       		      8,KOLICINA*CENA_SIT,0)) as Promet_D, 
       sum(decode(VRSTA_STORITVE, 
                  6,KOLICINA*CENA_SIT, 
       		      7,KOLICINA*CENA_SIT,0)) as Promet_Z, 
       sum(decode(VRSTA_STORITVE,4, 
                  KOLICINA*CENA_SIT,0)) as Promet_T 
from ( 
select PREMESTITEV.PRIJAVA_ID,decode(PREMESTITEV.VRSTA_STORITVE,3, decode(PREMESTITEV.STATUS,'A',PREMESTITEV.PROSTOR_ID,0),0) PROSTOR_ID, 
       GOST.NAZIV IMEGOSTA, Trunc(PRIJAVA.DAT_PRI) as DAT_PRI, PRIJAVA.DAT_ODH, 
       Trunc(PREMESTITEV.DAT_ZAC) as DAT_ZAC, PREMESTITEV.DAT_KON, PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, 
       PREMESTITEV.VALUTA_ID, PREMESTITEV.CENA_SIT, PREMESTITEV.POPUST_ODS, 
       decode(sign(PREMESTITEV.VRSTA_STORITVE-4), 
              1, decode(PREMESTITEV.OBLIKA_STORITVE, 1, PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC), PREMESTITEV.KOLICINA), 
              PREMESTITEV.DAT_KON-Trunc(PREMESTITEV.DAT_ZAC)) as KOLICINA, 
       PREMESTITEV.RACUN_ID_PLACILO as RACUN_ID, PREMESTITEV.RACUN_ZAP_PLACILO RACUN_ZAP 
from PREMESTITEV,PRIJAVA,GOST 
where PREMESTITEV.PRIJAVA_ID in ( select RACUNI.PRIJAVA_ID 
								  from RACUNI 
								  where RACUNI.STATUS <> 3 
								    and RACUNI.PRIJAVA_ID <> 0 
								    and RACUNI.OBRAT_ID = :Obrat 
									and RACUNI.DATUM_RACUNA >= :DatOd 
								    and RACUNI.DATUM_RACUNA <= :DatDo 
								  union 
								  select RACUN_PRIJAVE.PRIJAVA_ID 
						     	  from RACUN_PRIJAVE,RACUNI 
						     	  where RACUN_PRIJAVE.STATUS <> 3 
								    and RACUNI.STATUS <> 3 
								    and RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID 
								    and RACUNI.OBRAT_ID = :Obrat 
									and RACUNI.DATUM_RACUNA >= :DatOd 
								    and RACUNI.DATUM_RACUNA <= :DatDo 
								 ) 
  and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID 
  and PRIJAVA.GOST_ID = GOST.GOST_ID 
) 
group by PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH,RACUN_ID,RACUN_ZAP 
) PREM, 
( 
SELECT RACUN_ID, RACUN_ZAP, 
       decode(Promet_H,0,0, Pop_H*100/Promet_H) as Proc_H, 
       decode(Promet_D,0,0, Pop_D*100/Promet_D) as Proc_D, 
       decode(Promet_Z,0,0, Pop_Z*100/Promet_Z) as Proc_Z, 
       decode(Promet_T,0,0, Pop_T*100/Promet_T) as Proc_T 
from ( 
SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.KOLICINA,0)) as Nocitve, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3, 
                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE, 
                  5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT, 
       		      8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE, 
                  6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT, 
         		  7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4, 
                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_T, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3, 
                  RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Pop_H, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE, 
                  5,RACUN_STORITVE.VREDNOST_POPUSTA, 
       		      8,RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Pop_D, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE, 
                  6,RACUN_STORITVE.VREDNOST_POPUSTA, 
         		  7,RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Pop_Z, 
       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,
                  RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Pop_T,
		SUM(RACUN_STORITVE.VREDNOST_POPUSTA) POPUST_BIVANJA
FROM RACUNI,RACUN_STORITVE
WHERE RACUNI.OBRAT_ID = :Obrat
  and RACUNI.DATUM_RACUNA >= :DatOd
  and RACUNI.DATUM_RACUNA <= :DatDo
  and RACUNI.STATUS <> 3
  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID
  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP
GROUP BY RACUNI.RACUN_ID, RACUNI.RACUN_ZAP
)
) RAC_STOR
WHERE PREM.RACUN_ID = RAC_STOR.RACUN_ID
  and PREM.RACUN_ZAP = RAC_STOR.RACUN_ZAP
  and PREM.PROSTOR_ID >= :SobaOd
  and PREM.PROSTOR_ID <= :SobaDo
}

procedure TfrmPlacAnalizaSob.PostaviPregled(Sender: TObject);

{

SELECT RS.PRIJAVA_ID, G.NAZIV ImeGosta,
       R.PROSTOR_ID,
       Min(RS.DATUM) as DAT_ZAC, Max(RS.DATUM) as DAT_KON,
       RS.VRSTA_STORITVE, RS.STORITEV_ID, S.NAZIV,
       RS.VALUTA_ID, V.OZNAKA,
       RS.CENA_SIT CENA_NOCITVE,
       RS.CENA_VLT, 'EUR' VALUTA,
       0 POPUST_ODS,
       SUM(RS.KOLICINA) as KOLICINA,
       SUM(RS.VREDNOST_POPUSTA) POP,
       --VR.CENA,
       sum((RS.CENA_SIT - VR_OBR.CENA) * RS.KOLICINA) as VRED_NOCITVE,
       SUM(RS.CENA_SIT*RS.KOLICINA) as VRED_NOCITVE,
       SUM(RS.CENA_VLT*RS.KOLICINA) as VRED_VLT,
       R.RACUN_ID RACUN_ID_PLACILO, R.RACUN_ZAP RACUN_ZAP_PLACILO,
       R.ZNESEK_RACUNA
--        MIN(RACUNI.DATUM_OD) DATUM_OD, MAX(RACUNI.DATUM_DO) DATUM_DO, MAX(RACUNI.ZNESEK_RACUNA) ZNESEK_RACUNA,
--        SUM(RACUN_STORITVE.CENA_SIT*RACUN_STORITVE.KOLICINA) AS ZNESEK_BIVANJA,
--        SUM(RACUN_STORITVE.VREDNOST_POPUSTA) POPUST_BIVANJA,
--        GOST.NAZIV as GOST_RACUN
FROM RACUNI R
     join RACUN_STORITVE RS on RS.RACUN_ID = R.RACUN_ID AND RS.RACUN_ZAP = R.RACUN_ZAP
     join STORITEV S on S.VRSTA_STORITVE = RS.VRSTA_STORITVE AND S.STORITEV_ID = RS.STORITEV_ID AND RS.VRSTA_STORITVE = 3
     left outer join (select CS.CENIK_AI, sum(VR.CENA) CENA
                        from CENIK_SEST CS
                             join CENIK_SESTAV_VR VR on VR.SES_CENIK_AI = CS.SES_CENIK_AI and CS.VRSTA_STORITVE>=2
                        group by CS.CENIK_AI) VR_OBR on VR_OBR.CENIK_AI = RS.CENIK_AI
--     left outer join CENIK_SEST CS on CS.CENIK_AI = RS.CENIK_AI and CS.VRSTA_STORITVE in (2)
--     left outer join CENIK_SESTAV_VR VR on VR.SES_CENIK_AI = CS.SES_CENIK_AI
     left outer join PRIJAVA P on P.PRIJAVA_ID = RS.PRIJAVA_ID
     left outer join GOST G on G.GOST_ID = P.GOST_ID
     left outer join VALUTA V on V.VALUTA_ID = RS.VALUTA_ID
WHERE R.OBRAT_ID = :Obrat
  and R.DATUM_RACUNA >= :DatOd
  and R.DATUM_RACUNA <= :DatDo
  and R.STATUS <> 3
  --and STORITEV.POPUST_VRSTA = 3
  and r.racun_id=8882131
GROUP BY RS.PRIJAVA_ID, G.NAZIV,
       R.PROSTOR_ID,
       RS.VRSTA_STORITVE, RS.STORITEV_ID, S.NAZIV,
       RS.VALUTA_ID, V.OZNAKA,
       RS.CENA_SIT,
       RS.CENA_VLT,
       R.RACUN_ID, R.RACUN_ZAP,
       R.ZNESEK_RACUNA

}

begin
  with dmObracun do begin

    sqlPlacAnaliza.Close;
//    sqlPlacAnaliza.SQL.Clear;
    if MsSql then
      sqlPlacAnaliza.SQL.Text := sqlPA_MS.SQL.Text;

    sqlPlacAnaliza.paramByName('Obrat').AsInteger:=TekociObrat;
//    sqlAnaliza.ParamByName('TipP').AsInteger := TipProstora;
    sqlPlacAnaliza.paramByName('DatOd').AsDateTime:=DatumOd;
    sqlPlacAnaliza.paramByName('DatDo').AsDateTime:=DatumDo;
    sqlPlacAnaliza.paramByName('SobaOd').AsInteger:=OdSobe;
    sqlPlacAnaliza.paramByName('SobaDo').AsInteger:=DoSobe;
    sqlPlacAnaliza.Open;

    {DolociSkupaj;}
  end;
end;

procedure TfrmPlacAnalizaSob.EditDatumExit(Sender: TObject);
begin
  with dmObracun do begin
    OdSobe := StrToInt(edtOdSobe.Text);
    DoSObe := StrToInt(edtDoSobe.Text);

    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmPlacAnalizaSob.grdAnalizaEnter(Sender: TObject);
begin
  with dmObracun do begin
    OdSobe := StrToInt(edtOdSobe.Text);
    DoSObe := StrToInt(edtDoSobe.Text);

    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmPlacAnalizaSob.btnTiskaj_SClick(Sender: TObject);
begin
    try
      if QR_AnalizaPlacSob = nil then begin
        QR_AnalizaPlacSob:=TQR_AnalizaPlacSob.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaPlacSob');
        Prevedi_formo(16, QR_AnalizaPlacSob);
      end;

      TiskajAnalizoPlacSob;
    finally
      QR_AnalizaPlacSob.Free;
      QR_AnalizaPlacSob:=Nil;
    end;
end;


procedure TfrmPlacAnalizaSob.sqlPlacAnalizaCalcFields(DataSet: TDataSet);
begin
{  sqlAnalizaNazivStoritve.AsString := NazivStoritve(bivanje, sqlAnalizaSTORITEV_ID.AsInteger);

  if sqlAnalizaVALUTA_ID.AsInteger <> VodilnaValuta_prm then
    sqlAnaliza['CENA'] := Tolarska_Cena(0,
                                        OsnovnaCenaProstoraIzBivanja(sqlAnalizaCENIK_AI.AsInteger,sqlAnalizaVALUTA_ID.AsInteger),
                                        sqlAnalizaVALUTA_ID.AsInteger, Date)
  else
    sqlAnaliza['CENA'] := OsnovnaCenaProstoraIzBivanja(sqlAnalizaCENIK_AI.AsInteger,VodilnaValuta_prm);

  if sqlAnalizaPOPUST_ODS.AsFloat <> 0 then
    sqlAnaliza['CENA'] := sqlAnalizaCENA.AsFloat * (100-sqlAnalizaPOPUST_ODS.AsFloat) / 100;

  sqlAnalizaZnesek.AsFloat := sqlAnalizaNOCITEV.AsFloat * sqlAnalizaCENA.AsFloat;
}
end;

procedure TfrmPlacAnalizaSob.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'ANALIZA_PLAC_NOC_SOBE', ImeDat) then begin
        SaveToAscii(sqlPlacAnaliza,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlPlacAnaliza,PotGosti_prm+'ANALIZA_PLAC_NOC_SOBE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
