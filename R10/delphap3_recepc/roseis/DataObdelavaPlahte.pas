unit DataObdelavaPlahte;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmObdelavaPlahte = class(TDataModule)
    sqlInverti: TFDQuery;
    sqlInvertiTIP_PROSTOR_ID: TFloatField;
    sqlInvertiPROSTOR_ID: TFloatField;
    sqlInvertiDATUM: TDateTimeField;
    sqlInvertiKAPACITETA: TFloatField;
    sqlInvertiZASEDENO: TFloatField;
    sqlInvertiREZERVIRANO: TFloatField;
    sqlInvertiPOTRJENO: TFloatField;
    sqlInverti_tipi: TFDQuery;
    sqlInverti_sobe: TFDQuery;
    sqlInverti_tipiDATUM: TDateTimeField;
    sqlInverti_tipiTIP_PROSTOR_ID: TFloatField;
    sqlInverti_tipiKAPACITETA: TFloatField;
    sqlInverti_tipiKAPACITETA_L: TFloatField;
    sqlInverti_tipiZASEDENO: TFloatField;
    sqlInverti_tipiZASEDENO_M: TFloatField;
    sqlInverti_tipiZASEDENO_Z: TFloatField;
    sqlInverti_tipiPOTRJENO: TFloatField;
    sqlInverti_tipiPOTRJENO_M: TFloatField;
    sqlInverti_tipiPOTRJENO_Z: TFloatField;
    sqlInverti_tipiREZERVIRANO: TFloatField;
    sqlInverti_tipiREZERVIRANO_M: TFloatField;
    sqlInverti_tipiREZERVIRANO_Z: TFloatField;
    sqlInverti_sobeDATUM: TDateTimeField;
    sqlInverti_sobeTIP_PROSTOR_ID: TFloatField;
    sqlInverti_sobePROSTOR_ID: TFloatField;
    sqlInverti_sobeKAPACITETA: TFloatField;
    sqlInverti_sobeKAPACITETA_L: TFloatField;
    sqlInverti_sobeZASEDENO: TFloatField;
    sqlInverti_sobeZASEDENO_M: TFloatField;
    sqlInverti_sobeZASEDENO_Z: TFloatField;
    sqlInverti_sobePOTRJENO: TFloatField;
    sqlInverti_sobePOTRJENO_M: TFloatField;
    sqlInverti_sobePOTRJENO_Z: TFloatField;
    sqlInverti_sobeREZERVIRANO: TFloatField;
    sqlInverti_sobeREZERVIRANO_M: TFloatField;
    sqlInverti_sobeREZERVIRANO_Z: TFloatField;
    sqlOznakeSob: TFDQuery;
    sqlOznakeSobPROSTOR_ID: TFloatField;
    sqlOznakeSobKAPACITETA: TFloatField;
    sqlDelSegment: TFDQuery;
    sqlInverti_zakup: TFDQuery;
    sqlInverti_zakupDATUM: TDateTimeField;
    sqlInverti_zakupTIP_PROSTOR_ID: TFloatField;
    sqlInverti_zakupZAKUP: TFloatField;
  private
    { Private declarations }
   { procedure ZacetniPrepis(Tip_Soba : Integer);
    procedure PopravekZaRezervacije;}
  public
    { Public declarations }
    procedure ObdelajPodatkeZaPlahto(Tip_Soba,Obrat:Integer;DatumOd,DatumDo:TDateTime;Segment_Tip:Integer);
  end;

var
  dmObdelavaPlahte: TdmObdelavaPlahte;

implementation

uses
  AppGlob, FormPogoji, DataSQL;

{$R *.DFM}

