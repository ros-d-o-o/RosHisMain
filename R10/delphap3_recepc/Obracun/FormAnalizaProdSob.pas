unit FormAnalizaProdSob;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, 
  MipsComp, Db, Wwdbigrd, Wwdbgrid, Wwdatsrc, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAnalizaProdSob = class(TForm)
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
    Label11: TLabel;
    O_sob: TEdit;
    Label12: TLabel;
    S_sob: TEdit;
    grdAnaliza: TwwDBGrid;
    sqlAnaliza: TFDQuery;
    dsAnaliza: TwwDataSource;
    Label8: TLabel;
    P_sob: TEdit;
    Label9: TLabel;
    ZasedS: TEdit;
    BitBtn1: TBitBtn;
    sqlAnalizaDATUM: TDateTimeField;
    sqlAnalizaPROSTOR_ID: TFloatField;
    sqlAnalizaS_SOB: TFloatField;
    sqlAnalizaP_SOB: TFloatField;
    sqlAnalizaO_SOB: TFloatField;
    sqlAnalizaZAS_SOB: TFloatField;
    sqlAnalizaCISCENJE: TFloatField;
    sqlAnalizaPRODANO: TFloatField;
    Label10: TLabel;
    C_sob: TEdit;
    Label13: TLabel;
    PR_sob: TEdit;
    cbSobe: TCheckBox;
    cbDnevi: TCheckBox;
    sqlOsn: TFDQuery;
    Label7: TLabel;
    sqlOsnMS: TFDQuery;
    Panel3: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskaj_SClick(Sender: TObject);
    procedure grdAnalizaEnter(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    OdSobe,DoSobe : LongInt;
    TipProstora : LongInt;
    St_sob,St_lez, St_dni : LongInt;
    Zased_S : double;
  public
    { Public declarations }
    procedure ObdelajAnalizoProdSob;
  end;

var
  frmAnalizaProdSob: TfrmAnalizaProdSob;

implementation

uses
  DataStor_Cenik, DataSQL, UnitKonvertSQL, Global_params, DataObracun, AppGlob, 
  AsciiStandard, OdjavaGlob, FormQR_AnalizaProdSob, FormStylesRcp;

{$R *.DFM}

procedure TfrmAnalizaProdSob.ObdelajAnalizoProdSob;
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

    St_sob := 0;
    St_lez := 0;
    St_dni := 0;

    PostaviSobe;
    edtOdSobe.Text := IntToStr(OdSobe);
    edtDoSobe.Text := IntToStr(DoSobe);

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);
    ActiveControl := edtOdSobe;

    DatumOd := Int(D);
    DatumDo := Int(D);
    St_dni := Trunc(DatumDo - DatumOd) + 1;

    TipProstora := 1;

   { PostaviPregled(Self); }

    ShowModal;

  end;
end;

procedure TfrmAnalizaProdSob.PostaviPregled(Sender: TObject);

  procedure DolociSkupaj;
  var
    S_P,S_O,S_S,S_C,S_PR : LongInt;
  begin
    with dmObracun do begin
      St_sob := 0;
      St_lez := 0;
      St_dni := 0;

      S_P := 0;
      S_O := 0;
      S_S := 0;
      S_C := 0;
      S_PR:= 0;

// Igor 16.10.2013 >>
      try
        dmSQL.Query('select COUNT(1) as Kap_S, sum(KAPACITETA) as Kap_L from INVERTI ' +
//                    'select sum(KAPACITETA) as Kap_S, sum(KAPACITETA*KAPACITETA_L) as Kap_L from INVERTI ' +
                    ' where PROSTOR_ID <> 0' +
                      ' and OBRAT_ID = ' + IntToStr(TekociObrat)+
                      ' and DATUM >= '+FormatSQLDate(DatumOd) +
                      ' and DATUM <= '+FormatSQLDate(DatumDo) +
                      ' and PROSTOR_ID >= '+IntToStr(OdSobe)+
                      ' and PROSTOR_ID <= '+IntToStr(DoSobe), 'dbRecepc');

        if not dmSQL.Prazno then begin
          St_sob := dmSQL.SQL.FieldByName('Kap_S').AsInteger;
          St_lez := dmSQL.SQL.FieldByName('Kap_L').AsInteger;
        end;
      except
      end;

