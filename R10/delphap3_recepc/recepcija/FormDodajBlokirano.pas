unit FormDodajBlokirano;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, DBCtrls, Mask, Buttons, ExtCtrls, ComCtrls, 
  wwdbdatetimepicker, Grids, DBGrids, Wwdbigrd, Wwdbgrid, Db, Wwdatsrc,
  wwdbedit, Wwdotdot, Wwdbcomb;

type
  TfrmDodajBlokirano = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label12: TLabel;
    DAT_PREJEM: TwwDBDateTimePicker;
    DAT_IZDAJE: TwwDBDateTimePicker;
    edOpombe: TDBMemo;
    lblOpomba: TLabel;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    DBEdit4: TDBEdit;
    LegaSobe: TLabel;
    edNazivTipa: TEdit;
    Label1: TLabel;
    Label6: TLabel;
    wwDBComboBox1: TwwDBComboBox;
    edSobe: TEdit;
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit7KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit6Exit(Sender: TObject);
    procedure DBEdit7Exit(Sender: TObject);
    procedure DBEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit4KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit4Exit(Sender: TObject);
  private
    { Private declarations }
    procedure PreveriInPostaviGosta(st_gosta : double);
  public
    { Public declarations }
    Operacija : byte;
  end;

var
  frmDodajBlokirano: TfrmDodajBlokirano;

implementation

uses
  UnitListeREC, Global_params, RecpGlob, DataSQL, DataBlokirane, FormBlokirane, 
  FormIzbiraProstora, UnitPrevod, DataProstori, AppGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmDodajBlokirano.FormShow(Sender: TObject);
var
  jezik,valuta:integer;
begin
  with dmBlokirane do begin
    ScrollBox1.Enabled := true;
    BitBtn1.Enabled := true;

    ActiveControl := DAT_PREJEM;
    edSobe.Text := '';
    edSobe.Visible := false;

    if Operacija = 0 then begin
      pnlGlava.Caption := 'Dodajanje podatkov';
      edNazivTipa.Text := '';
      LegaSobe.Caption := '';
      lblOpomba.Caption := '';

      DBEdit7.Enabled := true;
    end
    else if Operacija = 1 then begin
      pnlGlava.Caption := 'Spreminjanje podatkov';
      edNazivTipa.Text := NazivTipaSobe(dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger);

      dmSQL.Query('select OPOMBA '+
                  'from GOST where GOST_ID='+FloatToStr(dmBlokirane.sqlBlokiraneGOST_ID.Value),'dbRecepc');

      if not dmSQL.Prazno then
        lblOpomba.Caption := dmSQL.SQL.FieldByName('OPOMBA').AsString
      else
        lblOpomba.Caption := '';

      DBEdit7.Enabled := dmBlokirane.sqlBlokirane['GOST_ID']=Null;
    end;

  end;
end;

procedure TfrmDodajBlokirano.FormKeyPress(Sender: TObject; var Key: Char);
begin
 {if ActiveControl = DBMemo1 then Exit;}

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajBlokirano.PreveriInPostaviGosta(st_gosta : double);
var Naziv,Naslov,post_id,Kraj,Spol,Opomba:string;
    drz_id:integer;
    jezik,valuta:integer;
    Tekst : string;
begin
  dmSQL.Query('select NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, OPOMBA, DRZAVA_ID, SPOL '+
              'from GOST where GOST_ID='+FloatToStr(st_gosta),'dbRecepc');

  if not dmSQL.Prazno then begin
    Naziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
    Opomba := dmSQL.SQL.FieldByName('OPOMBA').AsString;

    dmBlokirane.sqlBlokiraneGOST_ID.Value := st_gosta;
    dmBlokirane.sqlBlokiraneNAZIV_OSEBA.AsString := Naziv;

    lblOpomba.Caption := Opomba;

    DBEdit7.Enabled := dmBlokirane.sqlBlokirane['GOST_ID']=Null;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Gost ne postoji!'
    else
      Tekst := 'Vnešena številka gosta ne obstaja!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit6;
    DBEdit6.SelectAll;
  end;
end;

