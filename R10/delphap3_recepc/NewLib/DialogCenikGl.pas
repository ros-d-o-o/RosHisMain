unit DialogCenikGl;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogMDOsnova, wwDialog, Wwlocate, wwSpeedButton, wwDBNavigator, Buttons, 
  Grids, Wwdbigrd, Wwdbgrid, StdCtrls, ExtCtrls, ComCtrls, DBCtrls, 
  wwdbdatetimepicker, Mask, Db, wwidlg, Wwquery, Menus, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdlgCenikGl = class(TdlgMDOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label6: TLabel;
    cbStrm: TDBLookupComboBox;
    Label5: TLabel;
    dtDatum: TwwDBDateTimePicker;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBMemo1: TDBMemo;
    btnPrenos: TSpeedButton;
    btnIzbiraKljuca: TSpeedButton;
    dbNavigatorFilterDialog: TwwNavButton;
    dbNavigatorLocateDialog: TwwNavButton;
    dbNavigatorSearchDialog: TwwNavButton;
    IsciCenik: TwwLookupDialog;
    sqlCenikGl: TFDQuery;
    sqlCenikGlCENIK_ID: TFloatField;
    sqlCenikGlSTROSKOVNO_ID: TFloatField;
    sqlCenikGlDATUM: TDateTimeField;
    sqlCenikGlNAZIV: TStringField;
    sqlCenikGlOPISCENIKA: TStringField;
    sqlCenikGlnazivStrm: TStringField;
    btnMerge: TSpeedButton;
    btnPrint: TSpeedButton;
    btnUpdate: TSpeedButton;
    PopPopravkiCenika: TPopupMenu;
    PopravekNivo1Cenik_id: TMenuItem;
    PopravekCENIKID: TMenuItem;
    Faktor: TMenuItem;
    BrisanjepoNIVO11: TMenuItem;
    BrisanjeenivNIVO41: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPrenosClick(Sender: TObject);
    procedure btnIzbiraKljucaClick(Sender: TObject);
    procedure grdVrEnter(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnMergeClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure FaktorClick(Sender: TObject);
    procedure PopravekNivo1Cenik_idClick(Sender: TObject);
    procedure PopravekCENIKIDClick(Sender: TObject);
    procedure BrisanjepoNIVO11Click(Sender: TObject);
    procedure BrisanjeenivNIVO41Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgCenikGl: TdlgCenikGl;

implementation

uses
  DataCenikGl, DataCenikVr, Globals, FormPrenosNivo4, DataStrm, DataSQL, 
  ReportCenik, DataNivo1, AppGlob, DialogCenikFaktor;

{$R *.DFM}

procedure TdlgCenikGl.FormShow(Sender: TObject);
begin
  inherited;
  fapply:=False;
  GostCenik:=dmCenikGl.tblCenikGlCENIK_ID.AsInteger;
  dmCenikVr.Tabela.Odpri;
end;

procedure TdlgCenikGl.FormCreate(Sender: TObject);
begin
  inherited;
  FdataModuleSpodaj:=dmCenikVr;
  if grdVr.DataSource = Nil then
     grdVr.DataSource:=dmCenikVr.dsCenikVr;
end;

procedure TdlgCenikGl.DBEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key=vk_f2 then Begin
     key:=0;
     cbStrm.DropDown;
  end;
end;

procedure TdlgCenikGl.btnPrenosClick(Sender: TObject);
begin
  inherited;
  frmPrenosNivo4.show;
end;

procedure TdlgCenikGl.btnIzbiraKljucaClick(Sender: TObject);
begin
  inherited;
  try
     dmCenikVr.SpremembaSorta;
  except
  end;
end;

procedure TdlgCenikGl.grdVrEnter(Sender: TObject);
begin
  inherited;
  dmCenikGl.tblCenikGl.post;
  dmCenikGl.tblCenikGl.edit;
end;

procedure TdlgCenikGl.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  fapply:=True;  
  dmCenikGl.Tabela.ApplyUpdates;
  dmCenikVr.Tabela.ApplyUpdates;
end;

procedure TdlgCenikGl.btnMergeClick(Sender: TObject);
var st:String;
begin
  inherited;
  sqlCenikGl.Open;
  if iscicenik.execute then Begin
     st:='insert into cenikvr  ( CENIk_id, NIVO4_ID, STROSKOVNO_ID, DATUM, NAZIV_ZA_RAC, NAZIV, PLU,'+
         'VALUTA1_ID, CENA1, VALUTA2_ID, CENA2, VALUTA3_ID, CENA3, VALUTA4_ID, CENA4,TARIFA_ID )'+
         'SELECT '+IntToStr(dmCenikGl.tblCenikGlCENIK_ID.AsInteger)+
         ',NIVO4_ID,'+ IntToStr(dmCenikGl.tblCenikGlSTROSKOVNO_ID.AsInteger)+'DATUM, NAZIV_ZA_RAC, NAZIV, PLU, VALUTA1_ID, CENA1, VALUTA2_ID, '+
         'CENA2, VALUTA3_ID, CENA3, VALUTA4_ID, CENA4,TARIFA_ID FROM CENIKVR WHERE CENIK_ID='+IntToStr(sqlCenikGLCENIK_ID.AsInteger)+
         ' AND NIVO4_ID NOT IN (SELECT NIVO4_ID FROM CENIKVR WHERE CENIK_ID='+IntToStr(dmCenikGl.tblCenikGlCENIK_ID.AsInteger)+')';
     try
        dmsql.Exec(st,'GASTRO');
     except
        ShowMessage('Pri prenosu je prišlo do napake');
     end;
  end;
  dmCenikVr.tblCenikVr.refresh;
  sqlCenikGl.Close;
end;

procedure TdlgCenikGl.btnPrintClick(Sender: TObject);
begin
  inherited;
  try
    GostCenik:=dmCenikGl.tblCenikGlCENIK_ID.AsInteger;
    QRcenik:=TQRcenik.create(self);
    QRcenik.QRNaslov.Caption:='Cenik '+dmCenikGl.tblCenikGlNazivstrm.AsString;
    QRcenik.QRDodText.Caption:='';
    QRcenik.preview;
  finally
    QRcenik.free;
    QRcenik:=Nil;
  end;

end;

procedure TdlgCenikGl.btnUpdateClick(Sender: TObject);
begin
  inherited;
  PopPopravkiCenika.popup(414,200);
end;

procedure TdlgCenikGl.btnRefreshClick(Sender: TObject);
begin
  inherited;
  dmCenikVr.tblCenikVrnivo1.RefreshLookupList;
end;

procedure TdlgCenikGl.FaktorClick(Sender: TObject);
begin
  inherited;
  try
    dlgCenikFaktor:=TdlgCenikFaktor.Create(Self);
    dlgCenikFaktor.showmodal;
  finally
    dlgCenikFaktor.free;
    dlgCenikFaktor:=Nil;
  end;
  dmCenikVr.tblCenikVr.refresh;
end;

procedure TdlgCenikGl.PopravekNivo1Cenik_idClick(Sender: TObject);
var st:String;
    Nivo1:Integer;
begin
  inherited;
  if dmNivo1.Izbira then Begin
     Nivo1:=dmNivo1.tblNivo1NIVO1_ID.AsInteger;
  sqlCenikGl.Open;
  if iscicenik.execute then Begin
       st:='update cenikvr a set a.cena1=(select max(cena1) from cenikvr where cenik_id='+
       IntToStr(sqlCenikGlCENIK_ID.AsInteger)+' and nivo4_id=a.nivo4_id) where a.nivo4_id'+
       ' in (select nivo4_id from nivo4 where nivo1_id= '+IntToStr(Nivo1)+') and a.cenik_id= '+IntToStr(dmCenikGl.tblCenikGlCENIK_ID.AsInteger);
     try
        dmsql.Exec(st,'GASTRO');
     except
        ShowMessage('Pri UPDATE je prišlo do napake');
     end;
  end;
  dmCenikVr.tblCenikVr.refresh;
  sqlCenikGl.Close;
  end;
end;

procedure TdlgCenikGl.PopravekCENIKIDClick(Sender: TObject);
var st:String;
begin
  inherited;
  sqlCenikGl.Open;
  if iscicenik.execute then Begin
       st:='update cenikvr a set a.cena1=(select max(cena1) from cenikvr where cenik_id='+
       IntToStr(sqlCenikGlCENIK_ID.AsInteger)+' and nivo4_id=a.nivo4_id) and a.cenik_id= '+IntToStr(dmCenikGl.tblCenikGlCENIK_ID.AsInteger);
     try
        dmsql.Exec(st,'GASTRO');
     except
        ShowMessage('Pri UPDATE je prišlo do napake');
     end;
  end;
  dmCenikVr.tblCenikVr.refresh;
  sqlCenikGl.Close;
end;

procedure TdlgCenikGl.BrisanjepoNIVO11Click(Sender: TObject);
var st:String;
    Nivo1:Integer;
begin
  inherited;
  if dmNivo1.Izbira then Begin
     Nivo1:=dmNivo1.tblNivo1NIVO1_ID.AsInteger;
       st:='DELETE from CENIKVR A WHERE A.NIVO4_ID in (select nivo4_id from nivo4 where nivo1_id= '+
       IntToStr(Nivo1)+') and a.cenik_id= '+IntToStr(dmCenikGl.tblCenikGlCENIK_ID.AsInteger);
     try
        dmsql.Exec(st,'GASTRO');
     except
        ShowMessage('Pri BRISANJU je prišlo do napake');
     end;
  dmCenikVr.tblCenikVr.refresh;
  sqlCenikGl.Close;
  end;
end;

procedure TdlgCenikGl.BrisanjeenivNIVO41Click(Sender: TObject);
var st:String;
begin
  inherited;
     st:='DELETE from CENIKVR A WHERE a.cenik_id= '+IntToStr(dmCenikGl.tblCenikGlCENIK_ID.AsInteger) +' AND A.NIVO4_ID NOT in (select nivo4_id from nivo4)';
     try
        dmsql.Exec(st,'GASTRO');
     except
        ShowMessage('Pri BRISANJU je prišlo do napake');
     end;
  dmCenikVr.tblCenikVr.refresh;
  sqlCenikGl.Close;
end;

end.