{
      try
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select COUNT(1) CNT, sum(TIP_PROSTOR.ST_LEZISC) as LEZI from PROSTOR, TIP_PROSTOR '+
                    ' where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+) '+
                      ' and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA(+) '+
                      ' and PROSTOR.VRSTA_PROSTORA = 0 '+
                      ' and PROSTOR.OBRAT_ID =  '+IntToStr(TekociObrat)+
                      ' and PROSTOR.PROSTOR_ID >= '+IntToStr(OdSobe)+
                      ' and PROSTOR.PROSTOR_ID <= '+IntToStr(DoSobe)), 'dbRecepc');
        if not dmSQL.Prazno then
          St_sob := dmSQL.SQL.FieldByName('CNT').AsInteger;
          St_lez := dmSQL.SQL.FieldByName('LEZI').AsInteger;
      except
      end;
}
// Igor 16.10.2013 <<
      St_dni := Trunc(DatumDo - DatumOd) + 1;

      sqlAnaliza.DisableControls;
      sqlAnaliza.First;
      while not sqlAnaliza.Eof do begin

        S_P := S_P + sqlAnalizaP_SOB.AsInteger;
        S_O := S_O + sqlAnalizaO_SOB.AsInteger;
        S_S := S_S + sqlAnalizaZAS_SOB.AsInteger;
        S_C := S_C + sqlAnalizaCISCENJE.AsInteger;
        S_PR:= S_PR+ sqlAnalizaPRODANO.AsInteger;

        sqlAnaliza.Next;
      end;

// Igor 16.10.2013 >>
      Zased_S := S_PR * 100 / ({St_dni*}St_sob);
// Igor 16.10.2013 <<


      P_sob.Text := IntToStr(S_P);
      O_sob.Text := IntToStr(S_O);
      S_sob.Text := IntToStr(S_S);
      C_sob.Text := IntToStr(S_C);
      PR_sob.Text := IntToStr(S_PR);

      ZasedS.Text := IntToStr(Round(Zased_S));

      sqlAnaliza.EnableControls;
      sqlAnaliza.First;
    end;
  end;

begin
  with dmObracun do begin

{  sprememba!!!
       greatest(sum(ZAS_SOB),sum(P_SOB)) as PRODANO,
       greatest(sum(PROD),sum(P_SOB)) as PRODANO
}

    sqlAnaliza.Close;
    sqlAnaliza.SQL.Clear;

    if cbSobe.Checked AND cbDnevi.Checked then begin
      if MsSQL then
        sqlAnaliza.SQL.Text := sqlOsnMS.SQL.Text + ' order by DATUM, PROSTOR_ID'
      else
        sqlAnaliza.SQL.Text := sqlOsn.SQL.Text + ' order by DATUM, PROSTOR_ID'
    end
    else begin
      sqlAnaliza.SQL.Text := 'SELECT ';
      if cbDnevi.Checked then
        sqlAnaliza.SQL.Text := sqlAnaliza.SQL.Text + ' DATUM, 0.0 as PROSTOR_ID, sum(S_SOB) as S_SOB, '
      else if cbSobe.Checked then
        sqlAnaliza.SQL.Text := sqlAnaliza.SQL.Text + ' SysDate as DATUM, PROSTOR_ID, 0.0 as S_SOB, '
      else
        sqlAnaliza.SQL.Text := sqlAnaliza.SQL.Text + ' SysDate as DATUM, 0.0 as PROSTOR_ID, 0.0 as S_SOB, ';

      sqlAnaliza.SQL.Text := sqlAnaliza.SQL.Text + 'sum(P_SOB) as P_SOB,'+
                                                   'sum(O_SOB) as O_SOB,'+
                                                   'sum(ZAS_SOB) as ZAS_SOB,'+
                                                   'sum(CISCENJE) as CISCENJE,'+
                                                   'sum(PRODANO) as PRODANO '+
                                                   ' from ( ';

      if MsSQL then
        sqlAnaliza.SQL.Text := sqlAnaliza.SQL.Text + sqlOsnMS.SQL.Text + ')'
      else
        sqlAnaliza.SQL.Text := sqlAnaliza.SQL.Text + sqlOsn.SQL.Text + ')';

      if cbDnevi.Checked then
        sqlAnaliza.SQL.Text := sqlAnaliza.SQL.Text + ' group by DATUM  order by DATUM'
      else if cbSobe.Checked then
        sqlAnaliza.SQL.Text := sqlAnaliza.SQL.Text + ' group by PROSTOR_ID order by PROSTOR_ID';
    end;


    sqlAnaliza.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlAnaliza.paramByName('DatOd').AsDateTime:=DatumOd;
    sqlAnaliza.paramByName('DatDo').AsDateTime:=DatumDo;
    sqlAnaliza.paramByName('DatOd_1').AsDateTime:=DatumOd-1;
    sqlAnaliza.paramByName('DatDo_1').AsDateTime:=DatumDo-1;
    sqlAnaliza.paramByName('SobaOd').AsInteger:=OdSobe;
    sqlAnaliza.paramByName('SobaDo').AsInteger:=DoSobe;
    sqlAnaliza.Open;

    sqlAnalizaDATUM.Visible := cbDnevi.Checked;
    sqlAnalizaPROSTOR_ID.Visible := cbSobe.Checked;
    sqlAnalizaS_SOB.Visible := cbDnevi.Checked;

    DolociSkupaj;
  end;