const
  SQL1 = 'SELECT DATUM,TIP_PROSTOR_ID,PROSTOR_ID,KAPACITETA,POTRJENO,'#13+
         'ZASEDENO,ZASEDENO_M,ZASEDENO_Z,REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z,POTRJENO_M,POTRJENO_Z'#13+
         'FROM INVERTI WHERE PROSTOR_ID <> 0 AND OBRAT_ID = %s AND'#13+
         'DATUM BETWEEN TO_DATE (''%s'', ''DD.MM.YYYY'') AND TO_DATE (''%s'', ''DD.MM.YYYY'')';

  SQL2 = 'SELECT DATUM,TIP_PROSTOR_ID,PROSTOR_ID,KAPACITETA,POTRJENO,'#13+
         'ZASEDENO,REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z,POTRJENO_M,POTRJENO_Z'#13+
         'FROM INVERTI WHERE PROSTOR_ID = 0 AND OBRAT_ID = %s AND'#13+
         'DATUM BETWEEN TO_DATE (''%s'', ''DD.MM.YYYY'') AND TO_DATE (''%s'', ''DD.MM.YYYY'')';


{
select DATUM,TIP_PROSTOR_ID,PROSTOR_ID,KAPACITETA,
       ZASEDENO,ZASEDENO_M,ZASEDENO_Z,
       REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z,
       POTRJENO,POTRJENO_M,POTRJENO_Z
from INVERTI
where PROSTOR_ID <> 0 AND OBRAT_ID = 1 AND
      DATUM BETWEEN TO_DATE ('13.08.1998', 'DD.MM.YYYY') AND
                    TO_DATE ('30.09.1998', 'DD.MM.YYYY')
order by OBRAT_ID,DATUM,TIP_PROSTOR_ID,PROSTOR_ID
}

procedure TdmObdelavaPlahte.ObdelajPodatkeZaPlahto(Tip_Soba,Obrat:Integer;DatumOd,DatumDo:TDateTime;Segment_Tip:Integer);
var
  CurrTip : Integer;
  CurrDan : TDateTime;

  procedure ObdelajCurr_Tip_Dan;
  var
    Zakup : integer;
    Pot,Pot_M,Pot_Z,Rez,Rez_M,Rez_Z : integer;
    KolikoL : integer;

    function PodajStLezisc(StRez,kapaciteta : integer) : integer;
    begin
      if (StRez div kapaciteta) > 0 then
        Result := kapaciteta
      else
        Result := StRez;
    end;

    procedure Postavi_Tip_Zasedenosti;
    begin
      with dmPlahtaOsnova do begin
        tblPlahtaKAPACITETA.AsInteger := sqlInverti_sobeKAPACITETA.AsInteger;

        if sqlInverti_sobeZASEDENO.AsInteger>0 then begin
           { postavitev zasedeno --- 3 poz. ; + št oseb 2 poz. }
          tblPlahtaTIP_ZASEDENOSTI.AsInteger := (2 * 100) +
                                                (sqlInverti_sobeZASEDENO.AsInteger * 10);

          if (sqlInverti_sobePOTRJENO.AsInteger>0)OR(sqlInverti_sobeREZERVIRANO.AsInteger>0) then begin
            { konflikt : zasedeno + fiz.rez. }
            tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 9;
          end
          else begin
            if (sqlInverti_sobeZASEDENO_M.AsInteger<999) AND
               (sqlInverti_sobeZASEDENO_Z.AsInteger<999) then begin
               if (sqlInverti_sobeZASEDENO_M.AsInteger<>0) AND
                  (sqlInverti_sobeZASEDENO_Z.AsInteger=0) then         { M }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 1
               else if (sqlInverti_sobeZASEDENO_M.AsInteger=0) AND
                       (sqlInverti_sobeZASEDENO_Z.AsInteger<>0) then   { Ž }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 2
               else if (sqlInverti_sobeZASEDENO_M.AsInteger<>0) AND
                       (sqlInverti_sobeZASEDENO_Z.AsInteger<>0) then   { MŽ }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 3;
            end;
          end;
        end

        else if sqlInverti_sobePOTRJENO.AsInteger>0 then begin
          tblPlahtaTIP_ZASEDENOSTI.AsInteger := (6 * 100) +      { potrjeno (fizièno) }
                                                (sqlInverti_sobePOTRJENO.AsInteger * 10);


