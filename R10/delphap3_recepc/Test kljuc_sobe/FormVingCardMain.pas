unit FormVingCardMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls;

type
  TfrmKartPrijMain = class(TForm)
    ScrollBox1: TScrollBox;
    Panel1: TPanel;
    btnNovi_S: TButton;
    btnNovi_G: TButton;
    Label1: TLabel;
    ScrollBox2: TScrollBox;
    btnPremest_S: TButton;
    btnPremest_G: TButton;
    Label2: TLabel;
    ScrollBox3: TScrollBox;
    btnNewKart_S: TButton;
    btnNewKart_G: TButton;
    Label3: TLabel;
    ScrollBox4: TScrollBox;
    StatusBar1: TStatusBar;
    btnCitaj: TButton;
    Label4: TLabel;
    ScrollBox5: TScrollBox;
    Label5: TLabel;
    btnKljuc: TButton;
    ScrollBox6: TScrollBox;
    Label6: TLabel;
    btnPredpriprava: TButton;
    procedure btnNovi_SClick(Sender: TObject);
    procedure btnNovi_GClick(Sender: TObject);
    procedure btnCitajClick(Sender: TObject);
    procedure btnPremest_SClick(Sender: TObject);
    procedure btnPremest_GClick(Sender: TObject);
    procedure btnNewKart_SClick(Sender: TObject);
    procedure btnNewKart_GClick(Sender: TObject);
    procedure btnKljucClick(Sender: TObject);
    procedure btnPredpripravaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmKartPrijMain: TfrmKartPrijMain;

implementation

uses FormKartPrij, DataKartPrij, DataSQL, Global_params, FormVingPremesti,
  FormPripravaKartPrij;

{$R *.DFM}

procedure TfrmKartPrijMain.btnPredpripravaClick(Sender: TObject);
begin
  frmPripravaKartPrij.ObdelajPredpripravoPrijave;
end;

procedure TfrmKartPrijMain.btnNovi_SClick(Sender: TObject);
var
  Prijava_id,Obrat_id,StCard : LongInt;
begin
  IzbiraPrijavePrekoSobe(Prijava_id,Obrat_id);

  try
    dmSQL.Query('select * from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava_id),'DBRECEPC');
    if not dmSQL.Prazno then begin

      try
        StCard := dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger
      except
        StCard := 0;
      end;

      ObdelajVingCard(1{2},false,
                      dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger,0,
                      dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                      dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
                      dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime,
                      dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime,
                      StCard);
    end;
  except
  end;
end;

procedure TfrmKartPrijMain.btnNovi_GClick(Sender: TObject);
var
  Prijava_id,Obrat_id,StCard : LongInt;
begin
  IzbiraPrijavePrekoGosta(Prijava_id,Obrat_id);

  try
    dmSQL.Query('select * from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava_id),'DBRECEPC');
    if not dmSQL.Prazno then begin

      try
        StCard := dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger
      except
        StCard := 0;
      end;

      ObdelajVingCard(1{2},false,
                      dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger,0,
                      dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                      dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
                      dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime,
                      dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime,
                      StCard);
    end;
  except
  end;
end;

procedure TfrmKartPrijMain.btnCitajClick(Sender: TObject);
begin
  IF PisiMetra_prm Then Begin
     PrecitajMetra;
  end
  else
  ObdelajVingCard(6,false,  0,0,0,'',0,0,0);
end;

procedure TfrmKartPrijMain.btnPremest_SClick(Sender: TObject);
var
  Prijava_id,Obrat_id,StCard : LongInt;
  Soba_old, Soba_new : LongInt;
  Datum_od, Datum_do : TDateTime;
begin
  IzbiraPrijavePrekoSobe(Prijava_id,Obrat_id);

  try
    dmSQL.Query('select * from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava_id),'DBRECEPC');
    if not dmSQL.Prazno then begin

      try
        StCard := dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger
      except
        StCard := 0;
      end;

      Soba_old := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
      Soba_new := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
      Datum_od := dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime;
      Datum_do := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime;

      if frmVingPremesti.PodatkiPremestitve(1,dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
                                            Soba_old,Soba_new, Datum_od,Datum_do) then

        ObdelajVingCard(3,false,
                        Soba_old, Soba_new,
                        dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                        dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
                        Datum_od, Datum_do,
                        StCard);
    end;
  except
  end;
end;

procedure TfrmKartPrijMain.btnPremest_GClick(Sender: TObject);
var
  Prijava_id,Obrat_id,StCard : LongInt;
  Soba_old, Soba_new : LongInt;
  Datum_od, Datum_do : TDateTime;
begin
  IzbiraPrijavePrekoGosta(Prijava_id,Obrat_id);

  try
    dmSQL.Query('select * from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava_id),'DBRECEPC');
    if not dmSQL.Prazno then begin

      try
        StCard := dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger
      except
        StCard := 0;
      end;

      Soba_old := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
      Soba_new := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
      Datum_od := dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime;
      Datum_do := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime;

      if frmVingPremesti.PodatkiPremestitve(1,dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
                                            Soba_old,Soba_new, Datum_od,Datum_do) then

        ObdelajVingCard(3,false,
                        Soba_old, Soba_new,
                        dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                        dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
                        Datum_od, Datum_do,
                        StCard);
    end;
  except
  end;
end;

procedure TfrmKartPrijMain.btnNewKart_SClick(Sender: TObject);
var
  Prijava_id,Obrat_id,StCard : LongInt;
begin
  IzbiraPrijavePrekoSobe(Prijava_id,Obrat_id);

  try
    dmSQL.Query('select * from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava_id),'DBRECEPC');
    if not dmSQL.Prazno then begin

      try
        StCard := dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger
      except
        StCard := 0;
      end;

      IF PisiMetra_prm Then Begin
         PisiMetra('Sihot',false,1001,dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger,
         dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
         dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime,
         dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime);
      end
      else
      ObdelajVingCard(5,false,
                      dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger,0,
                      dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                      dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
                      dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime,
                      dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime,
                      StCard);
    end;
  except
  end;
end;

procedure TfrmKartPrijMain.btnNewKart_GClick(Sender: TObject);
var
  Prijava_id,Obrat_id,StCard : LongInt;
begin
  IzbiraPrijavePrekoGosta(Prijava_id,Obrat_id);

  try
    dmSQL.Query('select * from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava_id),'DBRECEPC');
    if not dmSQL.Prazno then begin

      try
        StCard := dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger
      except
        StCard := 0;
      end;

      IF PisiMetra_prm Then Begin
         PisiMetra('Sihot',false,1001,dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger,
         dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
         dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime,
         dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime);
      end
      else
      ObdelajVingCard(5,false,
                      dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger,0,
                      dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                      dmSQL.SQL.FieldByName('IMEGOSTA').AsString,
                      dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime,
                      dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime,
                      StCard);
    end;
  except
  end;
end;

procedure TfrmKartPrijMain.btnKljucClick(Sender: TObject);
var
  Soba_old, Soba_new : LongInt;
  Datum_od, Datum_do : TDateTime;
begin
  try
    Soba_old := 0;
    Soba_new := 0;
    Datum_od := Now;
    Datum_do := Now;

    if frmVingPremesti.PodatkiPremestitve(2,'IME GOSTA',Soba_old,Soba_new, Datum_od,Datum_do) then

      ObdelajVingCard(2,false,
                      Soba_old, 0, 0, 'IME GOSTA',
                      Datum_od, Datum_do, 0);
  except
  end;
end;

end.
