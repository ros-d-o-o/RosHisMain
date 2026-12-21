unit FormStatistika;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, MipsComp, Grids, StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmStatistika = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EditObrat: TEdit;
    EditDatumDo: TMaskEdit;
    EditDatumOd: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    ScrollBox: TScrollBox;
    //sgrdStatist: TAlignedStringGrid;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SQL_Statistika: TFDQuery;
    SkupajPrij: TMaskEdit;
    SkupajNoci: TMaskEdit;
    ProcP: TMaskEdit;
    ProcN: TMaskEdit;
    PovpDni: TMaskEdit;
    BitBtn1: TBitBtn;
    cbVsiObrati: TCheckBox;
    sgrdStatist: TStringGrid;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure sgrdStatistEnter(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure sgrdStatistGetAlignment(Sender: TObject; Col, Row: Integer;
      State: TGridDrawState; var Alignment: TAlignment);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
  private
    { Private declarations }
    ID_oper : Integer;
    SkupPrij,SkupNoci : LongInt;
    OdObrata,DoObrata : LongInt;
  public
    { Public declarations }
    procedure ObdelajStatistiko(ID : Integer);
  end;

var
  frmStatistika: TfrmStatistika;

implementation

uses
  DataObracun, FormQR_Statistika, Global_params, UnitKonvertSQL, AsciiStandard, 
  OdjavaGlob, UnitPrevod, AppGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmStatistika.ObdelajStatistiko(ID : Integer);
var
  D : TDateTime;
begin
  with dmObracun do begin
    ID_oper := ID;

    if (ID_oper = 1) then Panel4.Caption := 'Statistika obrata - stanje po državah'
    else if (ID_oper = 2) then Panel4.Caption := 'Statistika obrata - stanje po kategorijah';

    EditObrat.Text := NazivObrata(TekociObrat);
    if VecObratov_prm then begin
      cbVsiObrati.Visible := true;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end;

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    ActiveControl := EditDatumOd;

    FormActivate(Self);

    {PostaviPregled(Self);}

    ShowModal;

    SQL_Statistika.Close;

  end;
end;

procedure TfrmStatistika.PostaviPregled(Sender: TObject);
var
  Row : Integer;

  procedure DolociSkupajVrednosti;
  begin
    with dmObracun do begin
      SkupPrij := 0;
      SkupNoci := 0;

      SQL_Statistika.First;
      while not SQL_Statistika.Eof do begin

        SkupPrij := SkupPrij + SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger;
        SkupNoci := SkupNoci + SQL_Statistika.FieldByName('STEV_NOCITEV').AsInteger;

        SQL_Statistika.Next;
      end;
    end;
  end;

  procedure DolociStatistiko;
  var
    Proc_P,Proc_N,Povp_dni : double;
  begin
    with dmObracun do begin
      SQL_Statistika.First;
      while not SQL_Statistika.Eof do begin

        Inc(Row);
        sgrdStatist.RowCount := Row + 1;

        if SkupPrij <> 0 then
          Proc_P := SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger * 100 / SkupPrij
        else
          Proc_P := 0;

        if SkupNoci <> 0 then
          Proc_N := SQL_Statistika.FieldByName('STEV_NOCITEV').AsInteger * 100 / SkupNoci
        else
          Proc_N := 0;

        if SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger <> 0 then
          Povp_dni := SQL_Statistika.FieldByName('STEV_NOCITEV').AsInteger /
                      SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger
        else
          Povp_dni := 0;


        if ID_oper = 1 then begin
          sgrdStatist.Cells[1,Row] := SQL_Statistika.FieldByName('DRZAVA_ID').AsString;
          sgrdStatist.Cells[2,Row] := SQL_Statistika.FieldByName('OZNAKA').AsString;
          sgrdStatist.Cells[3,Row] := SQL_Statistika.FieldByName('NAZIV').AsString;
          sgrdStatist.Cells[4,Row] := IntToStr(SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger);
          sgrdStatist.Cells[5,Row] := FormatFloat('###,###,##0.00',Proc_P);
          sgrdStatist.Cells[6,Row] := IntToStr(SQL_Statistika.FieldByName('STEV_NOCITEV').AsInteger);
          sgrdStatist.Cells[7,Row] := FormatFloat('###,###,##0.00',Proc_N);
          sgrdStatist.Cells[8,Row] := FormatFloat('###,###,##0.00',Povp_dni);
        end
        else begin
          sgrdStatist.Cells[1,Row] := NazivKategorije(SQL_Statistika.FieldByName('KATEGORIJA_ID').AsInteger);
          sgrdStatist.Cells[2,Row] := SQL_Statistika.FieldByName('DRZAVA_ID').AsString;
          sgrdStatist.Cells[3,Row] := SQL_Statistika.FieldByName('OZNAKA').AsString;
          sgrdStatist.Cells[4,Row] := SQL_Statistika.FieldByName('NAZIV').AsString;
          sgrdStatist.Cells[5,Row] := IntToStr(SQL_Statistika.FieldByName('STEV_PRIJAV').AsInteger);
          sgrdStatist.Cells[6,Row] := FormatFloat('###,###,##0.00',Proc_P);
          sgrdStatist.Cells[7,Row] := IntToStr(SQL_Statistika.FieldByName('STEV_NOCITEV').AsInteger);
          sgrdStatist.Cells[8,Row] := FormatFloat('###,###,##0.00',Proc_N);
          sgrdStatist.Cells[9,Row] := FormatFloat('###,###,##0.00',Povp_dni);
        end;

        SQL_Statistika.Next;
      end;
    end;
  end;

begin
  with dmObracun do begin
    SkupPrij := 0; SkupNoci := 0;
    Row := 0;
    sgrdStatist.RowCount := 2;
    sgrdStatist.Cells[1,1] := '';
    sgrdStatist.Cells[2,1] := '';
    sgrdStatist.Cells[3,1] := '';
    sgrdStatist.Cells[4,1] := '';
    sgrdStatist.Cells[5,1] := '';
    sgrdStatist.Cells[6,1] := '';
    sgrdStatist.Cells[7,1] := '';
    sgrdStatist.Cells[8,1] := '';
    sgrdStatist.Cells[9,1] := '';
    SkupajPrij.Text := '';
    SkupajNoci.Text := '';
    ProcP.Text := '';
    ProcN.Text := '';
    PovpDni.Text := '';

    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;


    SQL_Statistika.Close;
    SQL_Statistika.SQL.Clear;
// Igor 05.02.2013 >> ok
    if MsSql then begin
      if ID_oper = 1 then
        SQL_Statistika.SQL.Add(KonvertSQL.Prevedi_SQL(
                               'SELECT DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,' +
                                      'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav,' +
                                      'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, ' +
                                      'round(decode(SUM(SINT_GOSTI.STEV_PRIJAV),0,0,SUM(SINT_GOSTI.STEV_NOCITEV)/SUM(SINT_GOSTI.STEV_PRIJAV)),2) as Povp_D '+
                               'FROM SINT_GOSTI, DRZAVA ' +
                               'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
                                ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
                                ' AND SINT_GOSTI.DATUM>=To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                ' AND SINT_GOSTI.DATUM<=To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                ' AND SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+) ' +
                               'GROUP BY DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV ' +
                               'ORDER BY DRZAVA.DRZAVA_ID'))
      else
        SQL_Statistika.SQL.Add(KonvertSQL.Prevedi_SQL(
                               'SELECT DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,' +
                                      'SINT_GOSTI.KATEGORIJA_ID,' +
                                      'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav,' +
                                      'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, ' +
                                      'round(decode(SUM(SINT_GOSTI.STEV_PRIJAV),0,0,SUM(SINT_GOSTI.STEV_NOCITEV)/SUM(SINT_GOSTI.STEV_PRIJAV)),2) as Povp_D '+
                               'FROM SINT_GOSTI, DRZAVA ' +
                               'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
                                ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
                                ' AND SINT_GOSTI.DATUM>=To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                ' AND SINT_GOSTI.DATUM<=To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                ' AND SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+) ' +
                               'GROUP BY DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,' +
                                        'SINT_GOSTI.KATEGORIJA_ID ' +
                               'ORDER BY SINT_GOSTI.KATEGORIJA_ID,DRZAVA.DRZAVA_ID'));
    end

    else begin
      if ID_oper = 1 then
        SQL_Statistika.SQL.Add(KonvertSQL.Prevedi_SQL(
                               'SELECT DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,' +
                                      'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav,' +
                                      'round(decode(S.Stev_prijav,0,0,SUM(SINT_GOSTI.STEV_PRIJAV) * 100 / S.Stev_prijav), 2) as Procent_P, '+
                                      'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, ' +
                                      'round(decode(S.Stev_nocitev,0,0,SUM(SINT_GOSTI.STEV_NOCITEV) * 100 / S.Stev_nocitev), 2) as Procent_N, '+
                                      'round(decode(SUM(SINT_GOSTI.STEV_PRIJAV),0,0,SUM(SINT_GOSTI.STEV_NOCITEV)/SUM(SINT_GOSTI.STEV_PRIJAV)),2) as Povp_dni '+
                               'FROM SINT_GOSTI, DRZAVA, ' +
                                   '(SELECT SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, ' +
                                   '        SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev ' +
                                   'FROM SINT_GOSTI ' +
                                   'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
                                    ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
                                    ' AND SINT_GOSTI.DATUM>=To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                    ' AND SINT_GOSTI.DATUM<=To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                   ') S ' +
                               'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
                                ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
                                ' AND SINT_GOSTI.DATUM>=To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                ' AND SINT_GOSTI.DATUM<=To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                ' AND SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+) ' +
                               'GROUP BY DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV, ' +
                                        'S.Stev_prijav,S.Stev_nocitev '+
                               'ORDER BY DRZAVA.DRZAVA_ID'))
      else
        SQL_Statistika.SQL.Add(KonvertSQL.Prevedi_SQL(
                               'SELECT DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,' +
                                      'SINT_GOSTI.KATEGORIJA_ID,' +
                                      'SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav,' +
                                      'round(decode(S.Stev_prijav,0,0,SUM(SINT_GOSTI.STEV_PRIJAV) * 100 / S.Stev_prijav), 2) as Procent_P, '+
                                      'SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev, ' +
                                      'round(decode(S.Stev_nocitev,0,0,SUM(SINT_GOSTI.STEV_NOCITEV) * 100 / S.Stev_nocitev), 2) as Procent_N, '+
                                      'round(decode(SUM(SINT_GOSTI.STEV_PRIJAV),0,0,SUM(SINT_GOSTI.STEV_NOCITEV)/SUM(SINT_GOSTI.STEV_PRIJAV)),2) as Povp_dni '+
                               'FROM SINT_GOSTI, DRZAVA, ' +
                                   '(SELECT SINT_GOSTI.KATEGORIJA_ID, ' +
                                   '       SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav, ' +
                                   '       SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev ' +
                                   'FROM SINT_GOSTI ' +
                                   'WHERE SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
                                    ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
                                    ' AND SINT_GOSTI.DATUM>=To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                    ' AND SINT_GOSTI.DATUM<=To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                   'GROUP BY SINT_GOSTI.KATEGORIJA_ID ' +
                                   ') S ' +
                               'WHERE SINT_GOSTI.KATEGORIJA_ID = S.KATEGORIJA_ID(+) '+
                                ' AND SINT_GOSTI.OBRAT_ID>=' + IntToStr(OdObrata)+
                                ' AND SINT_GOSTI.OBRAT_ID<=' + IntToStr(DoObrata)+
                                ' AND SINT_GOSTI.DATUM>=To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                ' AND SINT_GOSTI.DATUM<=To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')'+
                                ' AND SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+) ' +
                               'GROUP BY DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,' +
                                        'SINT_GOSTI.KATEGORIJA_ID, ' +
                                        'S.Stev_prijav,S.Stev_nocitev '+
                               'ORDER BY SINT_GOSTI.KATEGORIJA_ID,DRZAVA.DRZAVA_ID'));
    end;
// Igor 05.02.2013 <<

    {SQL_Statistika.ParamByName('OBRAT').AsInteger := TekociObrat;
    SQL_Statistika.ParamByName('OdDatum').AsDateTime := DatumOd;
    SQL_Statistika.ParamByName('DoDatum').AsDateTime:= DatumDo;}

    SQL_Statistika.Prepare;
    SQL_Statistika.Open;

    DolociSkupajVrednosti;

    DolociStatistiko;


    SkupajPrij.Text := IntToStr(SkupPrij);
    SkupajNoci.Text := IntToStr(SkupNoci);
    ProcP.Text := FormatFloat('###,###,##0.00',100);
    ProcN.Text := FormatFloat('###,###,##0.00',100);

    if SkupPrij<>0 then
      PovpDni.Text := FormatFloat('###,###,##0.00', SkupNoci / SkupPrij)
    else
      PovpDni.Text := FormatFloat('###,###,##0.00',0);

  end;
end;

procedure TfrmStatistika.EditDatumExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmStatistika.sgrdStatistEnter(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  btnTiskaj.Enabled := true;
  PostaviPregled(Self);
end;

procedure TfrmStatistika.FormActivate(Sender: TObject);
var
  Left,Width : Integer;
begin
  if ID_oper = 1 then begin
    sgrdStatist.ColCount := 9;
    sgrdStatist.ColWidths[0] := 10;
    sgrdStatist.ColWidths[1] := 70;
    sgrdStatist.ColWidths[2] := 70;
    sgrdStatist.ColWidths[3] := 210;
    sgrdStatist.ColWidths[4] := 75;
    sgrdStatist.ColWidths[5] := 75;
    sgrdStatist.ColWidths[6] := 75;
    sgrdStatist.ColWidths[7] := 75;
    sgrdStatist.ColWidths[8] := 75;
    sgrdStatist.Cells[1,0] := PrevedenTekst('Država');
    sgrdStatist.Cells[2,0] := PrevedenTekst('Oznaka');
    sgrdStatist.Cells[3,0] := PrevedenTekst('Naziv države');
    sgrdStatist.Cells[4,0] := PrevedenTekst('Prijave');
    sgrdStatist.Cells[5,0] := PrevedenTekst('Procent');
    sgrdStatist.Cells[6,0] := PrevedenTekst('Noèitve');
    sgrdStatist.Cells[7,0] := PrevedenTekst('Procent');
    sgrdStatist.Cells[8,0] := PrevedenTekst('Povp. dni');

    Left := 370;
    Width := 75;

  end
  else begin
    sgrdStatist.ColCount := 10;
    sgrdStatist.ColWidths[0] := 10;
    sgrdStatist.ColWidths[1] := 90;
    sgrdStatist.ColWidths[2] := 60;
    sgrdStatist.ColWidths[3] := 60;
    sgrdStatist.ColWidths[4] := 210;
    sgrdStatist.ColWidths[5] := 65;
    sgrdStatist.ColWidths[6] := 65;
    sgrdStatist.ColWidths[7] := 65;
    sgrdStatist.ColWidths[8] := 65;
    sgrdStatist.ColWidths[9] := 65;
    sgrdStatist.Cells[1,0] := PrevedenTekst('Kategorija');
    sgrdStatist.Cells[2,0] := PrevedenTekst('Država');
    sgrdStatist.Cells[3,0] := PrevedenTekst('Oznaka');
    sgrdStatist.Cells[4,0] := PrevedenTekst('Naziv države');
    sgrdStatist.Cells[5,0] := PrevedenTekst('Prijave');
    sgrdStatist.Cells[6,0] := PrevedenTekst('Procent');
    sgrdStatist.Cells[7,0] := PrevedenTekst('Noèitve');
    sgrdStatist.Cells[8,0] := PrevedenTekst('Procent');
    sgrdStatist.Cells[9,0] := PrevedenTekst('Povp. dni');

    Left := 441;
    Width := 65;

  end;

  SkupajPrij.Width := Width - 3;
  ProcP.Width      := Width - 3;
  SkupajNoci.Width := Width - 3;
  ProcN.Width      := Width - 3;
  PovpDni.Width    := Width - 3;

  SkupajPrij.Left := Left;
  ProcP.Left      := Left + ((Width+1)*1);
  SkupajNoci.Left := Left + ((Width+1)*2);
  ProcN.Left      := Left + ((Width+1)*3);
  PovpDni.Left    := Left + ((Width+1)*4);


  sgrdStatist.RowCount := 2;
  sgrdStatist.Cells[1,1] := '';
  sgrdStatist.Cells[2,1] := '';
  sgrdStatist.Cells[3,1] := '';
  sgrdStatist.Cells[4,1] := '';
  sgrdStatist.Cells[5,1] := '';
  sgrdStatist.Cells[6,1] := '';
  sgrdStatist.Cells[7,1] := '';
  sgrdStatist.Cells[8,1] := '';
  sgrdStatist.Cells[9,1] := '';


  SkupajPrij.Text := '';
  SkupajNoci.Text := '';
  ProcP.Text := '';
  ProcN.Text := '';
  PovpDni.Text := '';
  btnTiskaj.Enabled := false;
end;

procedure TfrmStatistika.btnTiskajClick(Sender: TObject);
begin
  try
    if QRStatistika = nil then begin
      QRStatistika:=TQRStatistika.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRStatistika');
      Prevedi_formo(19, QRStatistika);
    end;

    TiskajStatistiko(ID_oper, SkupPrij,SkupNoci);
  finally
    QRStatistika.Free;
    QRStatistika:=Nil;
  end;
end;

procedure TfrmStatistika.sgrdStatistGetAlignment(Sender: TObject; Col,
  Row: Integer; State: TGridDrawState; var Alignment: TAlignment);
begin
  if (Row > 0) AND (((ID_oper = 1) AND (Col >= 4)) OR
                    ((ID_oper = 2) AND (Col >= 5))) then
    Alignment := taRightJustify
  else
    Alignment := taLeftJustify;
end;

procedure TfrmStatistika.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'STATISTIKA_DRZAVA', ImeDat) then begin
        SaveToAscii(SQL_Statistika,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(SQL_Statistika,PotGosti_prm+'STATISTIKA_DRZAVA.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmStatistika.cbVsiObratiClick(Sender: TObject);
begin
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
  ActiveControl := sgrdStatist;
end;

end.