{!!}      if ((sqlInverti_sobePOTRJENO.AsInteger+sqlInverti_sobeREZERVIRANO.AsInteger)>
                                                     sqlInverti_sobeKAPACITETA.AsInteger) then begin
            { konflikt : 2 X fiz.rez. }
            tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 9;
          end
          else begin
            if (sqlInverti_sobePOTRJENO_M.AsInteger<999) AND
               (sqlInverti_sobePOTRJENO_Z.AsInteger<999) then begin
               if (sqlInverti_sobePOTRJENO_M.AsInteger<>0) AND
                  (sqlInverti_sobePOTRJENO_Z.AsInteger=0) then begin        { M }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 1;
                 {if Pot_M>0 then
                   Dec(Pot_M);}
               end
               else if (sqlInverti_sobePOTRJENO_M.AsInteger=0) AND
                       (sqlInverti_sobePOTRJENO_Z.AsInteger<>0) then begin  { Ž }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 2;
                 {if Pot_Z>0 then
                   Dec(Pot_Z);}
               end
               else if (sqlInverti_sobePOTRJENO_M.AsInteger<>0) AND
                       (sqlInverti_sobePOTRJENO_Z.AsInteger<>0) then   { MŽ }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 3;
            end;
          end;
          {else if Pot>0 then
            Dec(Pot);}
        end
        else if sqlInverti_sobeREZERVIRANO.AsInteger>0 then begin
          tblPlahtaTIP_ZASEDENOSTI.AsInteger := (3 * 100) +      { rezervirano (fizièno) }
                                                (sqlInverti_sobeREZERVIRANO.AsInteger * 10);

