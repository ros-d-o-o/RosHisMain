unit FormProstor_telefon;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, 
  wwdbedit, Wwdotdot, Wwdbcomb, Buttons, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProstor_telefon = class(TForm)
    StatusBar1: TStatusBar;
    grdKrit: TDBGrid;
    Panel1: TPanel;
    pnlGlava: TPanel;
    Label1: TLabel;
    rgSoba: TRadioGroup;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    rgOblika: TRadioGroup;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    Label10: TLabel;
    edSoba: TEdit;
    Label2: TLabel;
    sqlSoba_tel: TFDQuery;
    sqlSoba_telOBRAT_ID: TFloatField;
    sqlSoba_telVRSTA_PROSTORA: TFloatField;
    sqlSoba_telPROSTOR_ID: TFloatField;
    sqlSoba_telTEL: TFloatField;
    sqlSoba_telTipProstora: TStringField;
    sqlSoba_telOpisLege: TStringField;
    dsSoba_tel: TDataSource;
    procedure grdKritKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdKritEnter(Sender: TObject);
    procedure rgSobaClick(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure edSobaExit(Sender: TObject);
    procedure edSobaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sqlSoba_telCalcFields(DataSet: TDataSet);
    procedure sqlSoba_telNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    procedure PostaviPregled;
    procedure ObdelajZapis;
  public
    { Public declarations }
    Tekoca_Soba,Tekoci_Obrat : Integer;
    procedure Prikaz(Obrat,Soba : LongInt);
  end;

var
  frmProstor_telefon: TfrmProstor_telefon;

implementation

uses
  AppGlob, UnitListeREC, FormDodajProstor_telefon, FormStylesRcp;

{$R *.DFM}

procedure TfrmProstor_telefon.edSobaExit(Sender: TObject);
begin
  Tekoca_Soba := StrToInt(edSoba.Text);

  PostaviPregled;
end;

procedure TfrmProstor_telefon.PostaviPregled;
begin
  sqlSoba_tel.Close;

  sqlSoba_tel.sql.Text := 'select * from PROSTOR_TEL ';

  if rgSoba.ItemIndex = 1 then
    sqlSoba_tel.sql.Text := sqlSoba_tel.sql.Text + ' where OBRAT_ID = ' + IntToStr(Tekoci_Obrat) +
                                                     ' and PROSTOR_ID = ' + IntToStr(Tekoca_Soba)
  else
    sqlSoba_tel.sql.Text := sqlSoba_tel.sql.Text + ' where OBRAT_ID = ' + IntToStr(Tekoci_Obrat);

  case rgOblika.ItemIndex of
    0 :  sqlSoba_tel.sql.Text := sqlSoba_tel.sql.Text +
                                       ' ORDER BY PROSTOR_ID,TEL';
    1 :  sqlSoba_tel.sql.Text := sqlSoba_tel.sql.Text +
                                       ' ORDER BY TEL,PROSTOR_ID';
  end;

  sqlSoba_tel.Open;
end;

procedure TfrmProstor_telefon.Prikaz(Obrat,Soba : LongInt);
begin
  Tekoci_Obrat := Obrat;
  Tekoca_Soba := Soba;
  edSoba.Text := IntToStr(Tekoca_Soba);

  if Tekoca_Soba=0 then begin
    rgSoba.ItemIndex := 0;
    edSoba.Visible := false;
    Label2.Visible := false;
  end
  else begin
    rgSoba.ItemIndex := 1;
    edSoba.Visible := true;
    Label2.Visible := true;
  end;

  rgOblika.ItemIndex := 0;

  {PostaviPregled;}
  ActiveControl := grdKrit;

  ShowModal;

end;

procedure TfrmProstor_telefon.grdKritKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Sender);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnNoviClick(Sender);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnSpremembaClick(Sender);
                end;
  end;
end;

procedure TfrmProstor_telefon.grdKritEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmProstor_telefon.rgSobaClick(Sender: TObject);
begin
  if rgSoba.ItemIndex = 0 then begin
    edSoba.Visible := false;
    Label2.Visible := false;
  end
  else begin
    edSoba.Visible := true;
    Label2.Visible := true;
  end;
end;

procedure TfrmProstor_telefon.ObdelajZapis;
var
  Id1,Id2 : LongInt;
begin
  if frmDodajSoba_tel.ShowModal = mrOK then begin
    sqlSoba_tel.Post;

    Id1 := sqlSoba_telPROSTOR_ID.AsInteger;
    Id2 := sqlSoba_telTEL.AsInteger;

    PostaviPregled;
    sqlSoba_tel.Locate('PROSTOR_ID;TEL',VarArrayOf([Id1,Id2]),[]);
  end
  else
    sqlSoba_tel.Cancel;
end;

procedure TfrmProstor_telefon.btnNoviClick(Sender: TObject);
begin
  frmDodajSoba_tel.Operacija := 0;
  sqlSoba_tel.Insert;
  if rgSoba.ItemIndex = 1 then
    sqlSoba_tel['PROSTOR_ID'] := Tekoca_Soba;

  ObdelajZapis;
end;

procedure TfrmProstor_telefon.btnBrisanjeClick(Sender: TObject);
begin
  if not (sqlSoba_tel.BOF AND sqlSoba_tel.EOF) then
    SplosnoBrisanje(sqlSoba_tel, 'Potrdi brisanje vrstice!');
end;

procedure TfrmProstor_telefon.btnSpremembaClick(Sender: TObject);
begin
  if not (sqlSoba_tel.BOF AND sqlSoba_tel.EOF) then begin
    frmDodajSoba_tel.Operacija := 1;
    sqlSoba_tel.Edit;
    ObdelajZapis;
  end
  else begin
    btnNoviClick(Sender);
  end;
end;

procedure TfrmProstor_telefon.edSobaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Soba,Tip,status : integer;
begin
  case key of
    VK_F2 : if ListaVsehSob(Tekoci_Obrat,0,Soba,Tip,status) then begin
              Tekoca_Soba := Soba;
              edSoba.Text := IntToStr(Tekoca_Soba);
            end;
  end;
end;

procedure TfrmProstor_telefon.sqlSoba_telCalcFields(DataSet: TDataSet);
var
  Tip,status,nadstropje:integer;
  Lega : string;
begin
  if SobaObstaja(sqlSoba_telOBRAT_ID.AsInteger,sqlSoba_telVRSTA_PROSTORA.AsInteger,sqlSoba_telPROSTOR_ID.AsInteger,
                 Tip,status,nadstropje,Lega) then begin

    sqlSoba_tel['OpisLege'] := Lega;
    sqlSoba_tel['TipProstora'] := NazivTipaSobe(Tip);
  end
  else begin
    sqlSoba_tel['OpisLege'] := Null;
    sqlSoba_tel['TipProstora'] := Null;
  end;
end;

procedure TfrmProstor_telefon.sqlSoba_telNewRecord(DataSet: TDataSet);
begin
  sqlSoba_tel['OBRAT_ID'] := Tekoci_Obrat;
  sqlSoba_tel['VRSTA_PROSTORA'] := 0;
end;

end.
