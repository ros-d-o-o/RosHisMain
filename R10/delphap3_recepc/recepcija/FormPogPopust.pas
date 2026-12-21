unit FormPogPopust;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPogPopust = class(TForm)
    Panel1: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    sqlPopust: TFDQuery;
    sqlPopustPOPUST_ID: TFloatField;
    sqlPopustNazivPopusta: TStringField;
    sqlPopustODSTOTEK: TFloatField;
    sqlPopustZNESEK: TFloatField;
    sqlPopustVALUTA_ID: TFloatField;
    dsPopust: TDataSource;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    sqlPopustValuta: TStringField;
    DBLookupComboBox1: TDBLookupComboBox;
    sqlPopustPOG_REZ_ID: TFloatField;
    sqlPopustPOZICIJA: TFloatField;
    sqlPopustLETO_OD: TFloatField;
    sqlPopustLETO_DO: TFloatField;
    sqlPopustVrstaPop: TStringField;
    sqlPopustDodLezisce: TStringField;
    Label3: TLabel;
    DBEdit6: TDBEdit;
    Label6: TLabel;
    DBEdit7: TDBEdit;
    Label7: TLabel;
    DBEdit8: TDBEdit;
    DBText1: TDBText;
    sqlPopustVrsta: TStringField;
    Panel2: TPanel;
    sqlPopustZnesekPrikaz: TFloatField;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sqlPopustCalcFields(DataSet: TDataSet);
    procedure DBEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit5Exit(Sender: TObject);
    procedure DBEdit4Exit(Sender: TObject);
    procedure sqlPopustBeforePost(DataSet: TDataSet);
    procedure sqlPopustBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    procedure PostaviVidnostPolj;
    procedure ZapisiKronologijo(ID : integer);
  public
    { Public declarations }
    Pog_Rez : byte;
    PopObrat : integer;
    procedure DodajanjePopusta;
    procedure SpreminjanjePopusta;
    procedure PobrisiPopusteRezervacije(Rez:Integer);
    procedure PobrisiPopustePogodbe(Pog:Integer);
    function NovaPozicija_pop_rez(Rez:Integer):Integer;
    function NovaPozicija_pop_pog(Rez:Integer):Integer;
  end;

var
  frmPogPopust: TfrmPogPopust;

implementation

uses
  UnitListeREC, DialogOsnova, DataSQL, DataValutaIzbira, Global_params, 
  UnitKonvertSQL, DataRezervacije, AppGlob, UnitPrevod, DataKronologija, FormStylesRcp;

{$R *.DFM}

procedure TfrmPogPopust.FormKeyPress(Sender: TObject; var Key: Char);
begin
  dlgOsnova.FormKeyPress(Sender,Key);
end;

procedure TfrmPogPopust.ZapisiKronologijo(ID : integer);
var
  Tekst : string;
begin
  if ID=0 then
    Tekst := 'VPIS POPUSTA V REZERVACIJO  - REZ:'
  else if ID=2 then
    Tekst := 'BRISANJE POPUSTA IZ REZERVACIJE  - REZ:'
  else
    Tekst := 'SPREMEMBA POPUSTA V REZERVACIJI  - REZ:';

   Tekst := Tekst + IntToStr(sqlPopustPOG_REZ_ID.AsInteger)+
                       ' - '  +dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+' - ' +
                       sqlPopustNazivPopusta.AsString+' '+
                       FormatFloat('###,###,##0.00',sqlPopustODSTOTEK.AsFloat)+' %';

   if sqlPopustZNESEK.AsFloat <> 0 then
     Tekst := Tekst + ', zeskovno: '+FormatFloat('###,###,##0.00',sqlPopustZNESEK.AsFloat);

   dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now, Tekst);
end;

procedure TfrmPogPopust.sqlPopustBeforeDelete(DataSet: TDataSet);
begin
  ZapisiKronologijo(2);
end;

procedure TfrmPogPopust.sqlPopustBeforePost(DataSet: TDataSet);
begin
  if sqlPopust.State=dsInsert then
    ZapisiKronologijo(0)
  else
    ZapisiKronologijo(1);