{!!}      if ((sqlInverti_sobePOTRJENO.AsInteger+sqlInverti_sobeREZERVIRANO.AsInteger)>
                                                     sqlInverti_sobeKAPACITETA.AsInteger) then begin
            { konflikt : 2 X fiz.rez. }
            tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 9;
          end
          else begin
            if (sqlInverti_sobeREZERVIRANO_M.AsInteger<999) AND
               (sqlInverti_sobeREZERVIRANO_Z.AsInteger<999) then begin
               if (sqlInverti_sobeREZERVIRANO_M.AsInteger<>0) AND
                  (sqlInverti_sobeREZERVIRANO_Z.AsInteger=0) then begin        { M }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 1;
                 {if Rez_M>0 then
                   Dec(Rez_M);}
               end
               else if (sqlInverti_sobeREZERVIRANO_M.AsInteger=0) AND
                       (sqlInverti_sobeREZERVIRANO_Z.AsInteger<>0) then begin  { Ž }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 2;
                 {if Rez_Z>0 then
                   Dec(Rez_Z);}
               end
               else if (sqlInverti_sobeREZERVIRANO_M.AsInteger<>0) AND
                       (sqlInverti_sobeREZERVIRANO_Z.AsInteger<>0) then   { MŽ }
                 tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 3;
            end;
          end;
          {else if Rez>0 then
            Dec(Rez);}
        end

        else begin
           if Zakup>0 then begin
             Dec(Zakup);
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := 7 * 100; { zakup }
           end
           else if Pot>0 then begin
             Dec(Pot);
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := 5 * 100; { potrjeno (posebno) }
           end
           else if Rez>0 then begin
             Dec(Rez);
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := 4 * 100; { rezervirano (posebno) }
           end

           else if Pot_M>0 then begin
             KolikoL := PodajStLezisc(Pot_M,sqlInverti_sobeKAPACITETA.AsInteger);
             Dec(Pot_M,KolikoL);

             tblPlahtaTIP_ZASEDENOSTI.AsInteger := (5 * 100) +
                                                   (KolikoL * 10); { potrjeno (posebno) }
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 1;
           end
           else if Pot_Z>0 then begin
             KolikoL := PodajStLezisc(Pot_Z,sqlInverti_sobeKAPACITETA.AsInteger);
             Dec(Pot_Z,KolikoL);
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := (5 * 100) +
                                                   (KolikoL * 10); { potrjeno (posebno) }
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 2
             {sqlInverti_sobeKAPACITETA.AsInteger;}
           end
           else if Rez_M>0 then begin
             KolikoL := PodajStLezisc(Rez_M,sqlInverti_sobeKAPACITETA.AsInteger);
             Dec(Rez_M,KolikoL);
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := (4 * 100) +
                                                   (KolikoL * 10); { rezervirano (posebno) }
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 1;
           end
           else if Rez_Z>0 then begin
             KolikoL := PodajStLezisc(Rez_Z,sqlInverti_sobeKAPACITETA.AsInteger);
             Dec(Rez_Z,KolikoL);
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := (4 * 100) +
                                                   (KolikoL * 10); { rezervirano (posebno) }
             tblPlahtaTIP_ZASEDENOSTI.AsInteger := tblPlahtaTIP_ZASEDENOSTI.AsInteger + 2
           end

           else
            tblPlahtaTIP_ZASEDENOSTI.AsInteger := 1;
        end;
      end;
    end;

    function PosebnaOznakaOK : boolean;
    begin
      Result := false;

      if frmPogoji.Tip_Recepcija_prm='DOBRNA' then begin
        if sqlOznakeSob.Locate('PROSTOR_ID',sqlInverti_sobe['PROSTOR_ID'],[]) then
          Result := sqlOznakeSobKAPACITETA.AsInteger <> 0;
      end;
    end;

    procedure UpostevajFizicneRezervacije;
    begin
      try
        dmSQL.Query('select sum(decode(POTRJENO,0,0,decode(POTRJENO_M,999,1,0))) as FIZ_POT,'+
                           'sum(decode(REZERVIRANO,0,0,decode(REZERVIRANO_M,999,1,0))) as FIZ_REZ,'+
                           'sum(decode(POTRJENO_M,999,0,POTRJENO_M)) as FIZ_POT_M,'+
                           'sum(decode(POTRJENO_Z,999,0,POTRJENO_Z)) as FIZ_POT_Z,'+
                           'sum(decode(REZERVIRANO_M,999,0,REZERVIRANO_M)) as FIZ_REZ_M,'+
                           'sum(decode(REZERVIRANO_Z,999,0,REZERVIRANO_Z)) as FIZ_REZ_Z '+
                     'from INVERTI where OBRAT_ID='+IntToStr(Obrat)+
                     ' AND PROSTOR_ID<>0 '+
                     ' AND TIP_PROSTOR_ID='+IntToStr(CurrTip)+
                     ' AND DATUM = '+FormatSQLDate(CurrDan), 'dbRecepc');
        if not dmSQL.Prazno then begin
          Pot   := Pot   - dmSQL.SQL.FieldByName('FIZ_POT').AsInteger;
          Pot_M := Pot_M - dmSQL.SQL.FieldByName('FIZ_POT_M').AsInteger;
          Pot_Z := Pot_Z - dmSQL.SQL.FieldByName('FIZ_POT_Z').AsInteger;
          Rez   := Rez   - dmSQL.SQL.FieldByName('FIZ_REZ').AsInteger;
          Rez_M := Rez_M - dmSQL.SQL.FieldByName('FIZ_REZ_M').AsInteger;
          Rez_Z := Rez_Z - dmSQL.SQL.FieldByName('FIZ_REZ_Z').AsInteger;
        end;
      except
      end;
    end;

  begin
    Zakup := 0;
    Pot   := 0;  Pot_M := 0;  Pot_Z := 0;
    Rez   := 0;  Rez_M := 0;  Rez_Z := 0;

    if frmPogoji.ObdelajZakup_prm then begin
      if sqlInverti_zakup.Locate('DATUM;TIP_PROSTOR_ID',VarArrayOf([CurrDan,CurrTip]),[]) then
        Zakup := sqlInverti_zakupZAKUP.AsInteger;
    end;


    if sqlInverti_tipi.Locate('DATUM;TIP_PROSTOR_ID',VarArrayOf([CurrDan,CurrTip]),[]) then begin
      Pot   := sqlInverti_tipiPOTRJENO.AsInteger;
      Pot_M := sqlInverti_tipiPOTRJENO_M.AsInteger;
      Pot_Z := sqlInverti_tipiPOTRJENO_Z.AsInteger;
      Rez   := sqlInverti_tipiREZERVIRANO.AsInteger;
      Rez_M := sqlInverti_tipiREZERVIRANO_M.AsInteger;
      Rez_Z := sqlInverti_tipiREZERVIRANO_Z.AsInteger;
    end;

    UpostevajFizicneRezervacije;

    while (not sqlInverti_sobe.EOF) AND
          (sqlInverti_sobeDATUM.AsDateTime = CurrDan) AND
          (sqlInverti_sobeTIP_PROSTOR_ID.AsInteger = CurrTip) do begin


      with dmPlahtaOsnova do begin

        tblPlahta.Insert;
        { osnovna polja prepisemo direktno }
        tblPlahta['DATUM'] := CurrDan;
        tblPlahta['TIP_PROSTOR'] := CurrTip;
        if Tip_Soba = 1 then
          tblPlahta['PROSTOR_ID'] := IntToZeroStr(sqlInverti_sobe['TIP_PROSTOR_ID'],2)+'/'+
                                     LeftPadChr(IntToStr(sqlInverti_sobe['PROSTOR_ID']),5,' ')
        else
          tblPlahta['PROSTOR_ID'] := LeftPadChr(IntToStr(sqlInverti_sobe['PROSTOR_ID']),5,' ')+'/'+
                                     IntToZeroStr(sqlInverti_sobe['TIP_PROSTOR_ID'],2);
        if PosebnaOznakaOK then
          tblPlahta['PROSTOR_ID'] := tblPlahta['PROSTOR_ID'] + '#';

        Postavi_Tip_Zasedenosti;

        tblPlahta.Post;
      end;

      sqlInverti_sobe.Next;
    end;
  end;

  procedure BrisiSegment;
  begin
    try
      sqlDelSegment.Close;
      sqlDelSegment.paramByName('Tip').AsString:=IntToStr(Segment_Tip);
      sqlDelSegment.paramByName('DatOd').AsDateTime:=DatumOd;
      sqlDelSegment.paramByName('DatDo').AsDateTime:=DatumDo;
      sqlDelSegment.ExecSQL;

      {dmSQL.Exec('delete trom R_PREGLED where ','dbLokalno');}

    except
    end;
  end;