end;

procedure TfrmAnalizaProdSob.EditDatumExit(Sender: TObject);
begin
  with dmObracun do begin
    OdSobe := StrToInt(edtOdSobe.Text);
    DoSObe := StrToInt(edtDoSobe.Text);

    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    St_dni := Trunc(DatumDo - DatumOd) + 1;
  end;
end;

procedure TfrmAnalizaProdSob.grdAnalizaEnter(Sender: TObject);
begin
  with dmObracun do begin
    OdSobe := StrToInt(edtOdSobe.Text);
    DoSObe := StrToInt(edtDoSobe.Text);

    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    St_dni := Trunc(DatumDo - DatumOd) + 1;
  end;

  PostaviPregled(Self);
end;

procedure TfrmAnalizaProdSob.btnTiskaj_SClick(Sender: TObject);
begin
    try
      if QR_AnalizaProdSob = nil then begin
        QR_AnalizaProdSob:=TQR_AnalizaProdSob.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaProdSob');
        Prevedi_formo(16, QR_AnalizaProdSob);
      end;

      TiskajAnalizoProdSob;
    finally
      QR_AnalizaProdSob.Free;
      QR_AnalizaProdSob:=Nil;
    end;
end;


procedure TfrmAnalizaProdSob.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'ANALIZA_SOB', ImeDat) then begin
        SaveToAscii(sqlAnaliza,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlAnaliza,PotGosti_prm+'ANALIZA_SOB.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

{  save sqlOsn - NOT EXISTS !!??
select DATUM, PROSTOR_ID,
       sum(S_SOB) as S_SOB,
       sum(P_SOB) as P_SOB,
       sum(O_SOB) as O_SOB,
       sum(ZAS_SOB) as ZAS_SOB,
       decode(sum(O_SOB),0,sum(S_SOB),sum(O_SOB)) as CISCENJE,
       greatest(sum(PROD),sum(P_SOB)) as PRODANO
from (
      select DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_ID,
             0 as S_SOB,
             DECODE(count(decode(DATUM.DATUM - TRUNC (PRIJAVA.DAT_PRI), 0, PREMESTITEV.PROSTOR_ID, NULL )),0,0,1) as P_SOB,
             DECODE(count(decode(DATUM.DATUM - trunc(PRIJAVA.DATUM_ODHODA), 0, PREMESTITEV.PROSTOR_ID, NULL )),0,0,1) as O_SOB,
             DECODE(count(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0,
			       NULL,
                   decode(DATUM.DATUM - trunc(PRIJAVA.DATUM_ODHODA),0,null,PREMESTITEV.PROSTOR_ID) )),0,0,1) as ZAS_SOB,
             DECODE(count(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0,
			       NULL,
                   decode(DATUM.DATUM - trunc(PRIJAVA.DAT_ODH),0,null,PREMESTITEV.PROSTOR_ID) )),0,0,1) as PROD
           from DATUM,PREMESTITEV,PRIJAVA
          where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
            and (   (    PREMESTITEV.STATUS = 'N'
                     and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                 and PREMESTITEV.DAT_KON - 1  )  )
                 or (    PREMESTITEV.STATUS = 'B'
                     and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                                 and PREMESTITEV.DAT_KON  )  )
                 or (    PREMESTITEV.STATUS = 'A'
                     and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                 and least(PREMESTITEV.DAT_KON,trunc(PRIJAVA.DATUM_ODHODA))  )  )  )
            and PREMESTITEV.DAT_KON >= :DatOd
            and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo
            and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
            and PREMESTITEV.VRSTA_PROSTORA = 0
            and PREMESTITEV.VRSTA_STORITVE = 3
            and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)
            and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo
            and DATUM.DATUM >= :DatOd
            and DATUM.DATUM <= :DatDo
    AND NOT EXISTS
    (
      SELECT
        DISTINCT NULL
      FROM (
             select PREMESTITEV.OBRAT_ID, DATUM.DATUM, PREMESTITEV.PROSTOR_ID,
                    PREMESTITEV.PRIJAVA_ID, PRIJAVA.DATUM_PRIHODA, PRIJAVA.DATUM_ODHODA
               from DATUM,PREMESTITEV,PRIJAVA
              where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
                and (   (    PREMESTITEV.STATUS = 'N'
                         and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                     and PREMESTITEV.DAT_KON - 1  )  )
                     or (    PREMESTITEV.STATUS = 'B'
                         and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                                     and PREMESTITEV.DAT_KON  )  )
                     or (    PREMESTITEV.STATUS = 'A'
                         and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                     and PREMESTITEV.DAT_KON  )  )  )
                and PREMESTITEV.DAT_KON >= :DatOd
                and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo
                and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
                and PREMESTITEV.VRSTA_PROSTORA = 0
                and PREMESTITEV.VRSTA_STORITVE = 3
                and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)
                and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo
                and DATUM.DATUM >= :DatOd
                and DATUM.DATUM <= :DatDo
        ) A, 
        ( 
             select DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_ID, 
                    PREMESTITEV.PRIJAVA_ID, PRIJAVA.DATUM_PRIHODA, PRIJAVA.DATUM_ODHODA
               from DATUM,PREMESTITEV,PRIJAVA
              where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
                and (   (    PREMESTITEV.STATUS = 'N'
                         and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                     and PREMESTITEV.DAT_KON - 1  )  )
                     or (    PREMESTITEV.STATUS = 'B'
                         and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                                     and PREMESTITEV.DAT_KON  )  )
                     or (    PREMESTITEV.STATUS = 'A'
                         and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                     and PREMESTITEV.DAT_KON  )  )  )
                and PREMESTITEV.DAT_KON >= :DatOd
                and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo
                and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
                and PREMESTITEV.VRSTA_PROSTORA = 0
                and PREMESTITEV.VRSTA_STORITVE = 3
                and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)
                and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo
                and DATUM.DATUM >= :DatOd
                and DATUM.DATUM <= :DatDo
        ) B 
        WHERE A.DATUM = B.DATUM 
          AND A.OBRAT_ID = B.OBRAT_ID
          AND A.PROSTOR_ID = B.PROSTOR_ID
          AND A.PRIJAVA_ID != B.PRIJAVA_ID
          AND A.DATUM_PRIHODA > B.DATUM_PRIHODA
          AND A.DATUM_PRIHODA <= B.DATUM_ODHODA
          AND A.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID
          AND A.DATUM-1  = DATUM.DATUM
    )
