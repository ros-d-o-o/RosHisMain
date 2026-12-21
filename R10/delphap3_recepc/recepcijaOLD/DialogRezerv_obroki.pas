unit DialogRezerv_obroki;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, ExtCtrls, Db, Wwquery, 
  Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdlgRezerv_obroki = class(TForm)
    Panel1: TPanel;
    btnCancel: TBitBtn;
    mreza: TwwDBGrid;
    sqlObroki: TFDQuery;
    dsObroki: TwwDataSource;
    sqlObrokiDATUM: TDateTimeField;
    sqlObrokiKOLICINA_Z: TFloatField;
    sqlObrokiKOLICINA_K: TFloatField;
    sqlObrokiKOLICINA_V: TFloatField;
    sqlObrokiSTORITEV_ID_Z: TFloatField;
    sqlObrokiSTORITEV_ID_K: TFloatField;
    sqlObrokiSTORITEV_ID_V: TFloatField;
    sqlObrokiDIETA: TStringField;
    sqlObrokiFLAMBE: TStringField;
    sqlObrokiDIETA_ID: TFloatField;
    btnBrisanjeSobe: TSpeedButton;
    btnPonastavi: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnBrisanjeSobeClick(Sender: TObject);
    procedure btnPonastaviClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure NapolniObroke(RezId,DolId : integer; OdDat,DoDat : TDateTime);
    procedure ZbrisiObroke(RezId,DolId : integer; OdDat,DoDat : TDateTime; Vsi : boolean);
  end;

var
  dlgRezerv_obroki: TdlgRezerv_obroki;

implementation

uses
  DialogOsnova, DataDolocila, DataSQL, AppGlob, UnitPrevod, DialogDolocila;

{$R *.DFM}

procedure TdlgRezerv_obroki.FormCreate(Sender: TObject);
begin
//  OnKeyPress := dlgOsnova.FormKeyPress;
end;

procedure TdlgRezerv_obroki.ZbrisiObroke(RezId,DolId : integer; OdDat,DoDat : TDateTime; Vsi : boolean);
var
  Stavek : string;
begin
  Stavek := 'delete from PRIJAVA_OBROKI '+
            ' where REZERVACIJA_ID='+IntToStr(RezId)+
              ' and DOLOCILO_ID='+IntToStr(DolId);
  if not Vsi then
    Stavek := Stavek + ' and DATUM >= '+FormatSQLDate(OdDat)+
                       ' and DATUM <= '+FormatSQLDate(DoDat);

  dmSQL.Exec(Stavek, 'dbRecepc');
end;

procedure TdlgRezerv_obroki.NapolniObroke(RezId,DolId : integer; OdDat,DoDat : TDateTime);
var
  Stavek : string;