var
  OdTipa,DoTipa : Integer;

begin
  with dmPlahtaOsnova do
    begin
      { izpraznimo tabelo }
      if Segment_Tip<>0 then begin
        BrisiSegment;
        OdTipa := Segment_Tip;
        DoTipa := Segment_Tip;
      end
      else begin
        tblPlahta.EmptyTable;
        OdTipa := 1;
        DoTipa := 999;
      end;

      if frmPogoji.Tip_Recepcija_prm='DOBRNA' then begin
        sqlOznakeSob.Close;
        sqlOznakeSob.paramByName('Obrat').AsInteger:=Obrat;
        sqlOznakeSob.Open;
      end;

      if frmPogoji.ObdelajZakup_prm then begin
        sqlInverti_zakup.Close;
        sqlInverti_zakup.paramByName('Obrat').AsInteger:=Obrat;
        sqlInverti_zakup.paramByName('DatOd').AsDateTime:=DatumOd;
        sqlInverti_zakup.paramByName('DatDo').AsDateTime:=DatumDo;
         sqlInverti_zakup.paramByName('OdTip').AsInteger:=OdTipa;
         sqlInverti_zakup.paramByName('DoTip').AsInteger:=DoTipa;
        sqlInverti_zakup.Open;
      end;

      sqlInverti_tipi.Close;
      sqlInverti_tipi.paramByName('Obrat').AsInteger:=Obrat;
      sqlInverti_tipi.paramByName('DatOd').AsDateTime:=DatumOd;
      sqlInverti_tipi.paramByName('DatDo').AsDateTime:=DatumDo;
       sqlInverti_tipi.paramByName('OdTip').AsInteger:=OdTipa;
       sqlInverti_tipi.paramByName('DoTip').AsInteger:=DoTipa;
      sqlInverti_tipi.Open;

      sqlInverti_sobe.Close;
      sqlInverti_sobe.paramByName('Obrat').AsInteger:=Obrat;
      sqlInverti_sobe.paramByName('DatOd').AsDateTime:=DatumOd;
      sqlInverti_sobe.paramByName('DatDo').AsDateTime:=DatumDo;
       sqlInverti_sobe.paramByName('OdTip').AsInteger:=OdTipa;
       sqlInverti_sobe.paramByName('DoTip').AsInteger:=DoTipa;
      sqlInverti_sobe.Open;

      while not sqlInverti_sobe.EOF do begin

        CurrTip := sqlInverti_sobeTIP_PROSTOR_ID.AsInteger;
        CurrDan := sqlInverti_sobeDATUM.AsDateTime;

        ObdelajCurr_Tip_Dan;

      end;
    end;
