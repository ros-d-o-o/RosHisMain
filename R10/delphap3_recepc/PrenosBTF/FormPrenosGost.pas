unit FormPrenosGost;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, DBCtrls, Grids, DBGrids, Buttons;

type
  TfrmPrenosGost = class(TForm)
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    DBGrid2: TDBGrid;
    DBNavigator2: TDBNavigator;
    SpeedButton1: TSpeedButton;
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrenosGost: TfrmPrenosGost;

implementation

uses dataBTF, DataPrenos, DataAIOsnovaSeqRCP, AppGlob, DataSQL;

{$R *.DFM}

procedure PrenosGostov;
var
  Drzava : Integer;
  PostaStev,PostaNaziv : String;

  ImeGosta : string;
  DatumRojstva : TDateTime;

  function SifraDrzave(Oznaka : string) : Integer;
  begin
    Result := 1;
    try
      dmSQL.Query('select DRZAVA_ID from DRZAVA where OZNAKA='+#39+Oznaka+#39, 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
    except
    end;
  end;

  function NazivPoste(Sifra : String) : String;
  begin
    Result := '';
    try
      dmSQL.Query('select NAZIVPOSTA from POSTA where POSTA_ID='+#39+Sifra+#39, 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString;
    except
    end;
  end;

  function PostoObstaja(Niz : string) : boolean;
  begin
    Result := false;
    if Niz = '' then Exit;
    try
      dmSQL.Query('select POSTA_ID,NAZIVPOSTA from POSTA where '+
                  ' NAZIVPOSTA LIKE '+#39+'%'+Niz+'%'+#39, 'dbRecepc');
      if not dmSQL.Prazno then begin
        PostaStev  := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
        PostaNaziv := dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString;
        Result := true;
      end;
    except
    end;
  end;

  procedure DolociPosto;
  var
    L : integer;
    NazivPosteBTF : string;
  begin
    NazivPosteBTF := YuTo1250(Trim(dmBTF.tblGostjePosta.AsString));
    L:=Length(NazivPosteBTF);

    if L<>0 then begin
      PostaStev := Trim(Copy(NazivPosteBTF, 1, Pos(' ',NazivPosteBTF)));

      if IsNumber(PostaStev) then begin
        PostaNaziv := NazivPoste(PostaStev);
      end
      else begin
        if not PostoObstaja(AnsiUpperCase(NazivPosteBTF)) then begin
          if not PostoObstaja(AnsiUpperCase(PostaStev)) then begin
            PostaStev  := '';
            PostaNaziv := NazivPosteBTF;
          end;
        end;
      end;
    end
    else begin
      PostaStev  := '';
      PostaNaziv := '';
    end;
  end;

  function GostObstaja : boolean;
  var
    Gost_id : LongInt;
  begin
    Result := false;
    try
      dmSQL.Query('select GOST_ID,DAT_ROJSTVA from GOST where '+
                  ' NAZIV LIKE '+#39+'%'+ImeGosta+'%'+#39, 'dbRecepc');
      if not dmSQL.Prazno then begin
        if DatumRojstva = dmSQL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime then begin
          Gost_id := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;

          if dmPrenos.tblGost.Locate('GOST_ID',Gost_id,[]) then
            Result := true;
        end;
      end;
    except
    end;
  end;

begin
  with dmPrenos,dmBTF do begin
    if tblGostjeDomaciTuj.AsInteger > 1 then Exit;

    ImeGosta := YuTo1250(tblGostjeImeGosta.AsString);
    DatumRojstva := tblGostjeDatumRojstva.AsDateTime;

    {if GostObstaja then begin
      tblGost.Edit;
    end
    else begin
      tblGost.Insert;
      tblGost['GOST_ID']         := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
    end;}

    tblGost.Insert;
    tblGost['GOST_ID']         := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');

    if tblGostjeDomaciTuj.AsInteger = 0 then
      tblGost['TIP_GOST']        := 'D'
    else
      tblGost['TIP_GOST']        := 'T';


    if tblGostjeStalen.AsInteger = 0 then
      tblGost['STALNOST']        := '1'
    else
      tblGost['STALNOST']        := '2';


    tblGost['NAZIV']           := ImeGosta; {YuTo1250(tblGostjeImeGosta.AsString);}

    if tblGostjeSpol.AsInteger = 0 then
      tblGost['SPOL']            := 'M'
    else
      tblGost['SPOL']            := 'Z';

    tblGost['DAT_ROJSTVA']     := DatumRojstva; {tblGostjeDatumRojstva.AsDateTime;}
    tblGost['EMSO']            := tblGostjeEMSO.AsString;

    tblGost['KRAJ_ROJSTVA']    := YuTo1250(tblGostjeKrajRojstva.AsString);

    tblGost['NAS_ULICA']       := YuTo1250(tblGostjeNaslov.AsString);


    if tblGostjeDomaciTuj.AsInteger = 0 then begin
      DolociPosto;
      tblGost['NAS_POSTA']       := PostaStev;
      tblGost['NAS_KRAJ']        := PostaNaziv;
      tblGost['DRZAVA_ID']       := 1;
    end
    else begin
      tblGost['NAS_KRAJ']       := YuTo1250(tblGostjeKrajBivanja.AsString);
      Drzava := SifraDrzave(tblGostjeOznakaDrzave.AsString);
      tblGost['DRZAVA_ID']      := Drzava;
    end;

    tblGost['OBCINA_ID']       := 0;

    tblGost['PODJETJE']        := '';
    tblGost['POKLIC_ID']       := '';
    tblGost['DEJAVNOST_ID']    := '';
    tblGost['STOPNJA_IZOB']    := 0;
    tblGost['STAN']            := 0;

    if (tblGostjeDomaciTuj.AsInteger = 0) OR
       (tblGostjeListina.AsInteger=3) then
      tblGost['TIP_OS_DOK']      := 'OI'
    else
      tblGost['TIP_OS_DOK']      := 'PL';

    tblGost['ID_OS_DOK']       := YuTo1250(tblGostjeStevListine.AsString);
    tblGost['IZD_OS_DOK']      := YuTo1250(tblGostjeIzdana.AsString);
    tblGost['DAT_IZD_OS_DOK']  := tblGostjeDatumIzdaje.AsDateTime;
    tblGost['DAT_VELJ_OS_DOK'] := tblGostjeDatumVeljavnosti.AsDateTime;

    if tblGostjeSporocila.AsInteger = 0 then
      tblGost['SPOROCILA']       := 'N'
    else
      tblGost['SPOROCILA']       := 'D';

    tblGost['INTERES']         := 0;
    tblGost['OPOMBA']          := YuTo1250(tblGostjeOpomba.AsString);

   {tblGost['STEVILO_BIVANJ'] := tblGostjeStevBivanj.AsInteger; }


    tblGost.Post;
  end;
end;

procedure TfrmPrenosGost.SpeedButton1Click(Sender: TObject);
begin
  dmPrenos.tblGost.DisableControls;

  dmBTF.tblGostje.First;
  dmBTF.tblGostje.DisableControls;

  while not dmBTF.tblGostje.Eof do begin
    PrenosGostov;
    dmBTF.tblGostje.Next;
  end;
end;

end.