procedure TfrmDodajBlokirano.DBEdit7KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Naziv,naslov,kraj,rojen,opomba,spol:string;
    st_gosta : double;
    drz_id:integer;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaVsehGostov(st_gosta,Naziv,naslov,kraj,rojen,opomba,drz_id,spol) then begin
                dmBlokirane.sqlBlokiraneNAZIV_OSEBA.AsString := Naziv;
                ActiveControl := DBEdit6;
                DBEdit6.SelectAll;
                PreveriInPostaviGosta(st_gosta);
              end;
            end;
  end;
end;

procedure TfrmDodajBlokirano.DBEdit6Exit(Sender: TObject);
begin
  if DBEdit6.Modified then begin
    if dmBlokirane.sqlBlokirane['GOST_ID']<>Null then begin
      PreveriInPostaviGosta(dmBlokirane.sqlBlokiraneGOST_ID.Value);
    end
    else
      DBEdit7.Enabled := dmBlokirane.sqlBlokirane['GOST_ID']=Null;
  end;
end;

procedure TfrmDodajBlokirano.DBEdit7Exit(Sender: TObject);
begin
  if DBEdit7.Text = '' then begin
    ActiveControl:=DBEdit7;
    DBEdit7.SelectAll;
  end;
end;

procedure TfrmDodajBlokirano.DBEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaTipovSob(dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger,0,sifra,naziv) then begin
                dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger:=sifra;
                edNazivTipa.text:=naziv;
              end;
            end;
  end;
end;

procedure TfrmDodajBlokirano.DBEdit2Exit(Sender: TObject);
var st,err:integer;
    Tekst : string;
begin
  val(DBEdit2.text,st,err);
  if (err=0) then begin
    edNazivTipa.text:=NazivTipaSobe(st);
    if(edNazivTipa.text='')then begin
      if Prevedi_prm then
        Tekst := 'Tip sobe ne postoji!'
      else
        Tekst := 'Vnešena številka tipa sobe ne obstaja!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit2;
      DBEdit2.SelectAll;
    end;
  end;
  {else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit2;
    DBEdit2.SelectAll;
  end;}
end;

procedure TfrmDodajBlokirano.DBEdit4KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var TipSobe,Soba,Tip,status,err,i:integer;
    Multi : boolean;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              Multi := dmBlokirane.sqlBlokirane.State = dsInsert;
              if frmIzbiraProstora.IzbiraProstora(Multi, true,
                                                  dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger, 0, 0,
                                                  dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger,
                                                  dmBlokirane.sqlBlokiraneDATUM_ZAC.AsDateTime,
                                                  dmBlokirane.sqlBlokiraneDATUM_KON.AsDateTime,
                                                  'N', TipSobe,Soba) then begin
                dmBlokirane.sqlBlokiranePROSTOR_ID.AsInteger:=Soba;

                with frmIzbiraProstora.DBGrid1, frmIzbiraProstora.DBGrid1.datasource.dataset do begin
                  if Multi AND (SelectedList.Count > 0) then begin
                    edSobe.Text := '';
                    LegaSobe.Caption := '';
                    DisableControls;
                    for i:= 0 to SelectedList.Count-1 do begin
                      GotoBookmark(SelectedList.items[i]);
                      if i>0 then
                        edSobe.Text := edSobe.Text + ', ';
                      edSobe.Text := edSobe.Text + IntToStr(frmIzbiraProstora.sqlProstori.FieldByName('PROSTOR_ID').AsInteger);
                    end;
                    EnableControls;
                    edSobe.Visible := true;
                  end
                  else
                    edSobe.Visible := false;
                end;

              end
              else begin
                edSobe.Visible := false;
              end;
            end;
    VK_F3 : begin
              Key:=0;
              if dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger=0 then begin
                if ListaVsehSob(dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger,
                                0,Soba,Tip,status) then
                  dmBlokirane.sqlBlokiranePROSTOR_ID.AsInteger:=Soba;
              end
              else begin
                if ListaSobTipa(dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger,
                                0,dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger,
                                Soba,status) then
                  dmBlokirane.sqlBlokiranePROSTOR_ID.AsInteger:=Soba;
              end;
            end;
  end;
end;