end;


(*
procedure TdmObdelavaPlahte.ObdelajPodatkeZaPlahto(Tip_Soba,Obrat:Integer;DatumOd,DatumDo:TDateTime);
begin
  with dmPlahtaOsnova do
    begin
      { izpraznimo tabelo }
      tblPlahta.EmptyTable;
      tblPlahta.IndexFieldNames := 'TIP_ZASEDENOSTI;DATUM;TIP_PROSTOR;PROSTOR_ID';

      { prvi prehod - po sobah }
      sqlInverti.SQL.Text := Format(SQL1,[IntToStr(Obrat),
                                     FormatDateTime('dd.mm.yyyy',DatumOd),
                                     FormatDateTime('dd.mm.yyyy',DatumDo)]);
      sqlInverti.Open;
      while not sqlInverti.EOF do
        begin
          ZacetniPrepis(Tip_Soba);
          sqlInverti.Next;
        end;
      { drugi prehod - po tipih }
      tblPlahta.IndexFieldNames := '';
      sqlInverti.SQL.Text := Format(SQL2,[IntToStr(Obrat),
                                     FormatDateTime('dd.mm.yyyy',DatumOd),
                                     FormatDateTime('dd.mm.yyyy',DatumDo)]);
      sqlInverti.Open;
      while not sqlInverti.EOF do
        begin
          PopravekZaRezervacije;
          sqlInverti.Next;
        end;
    end;
end;    *)

