unit FormTP_Stor;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, 
  wwdbedit, Wwdotdot, Wwdbcomb, Buttons, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmTP_Stor = class(TForm)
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
    edTip: TEdit;
    Label2: TLabel;
    sqlTP_Stor: TFDQuery;
    dsTP_Stor: TDataSource;
    sqlTP_StorTIP_PROSTOR_ID: TFloatField;
    sqlTP_StorSTORITEV_ID: TFloatField;
    sqlTP_StorNazivTipa: TStringField;
    sqlTP_StorNazivStor: TStringField;
    edNazivTip: TEdit;
    sqlTP_StorST_ODRASLIH: TFloatField;
    sqlTP_StorST_OTROK1: TFloatField;
    sqlTP_StorMIN_DNI: TFloatField;
    sqlTP_StorMAX_DNI: TFloatField;
    sqlTP_StorLAST_MINUTE: TFloatField;
    sqlTP_StorNA_ZASEDENOST: TFloatField;
    sqlTP_StorNA_BIVANJE: TFloatField;
    sqlTP_StorKRATKO_BIVANJE: TFloatField;
    sqlTP_StorPOPUST1: TFloatField;
    sqlTP_StorPOPUST2: TFloatField;
    sqlTP_StorNazivLM: TStringField;
    sqlTP_StorNazivZas: TStringField;
    sqlTP_StorNazivPak: TStringField;
    sqlTP_StorNazivKB: TStringField;
    sqlTP_StorNazivP1: TStringField;
    sqlTP_StorNazivP2: TStringField;
    procedure grdKritKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdKritEnter(Sender: TObject);
    procedure rgSobaClick(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure edTipExit(Sender: TObject);
    procedure edTipKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sqlTP_StorCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    procedure PostaviPregled;
    procedure ObdelajZapis;
  public
    { Public declarations }
    Tekoci_tip : Integer;
    procedure Prikaz;
  end;

var
  frmTP_Stor: TfrmTP_Stor;

implementation

uses
  AppGlob, UnitListeREC, FormDodajTP_Stor;

{$R *.DFM}

procedure TfrmTP_Stor.edTipExit(Sender: TObject);
var
  Naz : string;
begin
  Naz := NazivTipaSobe(StrToInt(edTip.Text));
  if Naz <> '' then begin
    Tekoci_tip := StrToInt(edTip.Text);
    edNazivTip.Text := Naz;
    PostaviPregled;
  end
  else
    ActiveControl := edTip;
end;

procedure TfrmTP_Stor.PostaviPregled;
begin
  sqlTP_Stor.Close;

  sqlTP_Stor.sql.Text := 'select * from TIP_PROSTOR_STORITEV ';

  if rgSoba.ItemIndex = 1 then
    sqlTP_Stor.sql.Text := sqlTP_Stor.sql.Text + ' where TIP_PROSTOR_ID = ' + IntToStr(Tekoci_tip);

  case rgOblika.ItemIndex of
    0 :  sqlTP_Stor.sql.Text := sqlTP_Stor.sql.Text +
                                       ' ORDER BY ST_ODRASLIH,ST_OTROK1,TIP_PROSTOR_ID,STORITEV_ID';
    1 :  sqlTP_Stor.sql.Text := sqlTP_Stor.sql.Text +
                                       ' ORDER BY TIP_PROSTOR_ID,STORITEV_ID,ST_ODRASLIH,ST_OTROK1';
    2 :  sqlTP_Stor.sql.Text := sqlTP_Stor.sql.Text +
                                       ' ORDER BY STORITEV_ID,TIP_PROSTOR_ID,ST_ODRASLIH,ST_OTROK1';
  end;

  sqlTP_Stor.Open;
end;

procedure TfrmTP_Stor.Prikaz;
begin
  Tekoci_tip := 0;
  edTip.Text := '0';
  edNazivTip.Text := '';

  if Tekoci_tip=0 then begin
    rgSoba.ItemIndex := 0;
    edTip.Visible := false;
    Label2.Visible := false;
    edNazivTip.Visible := false;
  end
  else begin
    rgSoba.ItemIndex := 1;
    edTip.Visible := true;
    Label2.Visible := true;
    edNazivTip.Visible := true;
  end;

  rgOblika.ItemIndex := 0;

  {PostaviPregled;}
  ActiveControl := grdKrit;

  ShowModal;

end;

procedure TfrmTP_Stor.grdKritKeyDown(Sender: TObject;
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

procedure TfrmTP_Stor.grdKritEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmTP_Stor.rgSobaClick(Sender: TObject);
begin
  if rgSoba.ItemIndex = 0 then begin
    edTip.Visible := false;
    Label2.Visible := false;
    edNazivTip.Visible := false;
  end
  else begin
    edTip.Visible := true;
    Label2.Visible := true;
    edNazivTip.Visible := true;
  end;
end;

procedure TfrmTP_Stor.ObdelajZapis;
var
  Id1,Id2,St1,St2 : LongInt;
begin
  if frmDodajTP_Stor.ShowModal = mrOK then begin
    sqlTP_Stor.Post;

    Id1 := sqlTP_StorTIP_PROSTOR_ID.AsInteger;
    Id2 := sqlTP_StorSTORITEV_ID.AsInteger;
    St1 := sqlTP_StorST_ODRASLIH.AsInteger;
    St2 := sqlTP_StorST_OTROK1.AsInteger;

    PostaviPregled;
    sqlTP_Stor.Locate('TIP_PROSTOR_ID;STORITEV_ID;ST_ODRASLIH;ST_OTROK1',VarArrayOf([Id1,Id2,St1,St2]),[]);
//    sqlTP_Stor.Locate('TIP_PROSTOR_ID;STORITEV_ID',VarArrayOf([Id1,Id2]),[]);
  end
  else
    sqlTP_Stor.Cancel;
end;

procedure TfrmTP_Stor.btnNoviClick(Sender: TObject);
begin
  frmDodajTP_Stor.Operacija := 0;
  sqlTP_Stor.Insert;
  if rgSoba.ItemIndex = 1 then
    sqlTP_Stor['TIP_PROSTOR_ID'] := Tekoci_Tip;

  ObdelajZapis;
end;

procedure TfrmTP_Stor.btnBrisanjeClick(Sender: TObject);
begin
  if not (sqlTP_Stor.BOF AND sqlTP_Stor.EOF) then
    SplosnoBrisanje(sqlTP_Stor, 'Potrdi brisanje vrstice!');
end;

procedure TfrmTP_Stor.btnSpremembaClick(Sender: TObject);
begin
  if not (sqlTP_Stor.BOF AND sqlTP_Stor.EOF) then begin
    frmDodajTP_Stor.Operacija := 1;
    sqlTP_Stor.Edit;
    ObdelajZapis;
  end
  else begin
    btnNoviClick(Sender);
  end;
end;

procedure TfrmTP_Stor.edTipKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Tip : integer;
  naziv : string;
begin
  case key of
    VK_F2 : if ListaTipovSob(0,0, Tip,naziv) then begin
              Tekoci_tip := Tip;
              edTip.Text := IntToStr(Tekoci_tip);
            end;
  end;
end;

procedure TfrmTP_Stor.sqlTP_StorCalcFields(DataSet: TDataSet);
var
  Proc : double;
begin
  sqlTP_StorNazivTipa.AsString := NazivTipaSobe(sqlTP_StorTIP_PROSTOR_ID.AsInteger);
  sqlTP_StorNazivStor.AsString := NazivStoritve(3,sqlTP_StorSTORITEV_ID.AsInteger);

  sqlTP_StorNazivLM.AsString := NazivPopusta(0,sqlTP_StorLAST_MINUTE.AsInteger, Proc);
  sqlTP_StorNazivZas.AsString := NazivPopusta(0,sqlTP_StorNA_ZASEDENOST.AsInteger, Proc);
  sqlTP_StorNazivPak.AsString := NazivPopusta(0,sqlTP_StorNA_BIVANJE.AsInteger, Proc);
  sqlTP_StorNazivKB.AsString := NazivPopusta(0,sqlTP_StorKRATKO_BIVANJE.AsInteger, Proc);
  sqlTP_StorNazivP1.AsString := NazivPopusta(0,sqlTP_StorPOPUST1.AsInteger, Proc);
  sqlTP_StorNazivP2.AsString := NazivPopusta(0,sqlTP_StorPOPUST2.AsInteger, Proc);

end;

end.