procedure TfrmDodajBlokirano.DBEdit4Exit(Sender: TObject);
var Soba,err, Napaka,M_Z,Prosto_L :integer;
    tip,status,nadstropje:integer;
    Tekst,Lega : string;

  function SobaJeNeuporabne : boolean;
  begin
    Result := false;

    try
      dmSQL.Query('select PROSTOR_ID from PROSTOR ' +
                   'where PROSTOR_ID = '+IntToStr(dmBlokirane.sqlBlokiranePROSTOR_ID.AsInteger) +
                    ' and OBRAT_ID = '+IntToStr(dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger) +
                    ' and STATUS_N = 3 '+
                    ' and DAT_NEUPORAB_OD < '+FormatSQLDate(dmBlokirane.sqlBlokiraneDATUM_KON.AsDateTime) +
                    ' and DAT_NEUPORAB_DO > '+FormatSQLDate(dmBlokirane.sqlBlokiraneDATUM_ZAC.AsDateTime) +
                  ' union '+
                  'select PROSTOR_ID from PROSTOR_STANJE ' +
                   'where PROSTOR_ID = '+IntToStr(dmBlokirane.sqlBlokiranePROSTOR_ID.AsInteger) +
                    ' and OBRAT_ID = '+IntToStr(dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger) +
                    ' and STATUS = 3 '+
                    ' and DATUM_OD < '+FormatSQLDate(dmBlokirane.sqlBlokiraneDATUM_KON.AsDateTime) +
                    ' and DATUM_DO > '+FormatSQLDate(dmBlokirane.sqlBlokiraneDATUM_ZAC.AsDateTime), 'dbRecepc');

      Result := (not dmSQL.Prazno) AND
                (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = dmBlokirane.sqlBlokiranePROSTOR_ID.AsInteger);

    except
    end;
  end;

  function Priselitev(tip,soba:integer):boolean;
  begin
    Result := true;
    M_Z := $FF;

    if SobaJeNeuporabne then begin
      if Prevedi_prm then
        Tekst := 'Soba je neupotrebljiva! '
      else
        Tekst := 'Soba je neuporabna! ';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      Result:=False;
    end
    else
      Result := Invert_Prosto(dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger,
                              0,
                              dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger,
                              dmBlokirane.sqlBlokiranePROSTOR_ID.AsInteger,
                              0,
                              dmBlokirane.sqlBlokiraneDATUM_ZAC.AsDateTime,
                              dmBlokirane.sqlBlokiraneDATUM_KON.AsDateTime,
                              0, { operacija zasedanja }
                              1, { koliko oseb }
                              M_Z,
                              Napaka, Prosto_L);

  end;

begin
  if ActiveControl=DBEdit2 then Exit;

  Val(DBEdit4.text,Soba,err);
  if err=0 then begin
    if SobaObstaja(dmBlokirane.sqlBlokiraneOBRAT_ID.AsInteger,0,
                   dmBlokirane.sqlBlokiranePROSTOR_ID.AsInteger,
                   Tip,status,nadstropje,Lega) then begin
      LegaSobe.Caption := Lega;

      if dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger=0 then begin
        dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger:=Tip;
        edNazivTipa.text:=NazivTipaSobe(Tip);

        if not Priselitev(tip,soba) then begin
          ActiveControl:=DBEdit4;
          DBEdit4.SelectAll;
        end;
      end
      else begin
        if dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger<>Tip then begin
          if Prevedi_prm then
            Tekst := 'Tip sobe ne odgovara! Dali odabrem drugi tip sobe?'
          else
            Tekst := 'Tip prostora ni ustrezen! Ali doloèim ustrezen tip?';

          if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
            dmBlokirane.sqlBlokiraneTIP_PROSTOR_ID.AsInteger:=Tip;
            edNazivTipa.text:=NazivTipaSobe(Tip);

            if not Priselitev(tip,soba) then begin
              ActiveControl:=DBEdit4;
              DBEdit4.SelectAll;
            end;
          end
          else begin
            ActiveControl:=DBEdit4;
            DBEdit4.SelectAll;
          end;
        end
        else if not Priselitev(tip,soba) then begin
          ActiveControl:=DBEdit4;
          DBEdit4.SelectAll;
        end;
      end;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Broj sobe ne postoji!'
      else
        Tekst := 'Vnešena številka prostora ne obstaja!';

      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
      ActiveControl:=DBEdit4;
      DBEdit4.SelectAll;
    end;
  end
  else begin
    if Prevedi_prm then
      Tekst := 'Birani znaki nisu brojke!'
    else
      Tekst := 'Vnešeni znaki niso številke!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    ActiveControl:=DBEdit4;
    DBEdit4.SelectAll;
  end;
end;

end.
