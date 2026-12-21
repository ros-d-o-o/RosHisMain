unit FormNapakeSob;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, DB, ComCtrls, Mask, ExtCtrls,
  Wwdbigrd, Wwdbgrid;

type
  TfrmNapakeSob = class(TForm)
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    Panel2: TPanel;
    btnBrisanje: TSpeedButton;
    btnTiskaj: TBitBtn;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditDatumDo: TMaskEdit;
    cbObdobje: TCheckBox;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Label3: TLabel;
    edSoba: TEdit;
    grdNapake: TwwDBGrid;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    rgStatus: TRadioGroup;
    rgObdobje: TRadioGroup;
    cbStatus: TCheckBox;
    Panel1: TPanel;
    Label6: TLabel;
    edNapaka: TEdit;
    edNapakaOpis: TLabel;
    BitBtn1: TBitBtn;
    procedure PostaviPregled(Sender: TObject);
    procedure grdNapakeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdNapakeKeyPress(Sender: TObject; var Key: Char);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure cbObdobjeClick(Sender: TObject);
    procedure edSobaExit(Sender: TObject);
    procedure grdNapakeTitleButtonClick(Sender: TObject;
      AFieldName: String);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure cbStatusClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdNapakeCalcTitleAttributes(Sender: TObject;
      AFieldName: String; AFont: TFont; ABrush: TBrush;
      var ATitleAlignment: TAlignment);
    procedure grdNapakeCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure edNapakaExit(Sender: TObject);
    procedure edNapakaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    Init : boolean;
    Soba, NapakaId : integer;
    OrderBy : string;
    procedure ObdelajZapis;
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
  public
    { Public declarations }
    procedure ObdelajNapakeSob;
  end;

var
  frmNapakeSob: TfrmNapakeSob;

implementation

uses DataBelezke, FormDodajPozabljeni, OdjavaGlob, AppGlob, Global_params,
  FormDodajNapakeSob, FormQR_NapakeSob, FormStylesRcp, UnitListeREC, DataListe,
  AsciiStandard;

{$R *.DFM}

procedure TfrmNapakeSob.ObdelajNapakeSob;
begin
  with dmBelezke do begin
    Init := true;

    btnNovi.Enabled := Glob_Napaka_insert;
    btnNovi.Visible := Glob_Napaka_insert;

    btnBrisanje.Enabled := Glob_Napaka_delete;
    btnBrisanje.Visible := Glob_Napaka_delete;

    EditObrat.Text := NazivObrata(TekociObrat);

    cbStatus.Checked := true;
    cbObdobje.Checked := false;

    rgStatus.Enabled := cbStatus.Checked;
    rgObdobje.Enabled := cbObdobje.Checked;
    EditDatumOd.Enabled := cbObdobje.Checked;
    EditDatumDo.Enabled := cbObdobje.Checked;

    DatumOd := Date;
    DatumDo := Date;

    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    edSoba.Text := '';
    Soba := 0;

    edNapaka.Text := '';
    NapakaId := 0;
    edNapakaOpis.Caption := '';


    edtSearch.Text := '';


    OrderBy := 'PROSTOR_ID';

    Init := false;

    PostaviPregled(Self);

  if not btnCancel.Enabled then
     Show
   else
     ShowModal;

  end;
end;

