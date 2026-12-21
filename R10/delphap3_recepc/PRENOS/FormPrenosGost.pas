unit FormPrenosGost;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, DBCtrls, Grids, DBGrids;

type
  TfrmPrenosGost = class(TForm)
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    DBGrid2: TDBGrid;
    DBNavigator2: TDBNavigator;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrenosGost: TfrmPrenosGost;

implementation

uses dataBTF, DataPrenos;

{$R *.DFM}

procedure PrenosGostov;
begin
  with dmPartnerjiOsnova,dmBTF do begin
    tblGost['GOST_ID']         := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
    if tblGostjeDomaciTuj.AsInteger = 0 then
      tblGost['TIP_GOST']        := 'D'
    else
      tblGost['TIP_GOST']        := 'T'


    if tblGostjeStalen.AsInteger = 0 then
      tblGost['STALNOST']        := '1'
    else
      tblGost['STALNOST']        := '2';


    tblGost['NAZIV']           := tblGostjeImeGosta.AsString;

    if tblGostjeSpol.AsInteger = 0 then
      tblGost['SPOL']            := 'M'
    else
      tblGost['SPOL']            := 'Z';

    tblGost['DAT_ROJSTVA']     := tblGostjeDatumRojstva.AsDateTime;
    tblGost['EMSO']            := tblGostjeEMSO.AsString;

    tblGost['KRAJ_ROJSTVA']    := tblGostjeKrajRojstva.AsString;
    tblGost['NAS_ULICA']       := tblGostjeNaslov.AsString;   !!!!!   tblGostjeKrajBivanja
    tblGost['NAS_POSTA']       := ...
    tblGost['NAS_KRAJ']        := ...   tblGostjePosta
    tblGost['OBCINA_ID']       := 0;
    tblGost['DRZAVA_ID']       := ...   tblGostjeDrzava_id

    tblGost['PODJETJE']        := '';
    tblGost['POKLIC_ID']       := '';
    tblGost['DEJAVNOST_ID']    := '';
    tblGost['STOPNJA_IZOB']    := 0:
    tblGost['STAN']            := 0;
    tblGost['TIP_OS_DOK']      := tblGostje....   'OI'    tblGostjeListina
    tblGost['ID_OS_DOK']       := tblGostjeStevListine.AsString;
    tblGost['IZD_OS_DOK']      := tblGostjeIzdana.AsString;
    tblGost['DAT_IZD_OS_DOK']  := tblGostjeDatumIzdaje.AsDateTime;
    tblGost['DAT_VELJ_OS_DOK'] := tblGostjeDatumVeljavnosti.AsDateTime;

    if tblGostjeSporocila.AsInteger = 0 then
      tblGost['SPOROCILA']       := 'N'
    else
      tblGost['SPOROCILA']       := 'D';

    tblGost['INTERES']         := 0
    tblGost['OPOMBA']          := tblGostjeOpomba.AsString;


    tblGostjeStevBivanj: TWordField;

end;

end.