(*procedure TdmObdelavaPlahte.ZacetniPrepis(Tip_Soba : Integer);
var
  Zasedeno,Rezervirano,Kapaciteta,Potrjeno : Integer;
begin
  with dmPlahtaOsnova do
    begin
      tblPlahta.Insert;
      { osnovna polja prepisemo direktno }
      tblPlahta['DATUM;TIP_PROSTOR'] := sqlInverti['DATUM;TIP_PROSTOR_ID'];
      if Tip_Soba = 1 then
        tblPlahta['PROSTOR_ID'] := IntToZeroStr(sqlInverti['TIP_PROSTOR_ID'],2)+'/'+
                                   IntToStr(sqlInverti['PROSTOR_ID'])
      else
        tblPlahta['PROSTOR_ID'] := IntToStr(sqlInverti['PROSTOR_ID'])+'/'+
                                   IntToZeroStr(sqlInverti['TIP_PROSTOR_ID'],2);
      { poberemo polja potrebna za obracun }
      Zasedeno := sqlInvertiZASEDENO.AsInteger;
      Rezervirano := sqlInvertiREZERVIRANO.AsInteger;
      Kapaciteta := sqlInvertiKAPACITETA.AsInteger;
      Potrjeno := sqlInvertiPOTRJENO.AsInteger;

      tblPlahtaKAPACITETA.AsInteger := Kapaciteta;
      tblPlahtaZASEDENO.AsInteger := Zasedeno+Rezervirano+Potrjeno;
      tblPlahtaPROSTO.AsInteger := Kapaciteta-Zasedeno-Rezervirano-Potrjeno;

      if Kapaciteta-Zasedeno-Rezervirano-Potrjeno<0 then
        Zasedeno := Zasedeno+1;

      if Zasedeno>0 then
        tblPlahtaTIP_ZASEDENOSTI.AsInteger := 2
      else if Potrjeno>0 then
        tblPlahtaTIP_ZASEDENOSTI.AsInteger := 6
      else if Rezervirano>0 then
        tblPlahtaTIP_ZASEDENOSTI.AsInteger := 3
      else
        tblPlahtaTIP_ZASEDENOSTI.AsInteger := 1;
      tblPlahta.Post;
    end;
end;

procedure TdmObdelavaPlahte.PopravekZaRezervacije;
{ predpostavlja, da je tblPlahta postavljena nat kljuc tip_zasedenosti+Datum+tip_prostora }
var
  Rezervirano,Kapaciteta,Potrjeno,Zakupljeno : Integer;
  Datum : TDateTime;
  Tip   : Integer;
begin
  with dmPlahtaOsnova do
    begin
      Rezervirano := sqlInvertiREZERVIRANO.AsInteger;
      Potrjeno := sqlInvertiPOTRJENO.AsInteger;
      Zakupljeno := 0;
  //    Zakupljeno := Round(Rezervirano * 0.2); { umetni podatki }
  //    Rezervirano := Rezervirano-Zakupljeno;  { zmanjsamo stevilo rezerviranih }
      if (Rezervirano<=0) and (Potrjeno<=0) then Exit;  { nic rezervirano }

      Datum := sqlInvertiDATUM.AsDateTime;
      Tip := sqlInvertiTIP_PROSTOR_ID.AsInteger;
      if tblPlahta.Locate('TIP_ZASEDENOSTI;DATUM;TIP_PROSTOR',VarArrayOf([1,Datum,Tip]),[]) then
        while ((Rezervirano>0) or (Zakupljeno>0) or (Potrjeno>0)) and not tblPlahta.EOF and
             (tblPlahtaDATUM.AsDateTime=Datum) and
             (tblPlahtaTIP_PROSTOR.AsInteger=Tip) do
          begin
            if tblPlahtaTIP_ZASEDENOSTI.AsInteger = 1 then
              begin
                tblPlahta.Edit;
                if Zakupljeno>0 then
                  begin
                    Dec(Zakupljeno);
                    tblPlahtaTIP_ZASEDENOSTI.AsInteger := 7; { zakupljeno }
                  end
                else if Rezervirano>0 then
                  begin
                    Dec(Rezervirano);
                    tblPlahtaTIP_ZASEDENOSTI.AsInteger := 4; { rezervirano (posebno) }
                  end
                else if Potrjeno>0 then
                  begin
                    Dec(Potrjeno);
                    tblPlahtaTIP_ZASEDENOSTI.AsInteger := 5; { potrjeno (posebno) }
                  end;
                Kapaciteta := tblPlahtaKAPACITETA.AsInteger;
                tblPlahtaZASEDENO.AsInteger := Kapaciteta;
                tblPlahtaPROSTO.AsInteger := 0;
                tblPlahta.Post;
              end;
            tblPlahta.Next;
          end;
    end;
end;   *)

end.
