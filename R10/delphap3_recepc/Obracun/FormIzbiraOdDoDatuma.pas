unit FormIzbiraOdDoDatuma;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, DBCtrls, Buttons, ExtCtrls, Grids, DBGrids, Mask;

type
  TfrmOdDoDatum = class(TForm)
    ScrollBox1: TScrollBox;
    pnlGumbi: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Label1: TLabel;
    EditOdDatum: TMaskEdit;
    Label2: TLabel;
    EditDoDatum: TMaskEdit;
    Label3: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label7: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label8: TLabel;
    procedure EditOdDatumExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EditDoDatumExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    ID_oper,Kat_oper : byte;
  public
    { Public declarations }
  end;

var
  frmOdDoDatum: TfrmOdDoDatum;

  function IzbranDatumOdDoOK(ID,Kat : byte) : boolean;

implementation

uses DataObracun, OdjavaGlob, Global_params, UnitListeREC, DataSQL, AppGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmOdDoDatum.FormActivate(Sender: TObject);
begin
  ActiveControl := EditOdDatum;
end;

procedure TfrmOdDoDatum.EditOdDatumExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  with dmObracun do begin
    Datum := Int(StrToDate(EditOdDatum.Text));

    if ID_oper=3 then begin
      DatumOd := Datum + EncodeTime(5,0,0,0);
      DatumGlavaOd := DatumOd;
    end
    else if ID_oper=4 then begin
      DatumOd := Datum;
      DatumGlavaOd := DatumOd;
    end
    else begin
      dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                  'where OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and DATUM = '+FormatSQLDate(Datum), 'dbRecepc');

      if (not dmSQL.Prazno) then begin
        if ID_oper = 1 then begin
          DatumOd := dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime;
          DatumGlavaOd := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
        end
        else begin
          DatumOd := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
          DatumGlavaOd := DatumOd;
        end;
      end
      else begin
        if Prevedi_prm then
          SplosnaNapaka('Na ovaj datum nije bio pravljen obraèun!')
        else
          SplosnaNapaka('Na ta datum ni bil izdelan obraèun!');

        dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                    'where OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and DATUM = (select Min(DATUM) from OBRACUN '+
                                    'where OBRAT_ID='+IntToStr(TekociObrat)+
                                     ' and DATUM >= '+FormatSQLDate(Datum)+')', 'dbRecepc');
        if dmSQL.Prazno then
          dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                      'where OBRAT_ID = '+IntToStr(TekociObrat)+
                       ' and DATUM = (select Max(DATUM) from OBRACUN '+
                                      'where OBRAT_ID='+IntToStr(TekociObrat)+
                                       ' and DATUM <= '+FormatSQLDate(Datum)+')', 'dbRecepc');

        if not dmSQL.Prazno then
          EditOdDatum.Text := DateToStr(dmSQL.SQL.FieldByName('DATUM').AsDateTime);

        ActiveControl := EditOdDatum;
      end;
    end;
  end;
end;

procedure TfrmOdDoDatum.EditDoDatumExit(Sender: TObject);
var
  Datum : TDateTime;
begin
  with dmObracun do begin
    Datum := Int(StrToDate(EditDoDatum.Text));

    if ID_oper=3 then begin
      DatumDo := Datum + 1 + EncodeTime(5,0,0,0);
      DatumGlavaDo := DatumDo;
    end
    else if ID_oper=4 then begin
      DatumDo := Datum;
      DatumGlavaDo := DatumDo;
    end
    else begin
      dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                  'where OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and DATUM = '+FormatSQLDate(Datum), 'dbRecepc');

      if (not dmSQL.Prazno) then begin
        if ID_oper = 1 then begin
          DatumDo := dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
          DatumGlavaDo := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
        end
        else begin
          DatumDo := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
          DatumGlavaDo := DatumDo;
        end;
      end
      else begin
        if Prevedi_prm then
          SplosnaNapaka('Na ovaj datum nije bio pravljen obraèun!')
        else
          SplosnaNapaka('Na ta datum ni bil izdelan obraèun!');

        dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                    'where OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and DATUM = (select Min(DATUM) from OBRACUN '+
                                    'where OBRAT_ID='+IntToStr(TekociObrat)+
                                     ' and DATUM >= '+FormatSQLDate(Datum)+')', 'dbRecepc');
        if dmSQL.Prazno then
          dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                      'where OBRAT_ID = '+IntToStr(TekociObrat)+
                       ' and DATUM = (select Max(DATUM) from OBRACUN '+
                                      'where OBRAT_ID='+IntToStr(TekociObrat)+
                                       ' and DATUM <= '+FormatSQLDate(Datum)+')', 'dbRecepc');

        if not dmSQL.Prazno then
          EditDoDatum.Text := DateToStr(dmSQL.SQL.FieldByName('DATUM').AsDateTime);

        ActiveControl := EditDoDatum;
      end;
    end;
  end;
