unit FormPredcasniOdh;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, 
  Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPredcasniOdh = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdPredcasni: TwwDBGrid;
    dsPredcasni: TwwDataSource;
    sqlPredcasni: TFDQuery;
    sqlPredcasniIME_GOSTA: TStringField;
    sqlPredcasniPROSTOR_ID: TFloatField;
    sqlPredcasniDAT_PRI: TDateTimeField;
    sqlPredcasniDAT_ODH: TDateTimeField;
    sqlPredcasniREZERVACIJA_ID: TFloatField;
    sqlPredcasniSKUPINA: TStringField;
    sqlPredcasniDATUM_ZAC: TDateTimeField;
    sqlPredcasniDATUM_KON: TDateTimeField;
    sqlPredcasniTIP_GOSTA: TStringField;
    sqlPredcasniTIP_PROGRAMA: TStringField;
    sqlPredcasniOPOMBA: TStringField;
    Label3: TLabel;
    EditDatumOd: TMaskEdit;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    sqlPredcasniOpomba_racuna: TStringField;
    sqlPredcasniPRIJAVA_ID: TFloatField;
    sqlPredcasniDATUM_RAC: TDateTimeField;
    sqlPredcasniOPOMBA_R: TStringField;
    sqlPredcasniMSSQL: TFDQuery;
    sqlPredcasniNocitve: TIntegerField;
    pnlSkupaj: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    SkupajGostov: TEdit;
    SkupajNoci: TEdit;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure sqlPredcasniCalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajPredcasneOdhode;
  end;

var
  frmPredcasniOdh: TfrmPredcasniOdh;

implementation

uses
  DataListe, OdjavaGlob, UnitKonvertSQL, DataSQL, Global_params, AppGlob, 
  FormQR_PredcasniOdh, FormStylesRcp;

{$R *.DFM}

procedure TfrmPredcasniOdh.ObdelajPredcasneOdhode;
begin
  with dmListe do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date-1;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    PostaviPregled(Self);

//  if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    sqlPredcasni.Close;
  end;
end;

procedure TfrmPredcasniOdh.PostaviPregled(Sender: TObject);

  procedure DolociSkupneVrednosti;
  var
    SkupGostov,SkupNoci : Integer;
  begin
    with dmListe do begin
      sqlPredcasni.DisableControls;

      SkupGostov := 0;
      SkupNoci := 0;

      sqlPredcasni.First;
      while not sqlPredcasni.Eof do begin

        Inc(SkupGostov);
        SkupNoci := SkupNoci + sqlPredcasniNocitve.AsInteger;

        sqlPredcasni.Next;
      end;
      {sqlPrispeli.First;}
      sqlPredcasni.EnableControls;

      SkupajGostov.Text := IntToStr(SkupGostov);
      SkupajNoci.Text := IntToStr(SkupNoci);
    end;
  end;

begin
  with dmListe do begin
    sqlPredcasni.Close;
    sqlPredcasni.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPredcasni.paramByName('DatumOd').AsDateTime:=DatumOd;
    sqlPredcasni.paramByName('DatumDo').AsDateTime:=DatumDo;
    sqlPredcasni.Open;
  end;

  DolociSkupneVrednosti;

{
select GOST.NAZIV as Ime_gosta, PREMESTITEV.PROSTOR_ID,
       Trunc(PRIJAVA.DAT_PRI) as DAT_PRI, PRIJAVA.DAT_ODH,
       PRIJAVA.REZERVACIJA_ID, PARTNER.NAZIV as Skupina,
       REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON,
       TIP_GOST.NAZIV as Tip_gosta, TIP_PROGRAM.NAZIV as Tip_programa,
       PRIJAVA.OPOMBA, PRIJAVA.PRIJAVA_ID
from PRIJAVA,GOST,PREMESTITEV,PARTNER,TIP_GOST,TIP_PROGRAM,REZERV_DOLOCILA
where PRIJAVA.GOST_ID = GOST.GOST_ID
  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID
  and PREMESTITEV.VRSTA_STORITVE = 3
  and PREMESTITEV.STATUS = 'A'
  and PREMESTITEV.PRIJAVLJEN = 'N'
  and PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+)
  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)
  and PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+)
  and PRIJAVA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID
  and PRIJAVA.POSTAVKA_ID = REZERV_DOLOCILA.DOLOCILO_ID
  and PRIJAVA.DAT_ODH <> REZERV_DOLOCILA.DATUM_KON
  and PRIJAVA.DAT_ODH >= :DatumOd
  and PRIJAVA.DAT_ODH <= :DatumDo
  and PRIJAVA.OBRAT_ID = :Obrat
order by PRIJAVA.DAT_ODH,PREMESTITEV.PROSTOR_ID


select GOST.NAZIV as Ime_gosta, PREMESTITEV.PROSTOR_ID,
       Trunc(PRIJAVA.DAT_PRI) as DAT_PRI, PRIJAVA.DAT_ODH,
       PRIJAVA.REZERVACIJA_ID, PARTNER.NAZIV as Skupina,
       REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON,
       TIP_GOST.NAZIV as Tip_gosta, TIP_PROGRAM.NAZIV as Tip_programa,
       PRIJAVA.OPOMBA, PRIJAVA.PRIJAVA_ID, RACUN.DATUM_RAC, RACUN.OPOMBA as OPOMBA_R
