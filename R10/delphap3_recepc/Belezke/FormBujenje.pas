unit FormBujenje;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Mask, StdCtrls, Grids, DBGrids, ComCtrls, ExtCtrls, Buttons, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmBujenje = class(TForm)
    pnlGlava: TPanel;
    StatusBar1: TStatusBar;
    grdBujenje: TDBGrid;
    Label2: TLabel;
    EditObrat: TEdit;
    Label3: TLabel;
    EditDatumOd: TMaskEdit;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnStorno: TSpeedButton;
    btnCentrala: TSpeedButton;
    sqlPrijave_v_skupini: TFDQuery;
    sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField;
    sqlPrijave_v_skupiniPROSTOR_ID: TFloatField;
    btnRefresh: TSpeedButton;
    Panel1: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure grdBujenjeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnStornoClick(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnCentralaClick(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    TekocaSoba : Integer;
    procedure ObdelajZapis;
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
    procedure PrekontrolirajDatumePrikaza;
  public
    { Public declarations }
    procedure ObdelajBujenje(S : integer);
  end;

var
  frmBujenje: TfrmBujenje;

implementation

uses
  DataBelezke, FormDodajBujenje, OdjavaGlob, FormQR_ListaBujenja, Global_params, 
  DataSQL, UnitPrevod, DataAutoincBuj, DataCheckPTT, FormStylesRcp;

{$R *.DFM}

procedure TfrmBujenje.ObdelajBujenje(S : integer);
var
  Hour, Min, Sec, MSec: Word;
begin
  with dmBelezke do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    TekocaSoba := S;

    DatumOd := Date;
    DecodeTime(Now, Hour, Min, Sec, MSec);
    if Hour>7 then
      DatumDo := Date+1
    else
      DatumDo := Date;

    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

//    EditDatumOd.SetFocus;


    PostaviPregled(Self);

  if not btnCancel.Enabled then
     Show
   else
     ShowModal;

  end;
end;

procedure TfrmBujenje.PostaviPregled(Sender: TObject);
begin
  with dmBelezke do begin
    sqlBujenje.Close;
    sqlBujenje.paramByName('Obr').AsInteger:=TekociObrat;
    sqlBujenje.paramByName('OdDat').AsDateTime:=DatumOd;
    sqlBujenje.paramByName('DoDat').AsDateTime:=DatumDo+1;
    sqlBujenje.Open;
  end;
end;

procedure TfrmBujenje.EditDatumExit(Sender: TObject);
begin
  with dmBelezke do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled(Self);
end;

function TfrmBujenje.ListaPrazna : boolean;
begin
  with dmBelezke do
    Result := sqlBujenje.BOF AND sqlBujenje.EOF;
end;

procedure TfrmBujenje.PrekontrolirajDatumePrikaza;
begin
  with dmBelezke do begin
    if Int(sqlBujenjeDATUM_URA.AsDateTime) < DatumOd then begin
      DatumOd := Int(sqlBujenjeDATUM_URA.AsDateTime);
      EditDatumOd.Text := DateToStr(DatumOd);
    end;
    if Int(sqlBujenjeDATUM_URA.AsDateTime) > DatumDo then begin
      DatumDo := Int(sqlBujenjeDATUM_URA.AsDateTime);
      EditDatumDo.Text := DateToStr(DatumDo);
    end;
  end;
end;

procedure TfrmBujenje.ObdelajZapis;
var
  Bujenje_ai : LongInt;

  procedure PreveriSkupino;
  var
    Tekst : string;
    NovoBujenje_ai : LongInt;
    ObratID,SkupinaID,RezervacID : integer;
  begin
    dmSQL.Query('select OBRAT_ID,SKUPINA_ID,REZERVACIJA_ID from PRIJAVA '+
                ' where PRIJAVA_ID='+IntToStr(dmBelezke.sqlBujenjePRIJAVA_ID.AsInteger), 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger <> 0) then begin
      if Prevedi_prm then
        Tekst := 'Gost je èlan grupe! Obrada èitave grupe?'
      else
        Tekst := 'Gost je èlan skupine! Obdelava cele skupine?';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

        ObratID := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
        SkupinaID := dmSQL.SQL.FieldByName('SKUPINA_ID').AsInteger;
        RezervacID := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;

        sqlPrijave_v_skupini.Close;
        sqlPrijave_v_skupini.paramByName('Obrat').AsInteger:=ObratID;
        sqlPrijave_v_skupini.paramByName('Skup').AsInteger:=SkupinaID;
        sqlPrijave_v_skupini.paramByName('Rez').AsInteger:=RezervacID;
        sqlPrijave_v_skupini.Open;

        while not sqlPrijave_v_skupini.EOF do begin
          if sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger <> dmBelezke.sqlBujenjePRIJAVA_ID.AsInteger then begin

            NovoBujenje_ai := dmAIBujenje.NovaSifra('BUJENJE_AI');
            dmSQL.Exec('insert into BUJENJE '+
                                  '(BUJENJE_AI, OBRAT_ID, PRIJAVA_ID, PROSTOR_ID, DATUM_URA, OSEBA_ID, STATUS, PRENOS, DATUM_UPDATE)'+
                       '(select ' + IntToStr(NovoBujenje_ai)+', '+
                                   'OBRAT_ID, '+
                                   IntToStr(sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger)+', '+
                                   IntToStr(sqlPrijave_v_skupiniPROSTOR_ID.AsInteger)+', '+
                                   'DATUM_URA, OSEBA_ID, STATUS, PRENOS, DATUM_UPDATE '+
                              ' from BUJENJE where BUJENJE_AI = '+IntToStr(Bujenje_ai)+')', 'dbRecepc');

            dmSQL.Query('select * from BUJENJE '+
                        ' where BUJENJE_AI='+IntToStr(NovoBujenje_ai), 'dbRecepc');

            if (not dmSQL.Prazno) AND
               (dmSQL.SQL.FieldByName('PRENOS').AsString = 'D') AND (dmSQL.SQL.FieldByName('STATUS').AsString <> 'S') AND
               (dmSQL.SQL.FieldByName('DATUM_URA').AsDateTime>Now) then
              dmCheckPTT.PostaviBujenje(dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger,dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger,dmSQL.SQL.FieldByName('DATUM_URA').AsDateTime);


          end;

          sqlPrijave_v_skupini.Next;
        end;
      end;
    end;
  end;

begin
  with dmBelezke do begin
    Bujenje_ai := sqlBujenjeBUJENJE_AI.AsInteger;

    if frmDodajBujenje.ShowModal = mrOK then begin
      sqlBujenje.Post;

      if frmDodajBujenje.Operacija = 0 then
        PreveriSkupino;

      PrekontrolirajDatumePrikaza;
      PostaviPregled(Self);
      sqlBujenje.Locate('BUJENJE_AI',Bujenje_ai,[]);
    end
    else
      sqlBujenje.Cancel;
  end;
end;

procedure TfrmBujenje.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then
    dmBelezke.sqlBujenje.Delete;
end;

procedure TfrmBujenje.grdBujenjeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  Close;
                end;
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Self);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnNoviClick(Self);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnSpremembaClick(Self);
                end;
  end;
end;

procedure TfrmBujenje.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if ActiveControl = grdBujenje then Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmBujenje.btnStornoClick(Sender: TObject);
begin
  with dmBelezke do
    if (not ListaPrazna) AND (sqlBujenjeSTATUS.AsString <> 'S') then
      if SporociloPotrdi('Potrdi storniranje vrstice!') then begin
        sqlBujenje.Edit;
        sqlBujenjeSTATUS.AsString := 'S';
        sqlBujenje.Post;
      end;
end;

procedure TfrmBujenje.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis seznama na tiskalnik?') then
    try
      if QR_ListaBujenja = nil then
         QR_ListaBujenja:=TQR_ListaBujenja.create(self);
      Prevedi_formo(18, QR_ListaBujenja);

      TiskajListoBujenja;
    finally
      QR_ListaBujenja.Free;
      QR_ListaBujenja:=Nil;
    end;
end;

procedure TfrmBujenje.btnCentralaClick(Sender: TObject);
var
  Prenos : string;
begin
  with dmBelezke do
    if (not ListaPrazna) AND (sqlBujenjeSTATUS.AsString <> 'S') then begin
      frmDodajBujenje.KontrolaPrenosa(Prenos);
      if sqlBujenjePRENOS.AsString <> Prenos then
        if SporociloPotrdi('Potrdi spremembo statusa prenosa podtkov o bujenju telefonski centrali!') then begin
          sqlBujenje.Edit;
          sqlBujenjePRENOS.AsString := Prenos;
          sqlBujenje.Post;
        end;
    end;
end;

procedure TfrmBujenje.btnNoviClick(Sender: TObject);
begin
  dmBelezke.sqlBujenje.Insert;
  if TekocaSoba<>0 then
    dmBelezke.sqlBujenje['PROSTOR_ID'] := TekocaSoba;
  frmDodajBujenje.Operacija := 0;
  ObdelajZapis;
end;

procedure TfrmBujenje.btnRefreshClick(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmBujenje.btnSpremembaClick(Sender: TObject);
begin
  if not ListaPrazna then begin
    if dmBelezke.sqlBujenjeSTATUS.AsString <> 'S' then begin
      dmBelezke.sqlBujenje.Edit;
      frmDodajBujenje.Operacija := 1;
      ObdelajZapis;
    end;
  end
  else begin
    dmBelezke.sqlBujenje.Insert;
    if TekocaSoba<>0 then
      dmBelezke.sqlBujenje['PROSTOR_ID'] := TekocaSoba;
    frmDodajBujenje.Operacija := 0;
    ObdelajZapis;
  end;
end;

procedure TfrmBujenje.btnBrisanjeClick(Sender: TObject);
begin
  if not ListaPrazna then
    PobrisiZapis;
end;

procedure TfrmBujenje.FormShow(Sender: TObject);
begin
    EditDatumOd.SetFocus;
end;

end.