begin
  Stavek :=
  'insert into PRIJAVA_OBROKI '+
  '(OBRAT_ID, DATUM, PRIJAVA_ID, KOLICINA_Z, KOLICINA_K, KOLICINA_V, DIETA, FLAMBE, REZERVACIJA_ID, DOLOCILO_ID) '+
  '(select REZERV_DOLOCILA.OBRAT_ID, DATUM.DATUM, '+
          'REZERV_DOLOCILA.KOLIKO_OSEB, '+
 	  'decode(sign(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC),0, '+
 	  '       decode(REZERV_DOLOCILA.TIP_OBROK_P,''Z'',TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,1,1))*REZERV_DOLOCILA.KOLIKO_OSEB, 0), '+
          '              decode(sign(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON),0, '+
          '       decode(REZERV_DOLOCILA.TIP_OBROK_O,''N'',0, TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,1,1))*REZERV_DOLOCILA.KOLIKO_OSEB), '+
          '              TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,1,1))*REZERV_DOLOCILA.KOLIKO_OSEB)) as KOLICINA_Z, '+
 	  'decode(sign(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC),0, '+
 	  '       decode(REZERV_DOLOCILA.TIP_OBROK_P,''V'',0,''N'',0,TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,2,1))*REZERV_DOLOCILA.KOLIKO_OSEB), '+
          '              decode(sign(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON),0, '+
          '       decode(REZERV_DOLOCILA.TIP_OBROK_O,''N'',0,''Z'',0, TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,2,1))*REZERV_DOLOCILA.KOLIKO_OSEB), '+
 	  '              TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,2,1))*REZERV_DOLOCILA.KOLIKO_OSEB)) as KOLICINA_K, '+
 	  'decode(sign(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC),0, '+
 	  '       decode(REZERV_DOLOCILA.TIP_OBROK_P,''N'',0,TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,3,1))*REZERV_DOLOCILA.KOLIKO_OSEB), '+
          '              decode(sign(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON),0, '+
          '	  decode(REZERV_DOLOCILA.TIP_OBROK_O,''V'',TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,3,1))*REZERV_DOLOCILA.KOLIKO_OSEB, 0), '+
 	  '              TO_CHAR(SUBSTR(REZERV_DOLOCILA.OBROKI,3,1))*REZERV_DOLOCILA.KOLIKO_OSEB)) as KOLICINA_V, '+
 	  'REZERV_DOLOCILA.DIETA, REZERV_DOLOCILA.FLAMBE, '+
 	  'REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID '+
   'from REZERV_DOLOCILA, DATUM '+
  'where DATUM.DATUM between REZERV_DOLOCILA.DATUM_ZAC and REZERV_DOLOCILA.DATUM_KON '+
   ' and REZERV_DOLOCILA.REZERVACIJA_ID='+IntToStr(RezId) +
   ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(DolId) +
   ' and DATUM.DATUM >= '+FormatSQLDate(OdDat)+
   ' and DATUM.DATUM <= '+FormatSQLDate(DoDat)+')';

  dmSQL.Exec(Stavek, 'dbRecepc');

end;

procedure TdlgRezerv_obroki.FormShow(Sender: TObject);
begin
  sqlObroki.Close;
  sqlObroki.paramByName('Rez').AsInteger := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
  sqlObroki.paramByName('Dol').AsInteger := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
  sqlObroki.Open;

  if (sqlObroki.EOF and sqlObroki.BOF) AND
     (MessageDlg(PrevedenTekst('Seznam pripadajoèih obrokov je prazen! Napolni?'),mtWarning,[mbYes,mbNo],0)=mrYes) then begin

    try
      with dmDolocila do
        if tblDolocila.State<>dsBrowse then
          tblDolocila.Post;
    except
      Close;
      Exit;
    end;

    NapolniObroke(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                  dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime);

    sqlObroki.Close;
    sqlObroki.paramByName('Rez').AsInteger := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
    sqlObroki.paramByName('Dol').AsInteger := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
    sqlObroki.Open;
  end;

  ActiveControl := mreza;
end;

procedure TdlgRezerv_obroki.btnBrisanjeSobeClick(Sender: TObject);
begin
  if MessageDlg(PrevedenTekst('Potrdi brisanje pripadajoèih obrokov!'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    ZbrisiObroke(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                 dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime, true);

    sqlObroki.Close;
    sqlObroki.paramByName('Rez').AsInteger := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
    sqlObroki.paramByName('Dol').AsInteger := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
    sqlObroki.Open;
  end;
end;

procedure TdlgRezerv_obroki.btnPonastaviClick(Sender: TObject);
begin
  if MessageDlg(PrevedenTekst('Potrdi ponovno postavitev pripadajoèih obrokov!'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    ZbrisiObroke(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                 dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime, true);

    NapolniObroke(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger, dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger,
                  dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime);
    sqlObroki.Close;
    sqlObroki.paramByName('Rez').AsInteger := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
    sqlObroki.paramByName('Dol').AsInteger := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;
    sqlObroki.Open;
  end;
end;

end.
