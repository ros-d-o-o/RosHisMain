unit FormAnaliticniRacuni;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ExtCtrls, Mask, ComCtrls, Grids, DBGrids, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAnaliticniRacuni = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    EditObrat: TEdit;
    EditDatumDo: TMaskEdit;
    EditDatumOd: TMaskEdit;
    rgIzbira: TRadioGroup;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Label5: TLabel;
    Label6: TLabel;
    EditSifraOd: TEdit;
    EditSifraDo: TEdit;
    grdRacuni: TDBGrid;
    sqlAR_osn: TFDQuery;
    Panel1: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Label10: TLabel;
    rgOblika: TRadioGroup;
    cbNewPage: TCheckBox;
    Panel3: TPanel;
    procedure EditSifraOdExit(Sender: TObject);
    procedure EditSifraDoExit(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure rgIzbiraExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdRacuniEnter(Sender: TObject);
    procedure grdRacuniTitleClick(Column: TColumn);
    procedure grdRacuniKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    OdRacuna,DoRacuna : LongInt;
    Sort : Integer;
    Niz_like : string;
    procedure PostaviRacune;
    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajAnaliticniRacuni;
  end;

var
  frmAnaliticniRacuni: TfrmAnaliticniRacuni;

implementation

uses
  DataObracun, DataSQL, OdjavaGlob, FormQR_AnaliticniRacuni, AppGlob, 
  Global_params, UnitKonvertSQL, FormStylesRcp;

{$R *.DFM}

procedure TfrmAnaliticniRacuni.ObdelajAnaliticniRacuni;
var
  D : TDateTime;

  procedure InicializirajRacune;
  begin
    with dmObracun do begin
      dmSQL.Query('select MIN(RACUN_ID) as Racun from RACUNI '+
                   'where OBRAT_ID = '+IntToStr(TekociObrat), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('Racun').AsInteger<>0) then
        OdRacuna := dmSQL.SQL.FieldByName('Racun').AsInteger
      else
        OdRacuna := 0;

      dmSQL.Query('select MAX(RACUN_ID) as Racun from RACUNI '+
                   'where OBRAT_ID = '+IntToStr(TekociObrat), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('Racun').AsInteger<>0) then
        DoRacuna := dmSQL.SQL.FieldByName('Racun').AsInteger
      else
        DoRacuna := 0;
    end;
  end;

begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    InicializirajRacune;
    EditSifraOd.Text := IntToStr(OdRacuna);
    EditSifraDo.Text := IntToStr(DoRacuna);

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);
    DatumOd := Int(D);
    DatumDo := Int(D) + Frac(EncodeTime(23,59,59,0));

    EditSifraOd.Enabled := true;
    EditSifraDo.Enabled := true;
    EditDatumOd.Enabled := false;
    EditDatumDo.Enabled := false;

    edtSearch.Text := '';
    Niz_like := '';
    Sort := 0;
    rgIzbira.ItemIndex := 0;
    {ActiveControl := rgIzbira;}
    rgOblika.ItemIndex := 0;
    cbNewPage.Checked := false;


    ShowModal;

    sqlAnalitRacuni.Close;
  end;
end;

procedure TfrmAnaliticniRacuni.EditSifraOdExit(Sender: TObject);
begin
  try
    OdRacuna := StrToInt(EditSifraOd.Text);
    if EditSifraOd.Modified then begin
      {PostaviPregled;}
      EditSifraOd.Modified := false;
    end;
  except
    SplosnaNapaka('Napaèna vrednost!');
    ActiveControl := EditSifraOd;
  end;
end;

procedure TfrmAnaliticniRacuni.EditSifraDoExit(Sender: TObject);
begin
  try
    DoRacuna := StrToInt(EditSifraDo.Text);
    if EditSifraDo.Modified then begin
      {PostaviPregled;}
      EditSifraDo.Modified := false;
    end;
  except
    SplosnaNapaka('Napaèna vrednost!');
    ActiveControl := EditSifraDo;
  end;
end;

procedure TfrmAnaliticniRacuni.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    try
      DatumOd := Int(StrToDate(EditDatumOd.Text));

      PostaviRacune;
      if EditDatumOd.Modified then begin
        {PostaviPregled;}
        EditDatumOd.Modified := false;
      end;
    except
      SplosnaNapaka('Napaèna vrednost!');
      ActiveControl := EditDatumOd;
    end;
  end;
end;

procedure TfrmAnaliticniRacuni.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    try
      DatumDo := Int(StrToDate(EditDatumDo.Text)) +
                 Frac(EncodeTime(23,59,59,0));

      PostaviRacune;
      if EditDatumDo.Modified then begin
        {PostaviPregled;}
        EditDatumDo.Modified := false;
      end;
    except
      SplosnaNapaka('Napaèna vrednost!');
      ActiveControl := EditDatumDo;
    end;
  end;
end;

procedure TfrmAnaliticniRacuni.PostaviRacune;
var
  D_od_str,D_do_str : string;
