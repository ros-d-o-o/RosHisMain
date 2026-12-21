unit FormStopBooking;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, Vcl.StdCtrls,
  vcl.wwdblook, Vcl.Grids, vcl.wwdbigrd, vcl.wwdbgrid, vcl.wwspeedbutton,
  vcl.wwdbnavigator, vcl.wwclearpanel, vcl.wwcheckbox, Vcl.Mask, vcl.Wwdbedit,
  vcl.Wwdotdot, vcl.Wwdbcomb, Vcl.ComCtrls, vcl.wwriched, Vcl.DBCtrls;

type
  TfrmStopBooking = class(TForm)
    sqlStopBooking: TFDQuery;
    dsStopBooking: TDataSource;
    sqlStopBookingSTOPBOOKING_AI: TFloatField;
    sqlStopBookingOBRAT_ID: TFloatField;
    sqlStopBookingVRSTA_PROSTORA: TFloatField;
    sqlStopBookingTIP_PROSTOR_ID: TFloatField;
    sqlStopBookingTIP_GOST_ID: TFloatField;
    sqlStopBookingOSEBA_ID: TFloatField;
    sqlStopBookingDATUM_OD: TDateTimeField;
    sqlStopBookingDATUM_DO: TDateTimeField;
    sqlStopBookingDATUM_SPREMEMBE: TDateTimeField;
    sqlStopBookingOPOMBA: TStringField;
    sqlStopBookingVRSTA_KONTROLE: TFloatField;
    sqlStopBookingEMAIL_POSLAN: TFloatField;
    sqlStopBookingV_UPORABI: TFloatField;
    Panel1: TPanel;
    Panel2: TPanel;
    pnlGrid: TPanel;
    Panel4: TPanel;
    sqlTipProstor: TFDQuery;
    sqlTipProstorTIP_PROSTOR_ID: TFloatField;
    sqlTipProstorNAZIV: TStringField;
    sqlTipGost: TFDQuery;
    dbNav: TwwDBNavigator;
    dbNavFirst: TwwNavButton;
    dbNavPriorPage: TwwNavButton;
    dbNavPrior: TwwNavButton;
    dbNavNext: TwwNavButton;
    dbNavNextPage: TwwNavButton;
    dbNavLast: TwwNavButton;
    dbNavInsert: TwwNavButton;
    dbNavDelete: TwwNavButton;
    dbNavEdit: TwwNavButton;
    dbNavPost: TwwNavButton;
    dbNavCancel: TwwNavButton;
    dbNavRefresh: TwwNavButton;
    dbNavSaveBookmark: TwwNavButton;
    dbNavRestoreBookmark: TwwNavButton;
    dbNavFilterDialog: TwwNavButton;
    dbNavRecordViewDialog: TwwNavButton;
    dbNavLocateDialog: TwwNavButton;
    dbNavSearchDialog: TwwNavButton;
    grd: TwwDBGrid;
    cbTipProstor: TwwDBLookupCombo;
    cbTipGost: TwwDBLookupCombo;
    sqlTipGostTIP_GOST_ID: TFloatField;
    sqlTipGostNAZIV: TStringField;
    sqlStopBookingNazivTP: TStringField;
    sqlStopBookingNazivTG: TStringField;
    cbPoslano: TwwDBComboBox;
    cbVK: TwwDBComboBox;
    cbVuporabi: TwwDBComboBox;
    cbSqlVuporabi: TCheckBox;
    procedure cbSqlVuporabiClick(Sender: TObject);
    procedure sqlStopBookingBeforePost(DataSet: TDataSet);
    procedure sqlStopBookingNewRecord(DataSet: TDataSet);
  private
    { Private declarations }

  public
    { Public declarations }
    Procedure PripraviSql(const pobrat, pvuporabi:integer; interno:Boolean=False);
  end;

var
  frmStopBooking: TfrmStopBooking;

implementation

{$R *.dfm}

uses RecpGlob, DataSQL;

procedure TfrmStopBooking.cbSqlVuporabiClick(Sender: TObject);
begin
if cbSqlVuporabi.Checked then
   frmStopBooking.PripraviSql(TekociObrat,1, true)
else
   frmStopBooking.PripraviSql(TekociObrat,0,true);
end;

{ TfrmStopBooking }

procedure TfrmStopBooking.PripraviSql(const pobrat, pvuporabi:integer; interno:Boolean);
begin
  sqlStopBooking.Active:=False;
  sqlStopBooking.SQL.Text:='SELECT * FROM STOP_BOOKING';
  if (pobrat<>0) then
     sqlStopBooking.SQL.Text:=sqlStopBooking.SQL.Text+' WHERE OBRAT_ID='+IntToStr(pobrat);
  if (pvuporabi>0) and sqlStopBooking.SQL.Text.Contains('WHERE') then
    sqlStopBooking.SQL.Text:=sqlStopBooking.SQL.Text+' AND V_UPORABI='+IntToStr(pvuporabi);
  sqlTipProstor.Active:=True;
  sqlTipGost.Active:=True;
  sqlStopBooking.SQL.Text:=sqlStopBooking.SQL.Text+' ORDER BY  STOPBOOKING_AI DESC';
  sqlStopBooking.Active:=True;
  if not interno then
    showmodal;
end;

procedure TfrmStopBooking.sqlStopBookingBeforePost(DataSet: TDataSet);
begin
 sqlStopBookingDATUM_SPREMEMBE.AsDateTime:=NOW;
end;

procedure TfrmStopBooking.sqlStopBookingNewRecord(DataSet: TDataSet);
begin
  //
DMSQL.Query('SELECT MAX(STOPBOOKING_AI) AS MAX FROM STOP_BOOKING','DBRECEPC');
sqlStopBookingSTOPBOOKING_AI.AsInteger:=dmSql.SQL.FieldByName('MAX').AsInteger+1;
sqlStopBookingOBRAT_ID.AsInteger:=  RECPGLOB.TekociObrat;
sqlStopBookingV_UPORABI.AsInteger:=1;
sqlStopBookingDATUM_OD.AsDateTime:=DATE;
sqlStopBookingDATUM_DO.AsDateTime:=DATE+1;
sqlStopBookingVRSTA_PROSTORA.AsInteger:=0;

end;

end.
