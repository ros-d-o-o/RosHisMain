unit DataObdelavaPlahte;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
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
  private
    { Private declarations }
    procedure ZacetniPrepis;
    procedure PopravekZaRezervacije;
  public
    { Public declarations }
    procedure ObdelajPodatkeZaPlahto(Obrat:Integer;DatumOd,DatumDo:TDateTime);
  end;

var
  dmObdelavaPlahte: TdmObdelavaPlahte;

implementation

uses
  DataPlahtaOsnova, AppGlob;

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

procedure TdmObdelavaPlahte.ObdelajPodatkeZaPlahto(Obrat:Integer;DatumOd,DatumDo:TDateTime);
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
          ZacetniPrepis;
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
end;

procedure TdmObdelavaPlahte.ZacetniPrepis;
var
  Zasedeno,Rezervirano,Kapaciteta,Potrjeno : Integer;
begin
  with dmPlahtaOsnova do
    begin
      tblPlahta.Insert;
      { osnovna polja prepisemo direktno }
      tblPlahta['DATUM;TIP_PROSTOR'] := sqlInverti['DATUM;TIP_PROSTOR_ID'];
      tblPlahta['PROSTOR_ID'] := IntToZeroStr(sqlInverti['TIP_PROSTOR_ID'],2)+'/'+
                                 IntToStr(sqlInverti['PROSTOR_ID']);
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
end;

end.