procedure TfrmNapakeSob.PostaviPregled(Sender: TObject);
begin
  with dmBelezke do begin
    if Init then exit;

    sqlNapakeSob.Close;

    sqlNapakeSob.SQL.Text := 'select OBRAT_ID, PROSTOR_ID, DATUM_VPISA, NAPAKA_ID, OSEBA_ID_VPISA, STATUS,'+
                                    'DATUM_ZAC, OSEBA_ID_ZAC, DATUM_KON, OSEBA_ID_KON, OPOMBA '+
                              ' from PROSTOR_NAPAKA '+
                             ' where OBRAT_ID=:Obr ';

    if cbStatus.Checked then
      sqlNapakeSob.SQL.Text := sqlNapakeSob.SQL.Text + ' and STATUS = '''+IntToStr(rgStatus.ItemIndex)+'''';

    if cbObdobje.Checked then
      case rgObdobje.ItemIndex of
        0 : sqlNapakeSob.SQL.Text := sqlNapakeSob.SQL.Text + ' and DATUM_VPISA>=:OdDat '+
                                                             ' and DATUM_VPISA<=:DoDat ';
        1 : sqlNapakeSob.SQL.Text := sqlNapakeSob.SQL.Text + ' and DATUM_ZAC>=:OdDat '+
                                                             ' and DATUM_ZAC<=:DoDat ';
        2 : sqlNapakeSob.SQL.Text := sqlNapakeSob.SQL.Text + ' and DATUM_KON>=:OdDat '+
                                                             ' and DATUM_KON<=:DoDat ';
      end;

    if Soba<>0 then
      sqlNapakeSob.SQL.Text := sqlNapakeSob.SQL.Text + ' and PROSTOR_ID = '+IntToStr(Soba);
    if NapakaId<>0 then
      sqlNapakeSob.SQL.Text := sqlNapakeSob.SQL.Text + ' and NAPAKA_ID = '+IntToStr(NapakaId);


    sqlNapakeSob.SQL.Text := sqlNapakeSob.SQL.Text + ' order by '+OrderBy;//+',PROSTOR_ID,DATUM_VPISA';

    sqlNapakeSob.paramByName('Obr').AsInteger:=TekociObrat;
    if cbObdobje.Checked then
      case rgObdobje.ItemIndex of
        0 : begin
              sqlNapakeSob.paramByName('OdDat').AsDateTime:=DatumOd;
              sqlNapakeSob.paramByName('DoDat').AsDateTime:=DatumDo+1;
            end;
        else begin
              sqlNapakeSob.paramByName('OdDat').AsDateTime:=DatumOd;
              sqlNapakeSob.paramByName('DoDat').AsDateTime:=DatumDo;
            end;
      end;

    sqlNapakeSob.Open;
  end;
end;

function TfrmNapakeSob.ListaPrazna : boolean;
begin
  with dmBelezke do
    Result := sqlNapakeSob.BOF AND sqlNapakeSob.EOF;
end;

procedure TfrmNapakeSob.ObdelajZapis;
var
  S : integer;
  D : TDateTime;
begin
  with dmBelezke do begin

    if frmDodajNapakeSob.ShowModal = mrOK then begin
      if (sqlNapakeSob['DATUM_KON'] <> null) AND (sqlNapakeSobOSEBA_ID_KON.AsInteger <> 0) then
        sqlNapakeSobSTATUS.AsString := '2'
      else if (sqlNapakeSob['DATUM_ZAC'] <> null) AND (sqlNapakeSobOSEBA_ID_ZAC.AsInteger <> 0) then
        sqlNapakeSobSTATUS.AsString := '1'
      else
        sqlNapakeSobSTATUS.AsString := '0';

      sqlNapakeSob.Post;

      S := sqlNapakeSobPROSTOR_ID.AsInteger;
      D := sqlNapakeSobDATUM_VPISA.AsDateTime;
      PostaviPregled(Self);
      sqlNapakeSob.Locate('PROSTOR_ID;DATUM_VPISA',VarArrayOf([S,D]),[]);
    end
    else
      sqlNapakeSob.Cancel;
  end;
end;

procedure TfrmNapakeSob.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then
    dmBelezke.sqlNapakeSob.Delete;
end;

procedure TfrmNapakeSob.grdNapakeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TfrmNapakeSob.grdNapakeKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }dmBelezke.sqlNapakeSob.Locate('PROSTOR_ID',StrToInt(Niz),[]);
    {else
      Result := dmBelezke.sqlNapakeSob.Locate('NazivNapake',Niz,[loPartialKey]);}
  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmNapakeSob.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel(PotGosti_prm, 'LISTA_NAPAK_SOB', ImeDat) then begin
        SaveToAscii(dmBelezke.sqlNapakeSob,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmBelezke.sqlNapakeSob,PotGosti_prm+'LISTA_NAPAK_SOB.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmNapakeSob.btnBrisanjeClick(Sender: TObject);
begin
  edtSearch.Text := '';
  if (not ListaPrazna) AND (btnBrisanje.Enabled) then
    PobrisiZapis;
end;

procedure TfrmNapakeSob.EditDatumOdExit(Sender: TObject);
begin
  with dmBelezke do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

//  PostaviPregled(Self);
end;

procedure TfrmNapakeSob.cbStatusClick(Sender: TObject);
begin
  rgStatus.Enabled := cbStatus.Checked;

{  if cbStatus.Checked then
    ActiveControl := rgStatus
  else
    PostaviPregled(Self);}
end;

procedure TfrmNapakeSob.cbObdobjeClick(Sender: TObject);
begin
  rgObdobje.Enabled := cbObdobje.Checked;
  EditDatumOd.Enabled := cbObdobje.Checked;
  EditDatumDo.Enabled := cbObdobje.Checked;

{  if cbObdobje.Checked then
    ActiveControl := rgObdobje
  else
    PostaviPregled(Self);}
end;

procedure TfrmNapakeSob.edNapakaExit(Sender: TObject);
begin
  try
    NapakaId := StrToInt(edNapaka.Text);
    edNapakaOpis.Caption := NazivNapake(NapakaId);
//    PostaviPregled(Self);
  except
    edNapaka.Text := '';
    NapakaId := 0;
    edNapakaOpis.Caption := '';
//    PostaviPregled(Self);
  end;
end;

procedure TfrmNapakeSob.edNapakaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif : LongInt;
  Naz : string;
begin
  case key of
    VK_F2 : begin
              Key:=0;
              if ListaNapakSob(Sif,Naz) then begin
                NapakaId := Sif;
                edNapaka.Text := IntToStr(NapakaId);
                edNapakaOpis.Caption := Naz;
              end;
            end;
  end;
end;


procedure TfrmNapakeSob.edSobaExit(Sender: TObject);
begin
  try
    Soba := StrToInt(edSoba.Text);
//    PostaviPregled(Self);
  except
    edSoba.Text := '';
    Soba := 0;
//    PostaviPregled(Self);
  end;
end;

procedure TfrmNapakeSob.grdNapakeTitleButtonClick(Sender: TObject;
  AFieldName: String);
var
  S : integer;
  D : TDateTime;
begin
  if (AFieldName<>'OPOMBA') then begin

    if AFieldName='NazivNapake' then
      OrderBy := 'NAPAKA_ID'
    else if AFieldName='OpisStatus' then
      OrderBy := 'STATUS'
    else if AFieldName='NazivOsebaVpis' then
      OrderBy := 'OSEBA_ID_VPISA'
    else if AFieldName='NazivOsebaZac' then
      OrderBy := 'OSEBA_ID_ZAC'
    else if AFieldName='NazivOsebaKon' then
      OrderBy := 'OSEBA_ID_KON'
    else
      OrderBy := AFieldName;

    S := dmBelezke.sqlNapakeSobPROSTOR_ID.AsInteger;
    D := dmBelezke.sqlNapakeSobDATUM_VPISA.AsDateTime;
    PostaviPregled(Self);
    dmBelezke.sqlNapakeSob.Locate('PROSTOR_ID;DATUM_VPISA',VarArrayOf([S,D]),[]);
  end;
end;

procedure TfrmNapakeSob.grdNapakeCalcTitleAttributes(Sender: TObject;
  AFieldName: String; AFont: TFont; ABrush: TBrush;
  var ATitleAlignment: TAlignment);
begin
  if (AFieldName=OrderBy) OR
     ((AFieldName='NazivNapake') AND (OrderBy='NAPAKA_ID')) OR
     ((AFieldName='OpisStatus') AND (OrderBy='STATUS')) OR
     ((AFieldName='NazivOsebaVpis') AND (OrderBy='OSEBA_ID_VPISA')) OR
     ((AFieldName='NazivOsebaZac')  AND (OrderBy='OSEBA_ID_ZAC')) OR
     ((AFieldName='NazivOsebaKon')  AND (OrderBy='OSEBA_ID_KON')) then
//    AFont.Style := [fsBold]
    ABrush.Color := clWhite
  else
    AFont.Style := [];
end;

procedure TfrmNapakeSob.btnNoviClick(Sender: TObject);
begin
  if btnNovi.Enabled then begin
    dmBelezke.sqlNapakeSob.Insert;
    frmDodajNapakeSob.Operacija := 0;
    ObdelajZapis;
  end;
end;

procedure TfrmNapakeSob.btnSpremembaClick(Sender: TObject);
begin
  if not ListaPrazna then begin
    dmBelezke.sqlNapakeSob.Edit;
    frmDodajNapakeSob.Operacija := 1;
    ObdelajZapis;
  end
  else begin
    dmBelezke.sqlNapakeSob.Insert;
    frmDodajNapakeSob.Operacija := 0;
    ObdelajZapis;
  end;
end;

procedure TfrmNapakeSob.btnTiskajClick(Sender: TObject);
begin
//  if SporociloPotrdi('Izpis seznama na tiskalnik?') then
    try
      if QRNapakeSob = nil then
         QRNapakeSob:=TQRNapakeSob.create(self);
      Prevedi_formo(18, QRNapakeSob);

      TiskajNapakeSob;
    finally
      QRNapakeSob.Free;
      QRNapakeSob:=Nil;
    end;
end;

procedure TfrmNapakeSob.FormShow(Sender: TObject);
begin
    grdNapake.SetFocus;
end;

procedure TfrmNapakeSob.grdNapakeCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if not Highlight then
    if dmBelezke.sqlNapakeSobSTATUS.AsString = '0' then
      AFont.Color := clRed
    else if dmBelezke.sqlNapakeSobSTATUS.AsString = '1' then
      AFont.Color := clBlue;
end;

end.