end;

procedure TfrmPogPopust.sqlPopustCalcFields(DataSet: TDataSet);
var
  Proc : Double;
begin
  dmSQL.Query('SELECT NAZIV,VRSTA,DODATNO_L FROM POPUST WHERE POPUST_ID='+inttostr(sqlPopustPOPUST_ID.AsInteger),'dbRecepc');
  if not dmSQL.Prazno then begin
    sqlPopust['NazivPopusta'] := dmSQL.sql.fieldbyname('NAZIV').AsString;

    sqlPopust['Vrsta'] := dmSQL.sql.fieldbyname('VRSTA').AsString;
    if dmSQL.sql.fieldbyname('VRSTA').AsString = 'P' then
      sqlPopust['VrstaPop'] := PrevedenTekst('Prijava')
    else
      sqlPopust['VrstaPop'] := PrevedenTekst('Raèun');

    if dmSQL.sql.fieldbyname('DODATNO_L').AsString = 'D' then
      sqlPopust['DodLezisce'] := PrevedenTekst('Dodatno')
    else if dmSQL.sql.fieldbyname('DODATNO_L').AsString = 'N' then
      sqlPopust['DodLezisce'] := PrevedenTekst('Osnovno');
  end;

  if sqlPopustZNESEK.AsFloat <> 0 then
    sqlPopust['ZnesekPrikaz'] := sqlPopust['ZNESEK'];
end;

procedure TfrmPogPopust.PostaviVidnostPolj;
begin
  Label5.Visible := (sqlPopustVrsta.AsString = 'R') OR ((sqlPopustVrsta.AsString = 'P') AND (sqlPopustODSTOTEK.AsFloat=0));
  DBEdit5.Visible := (sqlPopustVrsta.AsString = 'R') OR ((sqlPopustVrsta.AsString = 'P') AND (sqlPopustODSTOTEK.AsFloat=0));
  DBLookupComboBox1.Visible := (sqlPopustVrsta.AsString = 'R') OR ((sqlPopustVrsta.AsString = 'P') AND (sqlPopustODSTOTEK.AsFloat=0));

//  DBEdit4.ReadOnly := sqlPopustVrsta.AsString = 'P';

  Label6.Visible := sqlPopustVrsta.AsString = 'P';
  DBEdit7.Visible := sqlPopustVrsta.AsString = 'P';
  Label7.Visible := sqlPopustVrsta.AsString = 'P';
  DBEdit8.Visible := sqlPopustVrsta.AsString = 'P';
  Label3.Visible := sqlPopustVrsta.AsString = 'P';
  DBEdit6.Visible := sqlPopustVrsta.AsString = 'P';

  if OmejitevPopustProc_Znesek_prm then begin
    DBEdit4.ReadOnly := false;
    DBEdit5.ReadOnly := false;
    if ((sqlPopustODSTOTEK.AsFloat=0) and (sqlPopustZNESEK.AsFloat=0)) or
       ((sqlPopustODSTOTEK.AsFloat<>0) and (sqlPopustZNESEK.AsFloat<>0)) then begin
      DBEdit4.ReadOnly := false;
      DBEdit5.ReadOnly := false;
    end
    else if sqlPopustODSTOTEK.AsFloat<>0 then
      DBEdit5.ReadOnly := true
    else if sqlPopustZNESEK.AsFloat<>0 then
      DBEdit4.ReadOnly := true;
  end;
end;

procedure TfrmPogPopust.DodajanjePopusta;
begin
  Caption := PrevedenTekst('Dodajanje popusta');

  PostaviVidnostPolj;

  ActiveControl:=DBEdit2;

  if ShowModal = mrOK then begin

    sqlPopust.Post;
  end
  else
    sqlPopust.Cancel;
end;

procedure TfrmPogPopust.SpreminjanjePopusta;
begin
  Caption := PrevedenTekst('Spreminjanje podatkov');

  PostaviVidnostPolj;

  ActiveControl:=DBEdit4;

  sqlPopust.Edit;

  if ShowModal = mrOK then begin

    sqlPopust.Post;
  end
  else
    sqlPopust.Cancel;