from PRIJAVA,GOST,PREMESTITEV,PARTNER,TIP_GOST,TIP_PROGRAM,REZERV_DOLOCILA, 
     (select RACUNI.PRIJAVA_ID, Trunc(RACUNI.DATUM_RACUNA) as DATUM_RAC, RACUNI.OPOMBA
      from RACUNI 
      where RACUNI.HOTEL_PROST = 0 
        and RACUNI.RACUN_ZAP = 0 
        and RACUNI.STATUS in (1,2)
      union
      select RACUNI.PRIJAVA_ID, Trunc(RACUNI.DATUM_RACUNA) as DATUM_RAC, RACUNI.OPOMBA
      from RACUNI,RACUN_PRIJAVE
      where RACUNI.HOTEL_PROST = 0
        and RACUNI.RACUN_ZAP = 0
        and RACUNI.STATUS in (1,2)
        and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID ) RACUN
where PRIJAVA.GOST_ID = GOST.GOST_ID
  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID
  and PREMESTITEV.VRSTA_STORITVE = 3
  and PREMESTITEV.STATUS = 'A'
  and PREMESTITEV.PRIJAVLJEN = 'N'
  and PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+)
  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)
  and PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+)
  and PRIJAVA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID
  and PRIJAVA.POSTAVKA_ID = REZERV_DOLOCILA.DOLOCILO_ID
  and ( (PRIJAVA.DAT_ODH <> REZERV_DOLOCILA.DATUM_KON) OR
        (PRIJAVA.DAT_ODH = REZERV_DOLOCILA.DATUM_KON AND PRIJAVA.DAT_ODH <> RACUN.DATUM_RAC) )
  and RACUN.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID 
  and PRIJAVA.DAT_ODH >= :DatumOd
  and PRIJAVA.DAT_ODH <= :DatumDo
  and PRIJAVA.OBRAT_ID = :Obrat
order by PRIJAVA.DAT_ODH,PREMESTITEV.PROSTOR_ID

}
end;

procedure TfrmPredcasniOdh.btnTiskajClick(Sender: TObject);
begin
    try
      if QRPredcasniOdh = nil then begin
        QRPredcasniOdh:=TQRPredcasniOdh.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPredcasniOdh');
        Prevedi_formo(16, QRPredcasniOdh);
      end;

      TiskajPredcasneOdhode;
    finally
      QRPredcasniOdh.Free;
      QRPredcasniOdh:=Nil;
    end;
end;

procedure TfrmPredcasniOdh.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));

    {PostaviPregled(Self);}
  end;
end;

procedure TfrmPredcasniOdh.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));

    {PostaviPregled(Self);}
  end;
end;

procedure TfrmPredcasniOdh.sqlPredcasniCalcFields(DataSet: TDataSet);
begin
  try
   { dmSQL.Query('select RACUNI.OPOMBA '+
                'from RACUNI '+
                'where RACUNI.HOTEL_PROST = 0 '+
                 ' and RACUNI.STATUS in (1,2) '+
                 ' and RACUNI.OPOMBA is not null '+
                 ' and RACUNI.PRIJAVA_ID = '+IntToStr(sqlPredcasniPRIJAVA_ID.AsInteger)+
                ' union '+
                'select RACUNI.OPOMBA '+
                'from RACUNI,RACUN_PRIJAVE '+
                'where RACUNI.HOTEL_PROST = 0 '+
                 ' and RACUNI.STATUS in (1,2) '+
                 ' and RACUNI.OPOMBA is not null '+
                 ' and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID '+
                 ' and RACUN_PRIJAVE.PRIJAVA_ID = '+IntToStr(sqlPredcasniPRIJAVA_ID.AsInteger), 'dbRecepc');

    if not dmSQL.Prazno then
      sqlPredcasniOpomba_racuna.AsString := dmSQL.SQL.FieldByName('OPOMBA').AsString
    else
      sqlPredcasniOpomba_racuna.AsString := sqlPredcasniOPOMBA.AsString; }

    if sqlPredcasniOPOMBA_R.AsString<>'' then
      sqlPredcasniOpomba_racuna.AsString := sqlPredcasniOPOMBA_R.AsString
    else
      sqlPredcasniOpomba_racuna.AsString := sqlPredcasniOPOMBA.AsString;


    if sqlPredcasniDAT_ODH.AsDateTime = sqlPredcasniDATUM_KON.AsDateTime then
      sqlPredcasniNocitve.AsInteger := Trunc(sqlPredcasniDAT_ODH.AsDateTime - sqlPredcasniDATUM_RAC.AsDateTime)
    else
      sqlPredcasniNocitve.AsInteger := Trunc(sqlPredcasniDATUM_KON.AsDateTime - sqlPredcasniDAT_ODH.AsDateTime);

  except
  end;
end;

procedure TfrmPredcasniOdh.FormCreate(Sender: TObject);
begin
  if MsSQL then
    sqlPredcasni.SQL.Text := sqlPredcasniMSSQL.SQL.Text;
end;

procedure TfrmPredcasniOdh.FormShow(Sender: TObject);
begin
   EditDatumOd.setfocus;

end;

end.
