unit FormCenikSestava;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, Grids, DBGrids, ExtCtrls, DB,Variants;

type
  TfrmCenikSestava = class(TForm)
    Panel1: TPanel;
    btnIzbira: TSpeedButton;
    btnSpreminjanje: TSpeedButton;
    btnBrisanje: TSpeedButton;
    grdCenik: TDBGrid;
    StatusBar1: TStatusBar;
    btnValuta: TSpeedButton;
    Label1: TLabel;
    lblVrsta: TLabel;
    lblObrat: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lblDatum: TLabel;
    btnBrisanjeValute: TSpeedButton;
    Label4: TLabel;
    lblTarifa: TLabel;
    Label6: TLabel;
    lblStoritev: TLabel;
    cbTT_vklj: TCheckBox;
    cbWEB: TCheckBox;
    procedure btnIzbiraClick(Sender: TObject);
    procedure btnSpreminjanjeClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnZapriClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure grdCenikDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnValutaClick(Sender: TObject);
    procedure btnBrisanjeValuteClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    PrvoTT_vklj,PrvoWEB : Integer;
    procedure PoazurirajGumbe;
    procedure SestavaDataChange(Sender: TObject; Field: TField);
    procedure PripraviGlavo;
  protected
    procedure PripraviPrikaz;
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmCenikSestava: TfrmCenikSestava;

implementation

uses DataSestava, FormStoritveZaIzbiro, DataCenik,
  FormCeneEnostavneStoritve, DataStoritveOsnova, DataStoritve, FinGlob,
  DataCeneSestave, FormCeneSestave, FormValute, FormIzbiraCenika,
  FormCeneSestavljeneStoritve, DataCeneSestavljeneStoritve, DataValute,
  FormIzbiraCenikaZaKopiranje, DataCenikOsnova, RecpGlob, DataSQL,
  Global_params, UnitPrevod;

{$R *.DFM}

procedure TfrmCenikSestava.PripraviPrikaz;

begin
  with dmSestava do
    begin
      { TekocaVrstaCenik := Kateri; }
      Caption := 'Cenik - sestava ';
    end;
end;

procedure TfrmCenikSestava.btnZapriClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmCenikSestava.btnIzbiraClick(Sender: TObject);
var
  Vrsta, Sifra : Integer;
begin
  if frmStoritveZaIzbiro.IzbiraStoritve([0..VSE_VRSTE]{-[3]},VSE_VRSTE,Vrsta,Sifra) then
    begin
      if dmSestava.StoritevZeObstaja(Vrsta,Sifra) then
        SplosnaNapaka('Izbrana storitev je že podana !')
      else
        begin
          dmSestava.DodajStoritev(Vrsta,Sifra);
          dmSestava.tblSestava.Refresh;

          if (dmSestava.tblSestavaVRSTA_STORITVE.AsInteger>=5) AND
             (dmSestava.tblSestavaIZPIS_DANE.AsInteger <> 0) then begin
            dmSestava.tblSestava.Edit;      { kontrola post edit }
            dmSestava.tblSestava.Post;
          end;
        end;
    end;
end;

procedure TfrmCenikSestava.PoazurirajGumbe;
var
  Prazno : Boolean;
begin
  Prazno := dmSestava.tblSestava.BOF and
            dmSestava.tblSestava.EOF;
  btnSpreminjanje.Enabled := not Prazno;
  btnBrisanje.Enabled := not Prazno;
  btnValuta.Enabled := not Prazno;
  btnBrisanjeValute.Enabled := not Prazno;
end;

procedure TfrmCenikSestava.SestavaDataChange(Sender: TObject; Field: TField);
begin
  PoazurirajGumbe;
end;

procedure TfrmCenikSestava.btnBrisanjeClick(Sender: TObject);
begin
  if not btnBrisanje.Enabled then Exit;

  SplosnoBrisanje(dmSestava.tblSestava,'Brišem izbrano storitev iz cenika ?');
end;

procedure TfrmCenikSestava.btnSpreminjanjeClick(Sender: TObject);
var
  Polje  : string;
  Valuta : Integer;