group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_ID
union all
    select DATUM.DATUM+1 DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_ID,
           DECODE(count(distinct decode(DATUM.DATUM - trunc(PRIJAVA.DATUM_ODHODA), 0, NULL, PREMESTITEV.PROSTOR_ID)),0,0,1) as S_SOB,
           0.0 as P_SOB,
           0.0 as O_SOB,
           0.0 as ZAS_SOB,
           0.0 PROD
      from DATUM,PREMESTITEV,PRIJAVA
     where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
       and (   (    PREMESTITEV.STATUS = 'N'
                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                            and PREMESTITEV.DAT_KON - 1  )  )
            or (    PREMESTITEV.STATUS = 'B'
                and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                            and PREMESTITEV.DAT_KON  )  )
            or (    PREMESTITEV.STATUS = 'A'
                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                            and least(PREMESTITEV.DAT_KON,trunc(PRIJAVA.DATUM_ODHODA))  )  )  )
       and PREMESTITEV.DAT_KON >= :DatOd_1
       and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo_1
       and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
       and PREMESTITEV.VRSTA_PROSTORA = 0
       and PREMESTITEV.VRSTA_STORITVE = 3
       and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)
       and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo
       and DATUM.DATUM >= :DatOd_1
       and DATUM.DATUM <= :DatDo_1
    AND NOT EXISTS
    (
      SELECT
        DISTINCT NULL
      FROM
        (
         select PREMESTITEV.OBRAT_ID, DATUM.DATUM, PREMESTITEV.PROSTOR_ID,
                PREMESTITEV.PRIJAVA_ID, PRIJAVA.DATUM_PRIHODA, PRIJAVA.DATUM_ODHODA
           from DATUM,PREMESTITEV,PRIJAVA
          where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
            and (   (    PREMESTITEV.STATUS = 'N'
                     and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                 and PREMESTITEV.DAT_KON - 1  )  )
                 or (    PREMESTITEV.STATUS = 'B'
                     and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                                 and PREMESTITEV.DAT_KON  )  )
                 or (    PREMESTITEV.STATUS = 'A'
                     and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                 and PREMESTITEV.DAT_KON  )  )  )
            and PREMESTITEV.DAT_KON >= :DatOd_1
            and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo_1
            and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
            and PREMESTITEV.VRSTA_PROSTORA = 0
            and PREMESTITEV.VRSTA_STORITVE = 3
            and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)
            and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo
            and DATUM.DATUM >= :DatOd_1
            and DATUM.DATUM <= :DatDo_1
        ) A,
        (
         select DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_ID,
                PREMESTITEV.PRIJAVA_ID, PRIJAVA.DATUM_PRIHODA, PRIJAVA.DATUM_ODHODA
           from DATUM,PREMESTITEV,PRIJAVA
          where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
            and (   (    PREMESTITEV.STATUS = 'N'
                     and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                 and PREMESTITEV.DAT_KON - 1  )  )
                 or (    PREMESTITEV.STATUS = 'B'
                     and (DATUM.DATUM between   TRUNC (PREMESTITEV.DAT_ZAC) + 1
                                 and PREMESTITEV.DAT_KON  )  )
                 or (    PREMESTITEV.STATUS = 'A'
                     and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_ZAC)
                                 and PREMESTITEV.DAT_KON  )  )  )
            and PREMESTITEV.DAT_KON >= :DatOd_1
            and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo_1
            and PREMESTITEV.PRIJAVLJEN IN ('N', 'D')
            and PREMESTITEV.VRSTA_PROSTORA = 0
            and PREMESTITEV.VRSTA_STORITVE = 3
            and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)
            and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo
            and DATUM.DATUM >= :DatOd_1
            and DATUM.DATUM <= :DatDo_1
        ) B
        WHERE A.DATUM = B.DATUM
          AND A.OBRAT_ID = B.OBRAT_ID
          AND A.PROSTOR_ID = B.PROSTOR_ID
          AND A.PRIJAVA_ID != B.PRIJAVA_ID
          AND A.DATUM_PRIHODA > B.DATUM_PRIHODA
          AND A.DATUM_PRIHODA <= B.DATUM_ODHODA
          AND A.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID
          AND A.DATUM-1  = DATUM.DATUM
    )
   group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_ID
   having count(distinct decode(DATUM.DATUM - trunc(PRIJAVA.DATUM_ODHODA), 0, NULL, PREMESTITEV.PROSTOR_ID)) <> 0
)
group by DATUM, PROSTOR_ID
}

end.