begin
  with dmObracun do begin
    DateTimeToString(D_od_Str, 'dd.mm.yyyy hh:nn:ss' , DatumOd);
    DateTimeToString(D_do_Str, 'dd.mm.yyyy hh:nn:ss' , DatumDo);


    dmSQL.Query('select MIN(RACUN_ID) as Racun from RACUNI '+
                 'where OBRAT_ID = '+IntToStr(TekociObrat)+
                  ' and DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                  ' and DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo),'dbRecepc');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('Racun').AsInteger<>0) then
      OdRacuna := dmSQL.SQL.FieldByName('Racun').AsInteger
    else
      OdRacuna := 0;

    dmSQL.Query('select MAX(RACUN_ID) as Racun from RACUNI '+
                 'where OBRAT_ID = '+IntToStr(TekociObrat)+
                  ' and DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                  ' and DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo),'dbRecepc');


    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('Racun').AsInteger<>0) then
      DoRacuna := dmSQL.SQL.FieldByName('Racun').AsInteger
    else
      DoRacuna := 0;

    EditSifraOd.Text := IntToStr(OdRacuna);
    EditSifraDo.Text := IntToStr(DoRacuna);
  end;
end;

procedure TfrmAnaliticniRacuni.rgIzbiraExit(Sender: TObject);
begin
  if rgIzbira.ItemIndex = 0 then begin
    EditSifraOd.Enabled := true;
    EditSifraDo.Enabled := true;
    EditDatumOd.Enabled := false;
    EditDatumDo.Enabled := false;
    ActiveControl := EditSifraOd;
  end
  else begin
    EditSifraOd.Enabled := false;
    EditSifraDo.Enabled := false;
    EditDatumOd.Enabled := true;
    EditDatumDo.Enabled := true;
    ActiveControl := EditDatumOd;
    PostaviRacune;
    {PostaviPregled;}
  end;
end;

procedure TfrmAnaliticniRacuni.PostaviPregled;
begin
  with dmObracun do begin
    sqlAnalitRacuni.Close;

    sqlAnalitRacuni.SQL.Text := 'select * from (' + sqlAR_osn.SQL.Text;

    if rgOblika.ItemIndex>0 then
      sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ' AND RACUNI.TIP_PLACILO_ID = '+IntToStr(rgOblika.ItemIndex-1);

    if Niz_like <> '' then
      sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ') R where IMEGOSTA like '''{'%'}+Niz_like+'%'''
    else
      sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ') R ';

    case Sort of
      1 :  sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ' ORDER BY IMEGOSTA,RACUN_ID,DATUM_RACUNA';
      2 :  sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ' ORDER BY STEVILKASOBE,IMEGOSTA,RACUN_ID,DATUM_RACUNA';
      3 :  sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ' ORDER BY NAZIV,IMEGOSTA,RACUN_ID,DATUM_RACUNA';
      4 :  sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ' ORDER BY REZERVACIJA_ID,IMEGOSTA,RACUN_ID,DATUM_RACUNA';
      5 :  sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ' ORDER BY DATUM_RACUNA,IMEGOSTA,RACUN_ID';
      else sqlAnalitRacuni.SQL.Text := sqlAnalitRacuni.SQL.Text + ' ORDER BY RACUN_ID,DATUM_RACUNA';
    end;


    sqlAnalitRacuni.SQL.Text := KonvertSQL.Prevedi_SQL(sqlAnalitRacuni.SQL.Text);

    sqlAnalitRacuni.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlAnalitRacuni.ParamByName('OdRac').AsInteger := OdRacuna;
    sqlAnalitRacuni.ParamByName('DoRac').AsInteger := DoRacuna;
    sqlAnalitRacuni.Open;
  end;
end;

procedure TfrmAnaliticniRacuni.btnTiskajClick(Sender: TObject);
begin
  {if SporociloPotrdi('Izpis poroèila na tiskalnik?') then}
    try
      if frmQR_AnaliticniRacuni = nil then begin
        frmQR_AnaliticniRacuni:=TfrmQR_AnaliticniRacuni.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_AnaliticniRacuni');
        Prevedi_formo(19, frmQR_AnaliticniRacuni);
      end;

      TiskajAnaliticniRacuni;
    finally
      frmQR_AnaliticniRacuni.Free;
      frmQR_AnaliticniRacuni:=Nil;
    end;
end;

procedure TfrmAnaliticniRacuni.grdRacuniEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmAnaliticniRacuni.grdRacuniTitleClick(Column: TColumn);
var
  I : integer;
begin
  if Column.FieldName = 'RACUN_ID' then
    Sort := 0
  else if Column.FieldName = 'IMEGOSTA' then
    Sort := 1
  else if Column.FieldName = 'STEVILKASOBE' then
    Sort := 2
  else if Column.FieldName = 'NAZIV' then
    Sort := 3
  else if Column.FieldName = 'REZERVACIJA_ID' then
    Sort := 4
  else if Column.FieldName = 'DATUM_RACUNA' then
    Sort := 5
  else
    Exit;

  for I:=0 to grdRacuni.Columns.Count-1 do
    grdRacuni.Columns.Items[I].Title.Color := clBtnFace;

  Column.Title.Color := clHighlightText;

  PostaviPregled;
end;

procedure TfrmAnaliticniRacuni.grdRacuniKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

      if Length(Niz) >= 4 then begin
        Niz_like := Niz;
        PostaviPregled;
      end
      else
        Result := dmObracun.sqlAnalitRacuni.Locate('IMEGOSTA',Niz,[loPartialKey]);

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
      if {(cbSearch.ItemIndex = 1) AND} (Niz_like <> '') then begin
        Niz_like := '';
        PostaviPregled;
      end;
      Niz_like := '';

      Key := #0;
    end;
  end;
end;

end.