begin
  if not btnSpreminjanje.Enabled or not btnSpreminjanje.Visible then Exit;
  { ugotovimo valuto na kateri smo }
  if grdCenik.SelectedField=nil then Exit;
  with grdCenik.SelectedField do
    begin
      Polje := FieldName;

      if Polje = 'OblikaStor' then
        begin
          dmSestava.tblSestava.Edit;
          if dmSestava.tblSestava['OBLIKA_STORITVE']<>0 then
            dmSestava.tblSestava['OBLIKA_STORITVE'] := 0
          else
            dmSestava.tblSestava['OBLIKA_STORITVE'] := 1;
          dmSestava.tblSestava.Post;
          Exit;
        end;

      if Polje = 'Naziv izpis' then
        begin
          dmSestava.tblSestava.Edit;
          if dmSestava.tblSestava['IZPIS_DANE']<>0 then
            dmSestava.tblSestava['IZPIS_DANE'] := 0
          else
            dmSestava.tblSestava['IZPIS_DANE'] := 1;
          dmSestava.tblSestava.Post;
          Exit;
        end;

      if Polje = 'Naziv popust' then
        begin
          dmSestava.tblSestava.Edit;
          if dmSestava.tblSestava['DOVOLJEN_POPUST']<>0 then
            dmSestava.tblSestava['DOVOLJEN_POPUST'] := 0
          else
            dmSestava.tblSestava['DOVOLJEN_POPUST'] := 1;
          dmSestava.tblSestava.Post;
          Exit;
        end;

      if Copy(Polje,1,6)='Valuta' then
      else if Copy(Polje,1,4)='Cena' then
        Polje := 'Valuta'+Copy(Polje,5,1)
      else
        Exit;
      if dmSestava.tblSestava[Polje]<>Null then
        begin
          Valuta := dmSestava.NajdiValuto(StrToInt(Copy(Polje,Length(Polje),1)));
          if Valuta < 0 then Exit;
        end
      else
        Exit;
    end;
//  dmCeneSestave.tblCene.OnCalcFields := dmCeneSestave.CeneCalcFields;
  frmCeneSestavljeneStoritve.Prikaz(dmCenik.tblCenik['CENIK_AI'],Valuta);
  dmSestava.tblSestava.Refresh;
end;

procedure TfrmCenikSestava.Prikaz;
var
  AI : Integer;
begin
  AI := dmCenik.tblCenik['CENIK_AI'];
  dmSestava.tblSestava.SetRange([AI],[AI]);
  PripraviGlavo;
  PripraviPrikaz;
  ShowModal;
  dmSestava.tblSestava.CancelRange;
end;

procedure TfrmCenikSestava.FormCreate(Sender: TObject);
begin
  inherited;
  dmSestava.dsSestava.OnDataChange := SestavaDataChange;

  cbTT_vklj.Visible := Auto_TT_prm {AND CheckVkljucenaTT_prm};
  cbWEB.Visible := CheckWEB_prm;
end;


procedure TfrmCenikSestava.grdCenikDblClick(Sender: TObject);
begin
  btnSpreminjanjeClick(Sender);
end;

procedure TfrmCenikSestava.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_ESCAPE then
    begin
      btnZapriClick(Sender);
      Key := 0;
    end
  else if Key=VK_INSERT then
    begin
      btnIzbiraClick(Sender);
      Key := 0;
    end
  else if Key=VK_DELETE then
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end
  else if Key=VK_RETURN then
    begin
      btnSpreminjanjeClick(Sender);
      Key := 0;
    end;
end;

procedure TfrmCenikSestava.btnValutaClick(Sender: TObject);
var
  Valuta : Integer;
begin
  if not btnValuta.Visible then Exit;
  if FrmValute.Izbira then
    begin
      Valuta := dmValute.tblValuteVALUTA_ID.AsInteger;
      if dmSestava.ValutaZeObstaja(Valuta) then
        SplosnaNapaka('Ta valuta je ze uporabljena !')
      else
        begin
          dmSestava.DodajValuto(dmSestava.tblSestava['CENIK_AI'],Valuta);
          dmSestava.tblSestava.Refresh;
        end;
    end;
end;

procedure TfrmCenikSestava.PripraviGlavo;
var
  Ind : Integer;
begin
  {lblVrsta.Caption := frmIzbiraCenika.cbVrsta.Text;
  lblObrat.Caption := frmIzbiraCenika.cbObrat.Text;

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatum);
  if dmCenik.TekociDatumDo = EncodeDate(1899,12,30) then
    lblDatum.Caption := lblDatum.Caption + '     --->'
  else
    lblDatum.Caption := lblDatum.Caption + '  -  '+FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatumDo);}

  {if dmCenik.tblCenikPOGODBA_ID.AsInteger <= MAX_POG_CENIK then
    Ind := frmIzbiraCenikaZaKopiranje.cbVrsta.Items.Count - 1
  else
    Ind := IND_CENIK - dmCenik.tblCenikPOGODBA_ID.AsInteger;

  lblVrsta.Caption := frmIzbiraCenikaZaKopiranje.cbVrsta.Items.Strings[Ind];}

  if dmCenik.tblCenikPOGODBA_ID.AsInteger <= MAX_POG_CENIK then
    lblVrsta.Caption := 'Pogodbeni'
  else begin
    dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                            ' AND REC_ZDR='+IntToStr(Rec_Zdr_prm),'DBRECEPC');
    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = dmCenik.tblCenikPOGODBA_ID.AsInteger) then
      lblVrsta.Caption := dmsql.sql.fieldbyname('NAZIV').AsString;
  end;
  lblObrat.Caption := NazivObrata(dmCenik.tblCenikOBRAT_ID.AsInteger);

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenik.tblCenikDAT_VELJ_OD.AsDateTime);
  if dmCenik.tblCenikDAT_VELJ_DO.AsDateTime = EncodeDate(1899,12,30) then
    lblDatum.Caption := lblDatum.Caption + '     --->'
  else
    lblDatum.Caption := lblDatum.Caption + '  -  '+FormatDateTime('dd.mm.yyyy',dmCenik.tblCenikDAT_VELJ_DO.AsDateTime);

  lblStoritev.Caption := dmCenik.tblCenik['NAZIV'];
  lblTarifa.Caption := dmStoritveOsnova.NazivProcentTarifeStoritve(dmCenik.tblCenik['VRSTA_STORITVE'],
                                                                   dmCenik.tblCenik['STORITEV_ID']);

  PrvoTT_vklj := dmCenik.tblCenikTT_VKLJUCENA.AsInteger;
  cbTT_vklj.Checked := PrvoTT_vklj = 1;

  PrvoWEB := dmCenik.tblCenikWEB.AsInteger;
  cbWEB.Checked := PrvoWEB = 1;

  dmSestava.tblSestavaOblikaStor.Visible := dmCenik.tblCenikVRSTA_STORITVE.AsInteger = 9;