end;

procedure TfrmPogPopust.DBEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra, L_od,L_do:integer;
    naziv:string;
    odstotek:double;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehPopustov(PopObrat,{'R',}sifra,naziv,odstotek) then begin
                sqlPopust['POPUST_ID'] := sifra;
                sqlPopust['ODSTOTEK'] := odstotek;

                dmSQL.Query('SELECT LETO_OD, LETO_DO FROM POPUST WHERE POPUST_ID='+inttostr(sqlPopustPOPUST_ID.AsInteger),'dbRecepc');
                if not dmSQL.Prazno then begin
                  L_od := dmSQL.sql.fieldbyname('LETO_OD').AsInteger;
                  L_do := dmSQL.sql.fieldbyname('LETO_DO').AsInteger;
                  if sqlPopustVrsta.AsString = 'P' then begin
                    sqlPopust['LETO_OD'] := L_od;
                    sqlPopust['LETO_DO'] := L_do;
                  end
                  else begin
                    sqlPopust['LETO_OD'] := null;
                    sqlPopust['LETO_DO'] := null;
                  end;
                end;

                PostaviVidnostPolj;
              end;
            end;
  end;
end;

procedure TfrmPogPopust.DBEdit2Exit(Sender: TObject);
var Naziv,Tekst,Vrsta, Stavek : string;
    odstotek:double;
    L_od,L_do : integer;

  function PopustOK : boolean;
  begin
    Result := true;
    if Pog_Rez=0 then
      Exit;

    if (Vrsta='R') AND (L_od<>0) then begin

      try
        if MsSQL then
          dmSQL.Query('SELECT Max(cast(DATUM_KON as int) - cast(DATUM_ZAC as int)) as NOCI ' +
                        'FROM REZERV_DOLOCILA '+
                       'WHERE ISNULL(STATUS,'''+' '+''')<>'''+'S''' +
                        ' and REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger),'dbRecepc')
        else
          dmSQL.Query('SELECT Max(DATUM_KON-DATUM_ZAC) as NOCI ' +
                        'FROM REZERV_DOLOCILA '+
                       'WHERE nvl(STATUS,'''+' '+''')<>'''+'S''' +
                        ' and REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger),'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('NOCI').AsInteger<>0) then

          Result := dmSQL.SQL.FieldByName('NOCI').AsInteger >= L_od

        else
          Result := false;
      except
      end;

    end;
  end;

begin
  if PopustObrat_prm then
    Stavek := 'select POPUST.NAZIV,decode(nvl(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK,'+
                     'POPUST.LETO_OD, POPUST.LETO_DO, POPUST.VRSTA '+
               ' from POPUST,POPUST_OBRAT '+
              ' where POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
                ' and nvl(POPUST.NEAKTIVNO,0)<>1 and POPUST.PRIV_POP_ID is null '+
                ' and POPUST_OBRAT.OBRAT_ID='+IntToStr(PopObrat) +
                ' and POPUST.POPUST_ID='+IntToStr(sqlPopustPOPUST_ID.AsInteger)
  else
    Stavek := 'SELECT NAZIV,ODSTOTEK,LETO_OD, LETO_DO, VRSTA FROM POPUST '+
              ' WHERE nvl(NEAKTIVNO,0)<>1 and PRIV_POP_ID is null '+
                ' and POPUST_ID='+inttostr(sqlPopustPOPUST_ID.AsInteger);

  dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');
  if not dmSQL.Prazno then begin
    Naziv := dmSQL.sql.fieldbyname('NAZIV').AsString;
    odstotek := dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat;
    L_od := dmSQL.sql.fieldbyname('LETO_OD').AsInteger;
    L_do := dmSQL.sql.fieldbyname('LETO_DO').AsInteger;
    Vrsta := dmSQL.sql.fieldbyname('VRSTA').AsString;

    if Naziv='' then begin
      if Prevedi_prm then
        Tekst := 'Popust ne postoji!'
      else
        Tekst := 'Vnešena številka popusta ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit2;
      DBEdit2.SelectAll;
    end
    else if not PopustOK then begin
      if Prevedi_prm then
        Tekst := 'Izbrani popust ne ustreza pogojem!'
      else
        Tekst := 'Izbrani popust ne ustreza pogojem!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit2;
      DBEdit2.SelectAll;
    end
    else if (sqlPopust.State = dsInsert) OR DBEdit2.Modified then begin
      sqlPopust['ODSTOTEK'] := odstotek;
      if sqlPopustVrsta.AsString = 'P' then begin
        sqlPopust['LETO_OD'] := L_od;
        sqlPopust['LETO_DO'] := L_do;
      end
      else begin
        sqlPopust['LETO_OD'] := null;
        sqlPopust['LETO_DO'] := null;
      end;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Popust ne postoji!'
    else
      Tekst := 'Vnešena številka popusta ni dovoljena!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit2;
    DBEdit2.SelectAll;
  end;

  PostaviVidnostPolj;

end;

procedure TfrmPogPopust.DBEdit4Exit(Sender: TObject);
var
  Stavek : string;
begin
  if sqlPopust['ODSTOTEK'] = null then
    sqlPopust['ODSTOTEK'] := 0;


  PostaviVidnostPolj;

{ omogoèe vpis odstotka <> šifrant    !!!!!!!!!! }
// 28.09.2018 - ponovno aktivirano --> procent se spraminja le, ko je v šifranti procent =0.
// èe omogoèim vedno spreminjanje procenta, je potrebno spremeniti/prilagoditi obravnavo popustov v raèunu!!!
  if (sqlPopustPOPUST_ID.AsInteger <> 0) AND (sqlPopustODSTOTEK.AsFloat <> 0) then begin

    if PopustObrat_prm then
      Stavek := KonvertSQL.Prevedi_SQL(
                'select decode(nvl(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK '+
                 ' from POPUST,POPUST_OBRAT '+
                ' where POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
                  ' and POPUST_OBRAT.OBRAT_ID='+IntToStr(PopObrat) +
                  ' and POPUST.POPUST_ID='+IntToStr(sqlPopustPOPUST_ID.AsInteger))
    else
      Stavek := 'SELECT ODSTOTEK FROM POPUST WHERE POPUST_ID='+inttostr(sqlPopustPOPUST_ID.AsInteger);

    dmSQL.Query(Stavek,'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat<>0) AND
       (sqlPopustODSTOTEK.AsFloat <> dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat) then
      sqlPopustODSTOTEK.AsFloat := dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat;
  end;
end;

procedure TfrmPogPopust.DBEdit5Exit(Sender: TObject);
begin
  if sqlPopust['ZNESEK'] = null then
    sqlPopust['ZNESEK'] := 0;

  if (sqlPopustZNESEK.AsFloat <> 0) AND (sqlPopust['VALUTA_ID'] = null) then
    sqlPopust['VALUTA_ID'] := VodilnaValuta_prm;

  PostaviVidnostPolj;
end;

procedure TfrmPogPopust.PobrisiPopusteRezervacije(Rez:Integer);
begin
  dmSQL.Exec('DELETE FROM REZERV_POPUSTI'#13+
             'WHERE POG_REZ_ID='+IntToStr(Rez),'dbRecepc');
end;

procedure TfrmPogPopust.PobrisiPopustePogodbe(Pog:Integer);
begin
  dmSQL.Exec('DELETE FROM POGODBA_POPUSTI'#13+
             'WHERE POG_REZ_ID='+IntToStr(Pog),'dbRecepc');
end;

function TfrmPogPopust.NovaPozicija_pop_rez(Rez:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from REZERV_POPUSTI'+
              ' where POG_REZ_ID='+IntToStr(Rez), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

function TfrmPogPopust.NovaPozicija_pop_pog(Rez:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from POGODBA_POPUSTI'+
              ' where POG_REZ_ID='+IntToStr(Rez), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

end.