end;

function IzbranDatumOdDoOK(ID,Kat : byte) : boolean;
var
  Danes : TDateTime;
  Y,M,D : word;
begin
  with frmOdDoDatum,dmObracun do begin
    Danes := Date;
    EditOdDatum.Text := DateToStr(Danes);
    EditDoDatum.Text := DateToStr(Danes);
    DatumOd := Danes;
    DatumDo := Danes;
    DatumGlavaOd := DatumOd;
    DatumGlavaDo := DatumDo;

    ID_oper := ID;
    Kat_oper := Kat;

    KategorijaOd := 0;
    KategorijaDo := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';

    if ID_oper=3 then begin
      Danes := Date;
      EditOdDatum.Text := DateToStr(Danes);
      EditDoDatum.Text := DateToStr(Danes);
      DatumOd := Danes + EncodeTime(5,0,0,0);
      DatumDo := Danes + 1 + EncodeTime(5,0,0,0);
      DatumGlavaOd := DatumOd;
      DatumGlavaDo := DatumDo;
    end
    else if ID_oper=4 then begin
      DatumOd := Date;

      DecodeDate(DatumOd, Y,M,D);
      if M=12 then
        DatumDo := EncodeDate(Y+1,1,1) - 1
      else
        DatumDo := EncodeDate(Y,M+1,1) - 1;

      EditOdDatum.Text := DateToStr(DatumOd);
      EditDoDatum.Text := DateToStr(DatumDo);
      DatumGlavaOd := DatumOd;
      DatumGlavaDo := DatumDo;
    end
    else begin
      dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                  'where OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and DATUM = (select Max(DATUM) from OBRACUN '+
                                  'where OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');

      if (not dmSQL.Prazno) then begin
        EditOdDatum.Text := DateToStr(dmSQL.SQL.FieldByName('DATUM').AsDateTime);
        EditDoDatum.Text := DateToStr(dmSQL.SQL.FieldByName('DATUM').AsDateTime);

        if ID_oper = 1 then begin
          DatumOd := dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime;
          DatumDo := dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
          DatumGlavaOd := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
          DatumGlavaDo := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
        end
        else begin
          DatumOd := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
          DatumDo := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
          DatumGlavaOd := DatumOd;
          DatumGlavaDo := DatumDo;
        end;
      end;
    end;

    if Kat_oper=1 then begin
      //frmOdDoDatum.Height := 220;
      frmOdDoDatum.Height := 257;
//      frmOdDoDatum.Width := 490;
      frmOdDoDatum.Width := 537;
      Label3.Visible := true;
      Label7.Visible := true;
      edOdKred.Visible := true;
      edDoKred.Visible := true;
      NazivOdKred.Visible := true;
      NazivDoKred.Visible := true;
      Label8.Visible := true;
    end
    else begin
//      frmOdDoDatum.Height := 164;
      frmOdDoDatum.Height := 170;
      frmOdDoDatum.Width := 262;
      Label3.Visible := false;
      Label7.Visible := false;
      edOdKred.Visible := false;
      edDoKred.Visible := false;
      NazivOdKred.Visible := false;
      NazivDoKred.Visible := false;
      Label8.Visible := false;
    end;

    if ShowModal = mrOK then begin
      Result := true;
    end
    else
      Result := false;
  end;
end;

procedure TfrmOdDoDatum.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmOdDoDatum.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaKategorij(SifK,NazK) then begin
                  dmObracun.KategorijaOd := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  dmObracun.KategorijaOd := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

procedure TfrmOdDoDatum.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaKategorij(SifK,NazK) then begin
                  dmObracun.KategorijaDo := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  dmObracun.KategorijaDo := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;

procedure TfrmOdDoDatum.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmObracun do
    if (Kat_oper=1) AND (frmOdDoDatum.ModalResult=mrOK) then begin
      if (KategorijaOd<>0) OR (KategorijaDo<>0) then begin
        if (KategorijaOd=0) then
          KategorijaOd := KategorijaDo;

        if (KategorijaDo=0) then
          KategorijaDo := KategorijaOd;
      end
      else begin
        KategorijaOd := 1;
        KategorijaDo := 99999999;
      end;
    end;
end;

end.