end;



procedure TfrmCenikSestava.btnBrisanjeValuteClick(Sender: TObject);
var
  Polje  : string;
  ValutaStr : string;
  Valuta : Integer;

  function BrisanjeDovoljeno : boolean;

    function StoritevAktivna : boolean;
    begin
      Result := false;
      if StopDelete_prm then begin
        dmSQL.Query('select PREMESTITEV.CENIK_AI '+
                    'from PREMESTITEV '+
                    'where PREMESTITEV.PRIJAVLJEN<>'+#39+'S'+#39+
                     ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                     ' and PREMESTITEV.VALUTA_ID='+IntToStr(Valuta) +
                     ' and PREMESTITEV.CENIK_AI='+IntToStr(dmSestava.tblSestavaCENIK_AI.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('CENIK_AI').AsInteger=dmSestava.tblSestavaCENIK_AI.AsInteger) then
          Result := true;
      end;
    end;

  begin
    Result := true;
    if (dmCenik.tblCenikVRSTA_STORITVE.AsInteger = 3) AND StoritevAktivna then begin
      Result := false;
      if Prevedi_prm then
        SplosnaNapaka('Usluga je veè aktivna!  BRISANJE NIJE DOZVOLJENO!')
      else
        SplosnaNapaka('Storitev je že aktivna!  BRISANJE NI DOVOLJENO!');
    end;
  end;

begin
  if (not btnSpreminjanje.Enabled) or (not btnBrisanjeValute.Visible) then Exit;
  { ugotovimo valuto na kateri smo }
  if grdCenik.SelectedField=nil then Exit;
  with grdCenik.SelectedField do
    begin
      Polje := FieldName;
      if Copy(Polje,1,6)='Valuta' then
      else if Copy(Polje,1,4)='Cena' then
        Polje := 'Valuta'+Copy(Polje,5,1)
      else
        Exit;
      if dmSestava.tblSestava[Polje]<>Null then
        begin
          Valuta := dmSestava.NajdiValuto(StrToInt(Copy(Polje,Length(Polje),1)));
          if Valuta < 0 then Exit;
          ValutaStr := dmSestava.tblSestava[Polje];
        end
      else
        Exit;
    end;

  if not BrisanjeDovoljeno then Exit;

  if Prevedi_prm then
    ValutaStr := PrevedenTekst('Brišem valuto ')+ValutaStr+PrevedenTekst(' iz cijenovnika ?')
  else
    ValutaStr := PrevedenTekst('Brišem valuto ')+ValutaStr+PrevedenTekst(' iz cenika ?');

  if Application.MessageBox(PChar(ValutaStr),
                            PChar(PrevedenTekst('Brisanje valute')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    begin
      dmSestava.BrisiValuto(dmSestava.tblSestava['CENIK_AI'],Valuta);
      dmSestava.tblSestava.Refresh;
    end;
end;

procedure TfrmCenikSestava.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (Ord(cbTT_vklj.Checked) <> PrvoTT_vklj) OR
     (Ord(cbWEB.Checked) <> PrvoWEB) then begin
    if dmCenik.tblCenik.State = dsBrowse then
      dmCenik.tblCenik.Edit;

    if (Ord(cbTT_vklj.Checked) <> PrvoTT_vklj) then
      dmCenik.tblCenikTT_VKLJUCENA.AsInteger := Ord(cbTT_vklj.Checked);

    if (Ord(cbWEB.Checked) <> PrvoWEB) then
      dmCenik.tblCenikWEB.AsInteger := Ord(cbWEB.Checked);

    dmCenik.tblCenik.Post;
  end;
end;

end.
