  unit DialogMicePlahta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinOffice2010Blue,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.StdCtrls, Vcl.Menus, cxButtons, Vcl.ExtCtrls,
  cxSpinEdit, cxDBEdit, cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinOffice2010Silver, cxStyles, cxScheduler, cxSchedulerStorage, cxSchedulerCustomControls,
  cxSchedulerCustomResourceView, cxSchedulerDayView, cxSchedulerAgendaView, cxSchedulerDateNavigator, cxSchedulerHolidays, cxSchedulerTimeGridView,
  cxSchedulerUtils, cxSchedulerWeekView, cxSchedulerYearView, cxSchedulerGanttView, cxSchedulerRecurrence, dxBarBuiltInMenu, cxSchedulerTreeListBrowser,
  cxSchedulerRibbonStyleEventEditor, cxClasses, cxSchedulerDBStorage, dxCore, dxRibbonSkins, dxRibbonCustomizationForm, dxPrinting, cxSchedulerActions, dxBar,
  dxRibbon, System.Actions, Vcl.ActnList, dxActions, System.ImageList, Vcl.ImgList, cxImageList, cxCheckBox, cxGroupBox, dxmdaset, cxBarEditItem, DateUtils,
  IdBaseComponent, IdScheduler, IdSchedulerOfThread, IdSchedulerOfThreadDefault,
  cxSchedulerStrs, cxTrackBar, cxLabel, System.StrUtils, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxPivotGridLnk, dxPScxSchedulerLnk, dxPScxCommon, Vcl.ComCtrls,
  cxDateUtils, FloatingWindow, dxPSdxPDFViewerLnk, cxSchedulerEventModernInfoContainer;

type
  TEditMode = (emNone, emDrag, emResize);
  TResizeSide = (rsNone, rsStart, rsFinish);

type

  TMycxSchedulerEventModernInfoContainer = class(TcxSchedulerEventModernInfoContainer)
  public
    constructor Create(AScheduler: TcxCustomScheduler); override;
  end;

  TdlgMicePlahta = class(TForm)
    pnlButtons: TPanel;
    btnPotrdi: TcxButton;
    btnPreklici: TcxButton;
    pnlData: TPanel;
    SchedulerDataSource: TDataSource;
    mdMiceVr: TdxMemData;
    mdMiceVrID: TAutoIncField;
    mdMiceVrParentID: TIntegerField;
    mdMiceVrType: TIntegerField;
    mdMiceVrStart: TDateTimeField;
    mdMiceVrFinish: TDateTimeField;
    mdMiceVrOptions: TIntegerField;
    mdMiceVrCaption: TStringField;
    mdMiceVrRecurrenceIndex: TIntegerField;
    mdMiceVrRecurrenceInfo: TBlobField;
    mdMiceVrLocation: TStringField;
    mdMiceVrMessage: TStringField;
    mdMiceVrReminderDate: TDateTimeField;
    mdMiceVrReminderMinutes: TIntegerField;
    mdMiceVrState: TIntegerField;
    mdMiceVrLabelColor: TIntegerField;
    mdMiceVrActualStart: TDateTimeField;
    mdMiceVrActualFinish: TDateTimeField;
    mdMiceVrSyncIDField: TStringField;
    dsMiceVir: TDataSource;
    mdMiceVir: TdxMemData;
    mdMiceVirID: TIntegerField;
    mdMiceVirName: TStringField;
    mdMiceVirImageIndex: TIntegerField;
    mdMiceVirColor: TWordField;
    mdMiceVirVisible: TBooleanField;
    mdMiceVirWorkDays: TIntegerField;
    mdMiceVirWorkStart: TTimeField;
    mdMiceVirWorkFinish: TTimeField;
    SchedulerDBStorage: TcxSchedulerDBStorage;
    Scheduler: TcxScheduler;
    pnlControls: TPanel;
    Memo1: TMemo;
    cxGroupBox1: TcxGroupBox;
    mdMiceVrResourceID: TIntegerField;
    dxRibbon1: TdxRibbon;
    dxBarManager1: TdxBarManager;
    ActionList1: TActionList;
    imgMiceImageList: TcxImageList;
    cxImageList2: TcxImageList;
    dxSchedulerNewEvent: TdxSchedulerNewEvent;
    dxRibbonTabHome: TdxRibbonTab;
    dxBarEvent: TdxBar;
    dxBarLargeButtonNewEvent: TdxBarLargeButton;
    dxSchedulerNewRecurringEvent: TdxSchedulerNewRecurringEvent;
    dxBarLargeButtonNewRecurringEvent: TdxBarLargeButton;
    dxSchedulerGoBackward: TdxSchedulerGoBackward;
    dxBarNavigation: TdxBar;
    dxBarLargeButtonGoBackward: TdxBarLargeButton;
    dxSchedulerGoForward: TdxSchedulerGoForward;
    dxBarLargeButtonGoForward: TdxBarLargeButton;
    dxSchedulerGoToToday: TdxSchedulerGoToToday;
    dxBarLargeButtonGotoToday: TdxBarLargeButton;
    dxSchedulerGoToDate: TdxSchedulerGoToDate;
    dxBarLargeButtonGotoDate: TdxBarLargeButton;
    dxSchedulerNextSevenDays: TdxSchedulerNextSevenDays;
    dxBarLargeButtonNext7Days: TdxBarLargeButton;
    dxSchedulerDayView: TdxSchedulerDayView;
    dxBarArrange: TdxBar;
    dxBarLargeButtonDay: TdxBarLargeButton;
    dxSchedulerWorkWeekView: TdxSchedulerWorkWeekView;
    dxBarLargeButtonWorkWeek: TdxBarLargeButton;
    dxSchedulerWeekView: TdxSchedulerWeekView;
    dxBarLargeButtonWeek: TdxBarLargeButton;
    dxSchedulerMonthView: TdxSchedulerMonthView;
    dxBarLargeButtonMonth: TdxBarLargeButton;
    dxSchedulerTimeGridView: TdxSchedulerTimeGridView;
    dxBarLargeButtonTimeline: TdxBarLargeButton;
    dxSchedulerYearView: TdxSchedulerYearView;
    dxBarLargeButtonYear: TdxBarLargeButton;
    dxSchedulerGanttView: TdxSchedulerGanttView;
    dxBarLargeButtonGanttView: TdxBarLargeButton;
    dxSchedulerAgendaView: TdxSchedulerAgendaView;
    dxBarLargeButtonAgenda: TdxBarLargeButton;
    dxSchedulerGroupByNone: TdxSchedulerGroupByNone;
    dxBarGroupBy: TdxBar;
    dxBarLargeButtonGroupByNone: TdxBarLargeButton;
    dxSchedulerGroupByDate: TdxSchedulerGroupByDate;
    dxBarLargeButtonGroupByDate: TdxBarLargeButton;
    dxSchedulerGroupByResource: TdxSchedulerGroupByResource;
    dxBarLargeButtonGroupByResource: TdxBarLargeButton;
    dxRibbonTabView: TdxRibbonTab;
    dxBarTimeScale: TdxBar;
    dxBarSubItem1: TdxBarSubItem;
    dxSchedulerTimeScale60Minutes: TdxSchedulerTimeScale60Minutes;
    dxBarLargeButton60Minutes: TdxBarLargeButton;
    dxSchedulerTimeScale30Minutes: TdxSchedulerTimeScale30Minutes;
    dxBarLargeButton30Minutes: TdxBarLargeButton;
    dxSchedulerTimeScale15Minutes: TdxSchedulerTimeScale15Minutes;
    dxBarLargeButton15Minutes: TdxBarLargeButton;
    dxSchedulerTimeScale10Minutes: TdxSchedulerTimeScale10Minutes;
    dxBarLargeButton10Minutes: TdxBarLargeButton;
    dxSchedulerTimeScale6Minutes: TdxSchedulerTimeScale6Minutes;
    dxBarLargeButton6Minutes: TdxBarLargeButton;
    dxSchedulerTimeScale5Minutes: TdxSchedulerTimeScale5Minutes;
    dxBarLargeButton5Minutes: TdxBarLargeButton;
    dxSchedulerCompressWeekends: TdxSchedulerCompressWeekends;
    dxBarLayout: TdxBar;
    dxBarLargeButtonCompressWeekends: TdxBarLargeButton;
    dxSchedulerWorkTimeOnly: TdxSchedulerWorkTimeOnly;
    dxBarLargeButtonWorkingHours: TdxBarLargeButton;
    dxSchedulerSnapEventsToTimeSlots: TdxSchedulerSnapEventsToTimeSlots;
    dxBarLargeButtonSnapEventsToTimeSlots: TdxBarLargeButton;
    dxSchedulerDateNavigator: TdxSchedulerDateNavigator;
    dxBarLargeButtonDateNavigator: TdxBarLargeButton;
    dxSchedulerResourcesLayoutEditor: TdxSchedulerResourcesLayoutEditor;
    dxBarLargeButtonResourcesLayoutEditor: TdxBarLargeButton;
    dxSchedulerShowPrintForm: TdxSchedulerShowPrintForm;
    dxRibbonTabFile: TdxRibbonTab;
    dxBarPrint: TdxBar;
    dxBarLargeButtonPrint: TdxBarLargeButton;
    dxSchedulerShowPrintPreviewForm: TdxSchedulerShowPrintPreviewForm;
    dxBarLargeButtonPrintPreview: TdxBarLargeButton;
    dxSchedulerShowPageSetupForm: TdxSchedulerShowPageSetupForm;
    dxBarLargeButtonPageSetup: TdxBarLargeButton;
    dxBarFilterPoTipuStoritve: TdxBar;
    dxBarTipStoritve: TdxBarCombo;
    cbTipBar: TcxBarEditItem;
    IdSchedulerOfThreadDefault1: TIdSchedulerOfThreadDefault;
    mdMiceVrMICEVR_AI: TIntegerField;
    dxBarButton1: TdxBarButton;
    dxBarLargeButtonRefresh: TdxBarLargeButton;
    mdMiceVrKONGRES_NAZIV: TStringField;
    pnlCtrlYearView: TPanel;
    pnlCtrlTimeGridView: TPanel;
    tbPogledTimeView: TcxTrackBar;
    lblTimeViewScroller: TLabel;
    mdMiceVrSTATUS_ID: TIntegerField;
    mdMiceVrSTATUS_NAZIV: TStringField;
    tbPogledYearView: TcxTrackBar;
    lblPogledYearView: TLabel;
    pnlAllSettings: TPanel;
    cbSamoDelovniCas: TcxCheckBox;
    lblSamoDelovniCas: TLabel;
    popupEvent: TPopupMenu;
    pmiUrejanjeStoritve: TMenuItem;
    pmiUrejanjeKongresa: TMenuItem;
    pmiBrisiStoritev: TMenuItem;
    N1: TMenuItem;
    popupScheduler: TPopupMenu;
    pmniNovaStoritev: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    GotoToday1: TMenuItem;
    mdMiceVrPOGODBA_NAZIV: TStringField;
    mdMiceVrSKRBNIK_NAZIV: TStringField;
    mdMiceVrDATUM_OPCIJE: TDateTimeField;
    mdMiceVrPARTNER_NAZIV: TStringField;
    mdMiceVrPARTNER_ID: TIntegerField;
    mdMiceVrPOGODBA_ID: TIntegerField;
    mdMiceVrMICEGL_AI: TIntegerField;
    dxBarButton2: TdxBarButton;
    dxBarLargeButtonEditStoritev: TdxBarLargeButton;
    dxBarLargeButtonEditKongres: TdxBarLargeButton;
    dxBarLargeButton1: TdxBarLargeButton;
    cxBarEditItem1: TcxBarEditItem;
    dxBarLargeButtonKopirajStoritev: TdxBarLargeButton;
    cbDestinacija: TcxBarEditItem;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TcxSchedulerReportLink;
    mdMiceVrSTEVILO: TIntegerField;
    RO_PojdiNaDatum: TROS_L_okno;
    dtGo: TcxDateEdit;
    btGo: TButton;
    btClose: TButton;
    sqlRefresh: TFDQuery;
    tmrRefresh: TTimer;
    sqlPovezaneStoritve: TFDQuery;
    mdMiceVrJE_POVEZANA: TBooleanField;
    procedure btnPrekliciClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbSTRMPropertiesChange(Sender: TObject);
    procedure cbTipBarPropertiesChange(Sender: TObject);
    procedure SchedulerDblClick(Sender: TObject);
    procedure SchedulerDateNavigatorSelectionChanged(Sender: TObject; const AStart, AFinish: TDateTime);
    procedure dxBarLargeButtonNewEventClick(Sender: TObject);
    procedure SchedulerDateNavigatorPeriodChanged(Sender: TObject; const AStart, AFinish: TDateTime);
    procedure SchedulerBeforeDragEvent(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent; X, Y: Integer; var Allow: Boolean);
    procedure SchedulerClick(Sender: TObject);
    procedure dxBarLargeButtonRefreshClick(Sender: TObject);
    procedure SchedulerDBStorageEventModified(Sender: TObject; AEvent: TcxSchedulerEvent; var AHandled: Boolean);
    procedure SchedulerGetEventModernStyleHintInfo(Sender: TObject; AEvent: TcxSchedulerControlEvent; AInfo: TcxSchedulerEventModernStyleHintInfo);
    procedure FormCreate(Sender: TObject);
    procedure dxSchedulerYearViewExecute(Sender: TObject);
    procedure SchedulerMoreEventsButtonClick(Sender: TcxCustomScheduler; var AHandled: Boolean);
    procedure dxSchedulerTimeGridViewExecute(Sender: TObject);
    procedure tbPogledTimeViewPropertiesChange(Sender: TObject);
    procedure SchedulerInitEventImages(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent; AImages: TcxSchedulerEventImages);
    procedure SchedulerViewTypeChanged(Sender: TObject; APrevView, ANewView: TcxSchedulerCustomView);
    procedure tbPogledYearViewPropertiesChange(Sender: TObject);
    procedure cbSamoDelovniCasPropertiesChange(Sender: TObject);
    procedure pmiBrisiStoritevClick(Sender: TObject);
    procedure pmiUrejanjeStoritveClick(Sender: TObject);
    procedure pmiUrejanjeKongresaClick(Sender: TObject);
    procedure SchedulerEnter(Sender: TObject);
    procedure SchedulerExit(Sender: TObject);
    procedure dxBarLargeButtonEditStoritevClick(Sender: TObject);
    procedure dxBarLargeButtonEditKongresClick(Sender: TObject);
    procedure dxBarLargeButtonKopirajStoritevClick(Sender: TObject);
    procedure popupEventPopup(Sender: TObject);
    procedure popupSchedulerPopup(Sender: TObject);
    procedure cbDestinacijaPropertiesChange(Sender: TObject);
    procedure SchedulerDBStorageEventIntersect(Sender: TcxCustomSchedulerStorage; AEvent1, AEvent2: TcxSchedulerEvent; var Allow: Boolean);
    procedure dxBarLargeButtonGotoDateClick(Sender: TObject);
    procedure btCloseClick(Sender: TObject);
    procedure btGoClick(Sender: TObject);
    procedure FormClick(Sender: TObject);
    procedure tmrRefreshTimer(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure SchedulerEventSelectionChanged(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent);
    procedure SchedulerAfterDragEvent(Sender: TcxCustomScheduler; Target: TObject; X, Y: Integer; var Accept: Boolean);
    procedure SchedulerScaleScroll(Sender: TcxCustomScheduler; AStartDateTime, AFinishDateTime: TDateTime);
    procedure SchedulerBeforeSizingEvent(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent; X, Y: Integer; var Allow: Boolean);
    procedure SchedulerAfterSizingEvent(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent; X, Y: Integer; var Accept: Boolean);
    procedure FormHide(Sender: TObject);
    procedure SchedulerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
//    procedure dxSchedulerYearViewExecute(Sender: TObject);
  private
    { Private declarations }
    var
      minSelectedDate, maxSelectedDate: TDateTime;
      FDragOffset : TDateTime;
      SelectedEventID: Integer;
      SelectedResourceID: Integer;
//      SelectedResourceID: TcxSchedulerStorageResourceItem;
      SelectedDay: TDateTime;

      FOldStart, FOldFinish: TDateTime;
      FEditMode: TEditMode;
      FResizeSide: TResizeSide;
      FMouseStartPos: TPoint;  // pozicija miške ob zaèetku resize

      lastCountEvents: Integer;
      lastCreated: TDateTime;
      lastChanged: TDateTime;
    {$IFNDEF PROGRAM_PRODAJA} const g_prio_UrejanjeKongresov = False; {$ENDIF}

    procedure OnNewEvent(AEvent: TcxSchedulerEvent; AIndex: Integer); virtual;
    procedure ReloadEvent (pEventID: Integer);
    procedure DodajEventeIzQuerya(pQuery: TFDQuery);
    procedure VidnostNastavitevVControls();
    function MyMessageDlg(CONST Msg: string; DlgTypt: TmsgDlgType; button: TMsgDlgButtons; Caption: ARRAY OF string; dlgcaption: string): Integer;
    procedure GetVisibleRange(AScheduler: TcxScheduler; out AMinDate, AMaxDate: TDateTime);
    procedure BrisiIzbranoStoritev;
  public
    { Public declarations }
    pPogodbaID: Integer;
    pPogodbaDestinacija: Integer;
    pTipOperacije : integer; //0 = dodajanje, 1 = edit, 2 = copy
    isEdited: Boolean;
    TipPogleda: Integer;  // 0 = plahta dogodkov 1 = plahta enega dogodka
    KongresID: Integer;
    procedure Prikaz;
    procedure NaloziPodatkeIzBaze; overload;
    procedure NaloziPodatkeIzBaze(pStart, pEnd: TDateTime); overload;
  end;

var
  dlgMicePlahta: TdlgMicePlahta;


const
  NullDate = 0.0; // -700000.0;
  fastTimer = 500;
  slowTimer = 20000;

implementation

{$R *.dfm}

uses  {$IFDEF PROGRAM_PRODAJA}
       Globals1, DialogNaborPogodba, DataNaborPogSif,
      {$ELSE}
       Globals,
      {$ENDIF}
      DataMICE, FormStylesRcp, DialogMiceVr, DialogMiceGl, DataSQL, AppGlob, Main;

// Nastavimo lastne dimenzije hinta
constructor TMycxSchedulerEventModernInfoContainer.Create(
  AScheduler: TcxCustomScheduler);
begin
  inherited;
  AutoSize := False;
  Width := 500;
  Height := 200;
end;

//initialization
//  cxSchedulerEventModernInfoContainerClass := TMycxSchedulerEventModernInfoContainer;

type
  TcxSchedulerAccess = class(TcxCustomScheduler);
  TcxSchedulerYearViewAccess = class(TcxSchedulerYearView);

  TcxSchedulerYearViewNavigationAccess = class(TcxSchedulerCustomResourceViewNavigation)
  private
    FCanChangeSelection: Boolean;
    FSaveSelFinish: TDateTime;
    FSaveSelStart: TDateTime;
  end;

// Ne moreš programsko oizbrat enega dneva - ne dela ta funkcionlanost!!!???
procedure SelectDaysInYearView(AScheduler: TcxScheduler; AStart, AFinish: TDateTime; AResource: TcxSchedulerStorageResourceItem);
var
  ANavigation: TcxSchedulerYearViewNavigationAccess;
begin
  if not AScheduler.ViewYear.Active then
    Exit;
  TcxSchedulerAccess(AScheduler).ReplaceSelParams(EncodeDate(2018, 4, 10), EncodeDate(2018, 4, 20), AResource);
  ANavigation := TcxSchedulerYearViewNavigationAccess(TcxSchedulerYearViewAccess(AScheduler.CurrentView).Navigation);
  ANavigation.FCanChangeSelection := True;
  try
    ANavigation.FSaveSelFinish := AFinish;
    ANavigation.FSaveSelStart := AStart;
    AScheduler.CurrentView.LayoutChanged;
  finally
    ANavigation.FCanChangeSelection := False;
  end;
end;

procedure TdlgMicePlahta.btCloseClick(Sender: TObject);
begin
  RO_PojdiNaDatum.Hide;
end;

procedure TdlgMicePlahta.btGoClick(Sender: TObject);
begin
  Scheduler.GoToDate(dtGo.Date);
  RO_PojdiNaDatum.Hide;
end;

procedure TdlgMicePlahta.btnPrekliciClick(Sender: TObject);
begin
  modalResult := mrCancel;
end;

procedure TdlgMicePlahta.cbDestinacijaPropertiesChange(Sender: TObject);
begin
  NaloziPodatkeIzBaze;
end;

procedure TdlgMicePlahta.cbSamoDelovniCasPropertiesChange(Sender: TObject);
begin
  Scheduler.ViewTimeGrid.WorkTimeOnly := cbSamoDelovniCas.Checked;
  Scheduler.ViewDay.WorkTimeOnly := cbSamoDelovniCas.Checked;
end;

procedure TdlgMicePlahta.cbSTRMPropertiesChange(Sender: TObject);
begin
//  NaloziPodatkeIzBaze;
end;

procedure TdlgMicePlahta.cbTipBarPropertiesChange(Sender: TObject);
begin
  NaloziPodatkeIzBaze;
end;

procedure TdlgMicePlahta.FormActivate(Sender: TObject);
begin
  if TipPogleda = 0 then
  begin
    // Da malo prej naredi refresh
    tmrRefresh.Interval := fastTimer;
    tmrRefresh.Enabled := True
  end
    else tmrRefresh.Enabled := False;
end;

procedure TdlgMicePlahta.FormClick(Sender: TObject);
begin
  if RO_PojdiNaDatum.Visible then RO_PojdiNaDatum.Hide;
end;

procedure TdlgMicePlahta.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  modalResult := mrCancel;
end;

procedure TdlgMicePlahta.FormCreate(Sender: TObject);
begin

  cxSchedulerEventModernInfoContainerClass := TMycxSchedulerEventModernInfoContainer;
//  cxSetResourceString(@scxModernStyleHintStart, 'Zaèetek:');
//  cxSetResourceString(@scxModernStyleHintEnd, 'Konec:');
//  cxSetResourceString(@scxModernStyleHintReminder, 'Kongres:');
//  cxSetResourceString(@scxModernStyleHintLocation, 'Lokacija:');

//  cxSetResourceString(@scxModernStyleHintStart, 'Kongres:');
//  cxSetResourceString(@scxModernStyleHintEnd, 'Partner:');
//  cxSetResourceString(@scxModernStyleHintReminder, 'Nosilec:');
//  cxSetResourceString(@scxModernStyleHintLocation, 'Status:');

  cxSetResourceString(@scxModernStyleHintStart, 'Dogodek:');
  cxSetResourceString(@scxModernStyleHintEnd, 'Partner:');
  cxSetResourceString(@scxModernStyleHintLocation, 'Skrbnik pogodbe:');
  cxSetResourceString(@scxModernStyleHintReminder, 'Status:');
//  cxSetResourceString(@scxModernStyleHintResources, 'Št. oseb/stojišè:');

  Scheduler.EventOperations.Deleting := False; // default je false, kontrola g_prio_UrejanjeKongresov; je drugje
//  Scheduler.EventOperations.Moving := g_prio_UrejanjeKongresov;
//  Scheduler.EventOperations.MovingBetweenResources := g_prio_UrejanjeKongresov;

end;

procedure TdlgMicePlahta.FormDeactivate(Sender: TObject);
begin
  tmrRefresh.Enabled := False;
end;

procedure TdlgMicePlahta.FormHide(Sender: TObject);
begin
  tmrRefresh.Enabled := False;
end;

procedure TdlgMicePlahta.FormShow(Sender: TObject);
var
  s: string;
begin
//  minSelectedDate := NullDate;
//  maxSelectedDate := NullDate;
  isEdited := False;
  if TipPogleda = 0 then
  begin
    if cbDestinacija.CurEditValue = Null then cbDestinacija.EditValue := 0;
    if dmMICE.sqlTipPlahta.RecordCount > 0 then
    begin
      cbTipBar.EditValue := dmMICE.sqlTipPlahta.FieldByName('MICE_TIP_ID').AsInteger;
      NaloziPodatkeIzBaze;
    end;
    dxBarFilterPoTipuStoritve.Visible := True;
    Self.Caption := 'Plahta dogodkov';
//    Scheduler.ViewTimeGrid.Active := True;

    // Na plahti vseh dogokov dovolimo premikanje tudi med viri samo, ker imamo izbran ent tip storitev
    Scheduler.EventOperations.Moving := g_prio_UrejanjeKongresov;
    Scheduler.EventOperations.MovingBetweenResources := g_prio_UrejanjeKongresov;
  end else
  begin
    NaloziPodatkeIzBaze;
    dxBarFilterPoTipuStoritve.Visible := False;
    if KongresID > 0 then
    begin
      dmSQL.Query('SELECT MICE_GL.NAZIV AS KONGRES_NAZIV, MICE_GL.DATUM_URA_OD, MICE_GL.DATUM_URA_DO, PARTNER.NAZIV AS PARTNER_NAZIV, MICE_GL.STATUS ' +
            'FROM MICE_GL ' +
            'LEFT JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_GL.PARTNER_ID ' +
            'WHERE MICEGL_AI = ' + IntToStr(KongresID), 'DBRECEPC');
      if not dmSQL.Prazno then
      begin
        Self.Caption := 'Plahta dogodka: ' + UpperCase(dmSQL.SQL.FieldByName('KONGRES_NAZIV').AsString) +
                                  ' • ' + ' poteka od: ' +  FormatDateTime('dd.mm.yyyy hh:nn', dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime) +
                                  ' do ' +  FormatDateTime('dd.mm.yyyy hh:nn', dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime) +
                                  ' • ' + ' Partner: ' + dmSQL.SQL.FieldByName('PARTNER_NAZIV').AsString;
        case dmSQL.SQL.FieldByName('STATUS').AsInteger of
          1: s:= 'Ponudba';
          2: s:= 'V teku';
          3: s:= 'Potrjena';
          4: s:= 'Stornirano';
          else s:= ''
        end;
        if s <> '' then Self.Caption := Self.Caption + ' • ' + ' Status: ' + UpperCase(s);
      end
      else Self.Caption := 'Plahta dogodka';
    end;

    // Premikanje tukaj dovolim ampak ne med viri
    Scheduler.EventOperations.Moving := True;
    Scheduler.EventOperations.MovingBetweenResources := False;

  end;
  tbPogledTimeView.Position := 2; //Pogled Mesec/Dan
  VidnostNastavitevVControls;
  dxBarLargeButtonNewEvent.Enabled := g_prio_UrejanjeKongresov;
  Scheduler.EventOperations.ReadOnly := not g_prio_UrejanjeKongresov;

  if TipPogleda = 0 then
  begin
    tmrRefresh.Interval := fastTimer;
    tmrRefresh.Enabled := True;
  end else
    tmrRefresh.Enabled := False;
end;

procedure TdlgMicePlahta.GetVisibleRange(AScheduler: TcxScheduler; out AMinDate, AMaxDate: TDateTime);
var
  AStart, AEnd: TDateTime;
begin
//  if Scheduler.CurrentView is TcxSchedulerDayView then
//  begin
//    AStart := TcxSchedulerDayViewViewInfo(Scheduler.CurrentView.ViewInfo).VisibleStart;
//    AEnd   := TcxSchedulerDayViewViewInfo(Scheduler.CurrentView.ViewInfo).VisibleFinish;
//  end
//  else if Scheduler.CurrentView is TcxSchedulerWeekView then
//  begin
//    AStart := TcxSchedulerWeekViewViewInfo(Scheduler.CurrentView.ViewInfo).VisibleStart;
//    AEnd   := TcxSchedulerWeekViewViewInfo(Scheduler.CurrentView.ViewInfo).VisibleFinish;
//  end
//  else if Scheduler.CurrentView is TcxSchedulerMonthView then
//  begin
//    AStart := TcxSchedulerMonthViewViewInfo(Scheduler.CurrentView.ViewInfo).VisibleStart;
//    AEnd   := TcxSchedulerMonthViewViewInfo(Scheduler.CurrentView.ViewInfo).VisibleFinish;
//  end;
end;

procedure TdlgMicePlahta.NaloziPodatkeIzBaze;
begin
  NaloziPodatkeIzBaze(0,0);
end;

procedure TdlgMicePlahta.NaloziPodatkeIzBaze(pStart, pEnd: TDateTime);
var
  i: integer;
  AEvent: TcxSchedulerEvent;
  tempDate: TDateTime;
  viri: string;
begin

  // Èe gre za letni pogled naloži podatke za celo leto +- 1 mesec
  if (Scheduler.ViewYear.Active = True) then
  begin
    minSelectedDate := IncMonth(Scheduler.ViewYear.FirstVisibleDate, -1);
    maxSelectedDate := IncMonth(Scheduler.ViewYear.LastVisibleDate, 1);
  end else
  // Èe gre za TimeGrid pogled in ima glavno enoto Leto naloži podatke za celo leto +- 1 mesec
  if ((Scheduler.ViewTimeGrid.Active = True) and (Scheduler.ViewTimeGrid.Scales.MajorUnit = suYear))  then
  begin
    minSelectedDate := IncMonth(Scheduler.ViewTimeGrid.FirstVisibleDate, -1);
    maxSelectedDate := IncMonth(Scheduler.ViewTimeGrid.LastVisibleDate, 1);
  end else
  begin
//  // Èe gre za TimeGrid pogled in ima glavno enoto Mesec naloži podatke za celi mesec +- 1 mesec
//  if ((Scheduler.ViewTimeGrid.Active = True) and (Scheduler.ViewTimeGrid.Scales.MajorUnit = suMonth))  then
//  begin
//    minSelectedDate := Scheduler.ViewTimeGrid.FirstVisibleDate;
//    maxSelectedDate := Scheduler.ViewTimeGrid.LastVisibleDate;
//  end
//  else begin
    // Zaèetni in konèni datum v koledarju na desni strani
    minSelectedDate := Scheduler.DateNavigator.FirstDate;
    maxSelectedDate := Scheduler.DateNavigator.LastDate;
  end;

  // Èe smo dobili skozi parameter pomeni, daje uporabnik scrolla po gridu
  // Prikaz na gridu se lahko razlikuje od datumov v koledarju zato naredimo tukaj korekcijo
  if (pStart > 0) and (pEnd > 0) then
  begin
    if (pStart < minSelectedDate) then minSelectedDate := pStart;
    if (pEnd > maxSelectedDate) then maxSelectedDate := pEnd;
  end;

  if cbTipBar.CurEditValue <> Null then
  begin

    SchedulerDBStorage.BeginUpdate;

    // èe je izbran tip = 0 nastavim na prostor =1, da se izognem napaki, da vir ne obstaja
    if cbTipBar.CurEditValue = 0 then
    begin
      if dmMICE.sqlTipPlahta.RecordCount > 0 then
      begin
        cbTipBar.EditValue := 1;
      end else
      begin
        ShowMessage('NAPAKA! Noben tip storitve, ki bi bil viden na plahti ni nastavljen v nastavitvah.');
        Exit;
      end;
    end;

    if TipPogleda = 0 then  // Pogled po tipu storitve (prostori, gastro,...)
    begin
      // Naložimo Resourse - MICE_VIR
      mdMiceVir.Close;
      mdMiceVir.Open;
      for i := mdMiceVir.RecordCount - 1 downto 0 do
      begin
        mdMiceVir.Delete;
      end;
      mdMiceVir.Refresh;

      // dmMICE.NaloziVir(dmMICE.dsMICE_vr.DataSet.FieldByName('MICE_TIP_ID').AsString, dmMICE.VrniDestinacijoIzStrm(dmMICE.dsMICE_vr.DataSet.FieldByName('STRM_ID').AsInteger));
      dmMICE.NaloziVirZaPlahto(cbTipBar.CurEditValue, cbDestinacija.CurEditValue);
      dmMICE.sqlVirPlahta.First;
//      viri := '';
      while not dmMICE.sqlVirPlahta.Eof do
      begin
        mdMiceVir.Append;
        mdMiceVirID.AsInteger := dmMICE.sqlVirPlahtaMICE_VIR_ID.AsInteger;
        mdMiceVirName.AsString := dmMICE.sqlVirPlahtaNAZIV.AsString;
        mdMiceVirVisible.AsBoolean := True;
        mdMiceVirWorkDays.AsInteger := 127;
  //      mdLokacijeColor.AsInteger :=
        mdMiceVir.Post;

//        if viri <> '' then viri := viri + ',';
//        viri := viri + dmMICE.sqlVirPlahtaMICE_VIR_ID.AsString;
        dmMICE.sqlVirPlahta.Next;
      end;

    // Zberemo dogodke za èasovno obdobje
      dmMICE.sqlSchedDogodki.Close;
      dmMICE.sqlSchedDogodki.ParamByName('MICE_TIP_ID').AsInteger := cbTipBar.CurEditValue;
      dmMICE.sqlSchedDogodki.ParamByName('DATUM_URA_OD').AsDateTime := minSelectedDate;
      dmMICE.sqlSchedDogodki.ParamByName('DATUM_URA_DO').AsDateTime := IncDay(maxSelectedDate, 1);
      dmMICE.sqlSchedDogodki.Active := True;

      //Zapis variabl za Refresh
      sqlRefresh.Close;
      sqlRefresh.ParamByName('MICE_TIP_ID').AsInteger := cbTipBar.CurEditValue;
      sqlRefresh.ParamByName('DATUM_URA_OD').AsDateTime := minSelectedDate;
      sqlRefresh.ParamByName('DATUM_URA_DO').AsDateTime := IncDay(maxSelectedDate, 1);
      sqlRefresh.Active := True;
      lastCountEvents := sqlRefresh.Fields[0].AsInteger;
      lastCreated := sqlRefresh.Fields[1].AsDateTime;
      lastChanged := sqlRefresh.Fields[2].AsDateTime;
      // Ne zapiraj ker jo klièe tmrRefreshTimer in ker je zaprt sproži napako
      //sqlRefresh.Close;

    end
    else if TipPogleda = 1 then // Pogled po enem kongresu - vse storitve ne glede na tip
    begin
      dmMICE.sqlSchedStoritveDogodka.Close;
      dmMICE.sqlSchedStoritveDogodka.ParamByName('MICEGL_AI').AsInteger := KongresID; // cbTipBar.CurEditValue;
      dmMICE.sqlSchedStoritveDogodka.Active := True;

      viri := '';
      if dmMICE.sqlSchedStoritveDogodka.RecordCount > 0 then
      begin
        while not dmMICE.sqlSchedStoritveDogodka.Eof do
        begin
          if dmMICE.sqlSchedStoritveDogodka.FieldByName('MICEVR_AI').AsInteger <> 0 then
          begin
            if viri <> '' then viri := viri + ',';
            viri := viri + dmMICE.sqlSchedStoritveDogodka.FieldByName('MICE_VIR_ID').AsString;
          end;
          dmMICE.sqlSchedStoritveDogodka.Next;
        end;
      end;
      if viri <> '' then
      begin
        dmSQL.Query('SELECT MICE_VIR_ID, MICE_TIP.NAZIV AS NAZIV_TIPA, MICE_VIR.NAZIV FROM MICE_VIR ' +
                    ' LEFT JOIN MICE_TIP ON MICE_VIR.MICE_TIP_ID = MICE_TIP.MICE_TIP_ID ' +
                    ' WHERE MICE_VIR_ID IN (' + viri + ')' +
                    '    OR MICE_VIR_ID IN (SELECT MVP.MICE_VIR_ID FROM MICE_VR_POVEZANE MVP ' +
                    '                       INNER JOIN MICE_VR MV ON MV.MICEVR_AI = MVP.MICEVR_AI ' +
                    '                       WHERE MV.MICEGL_AI = ' + IntToStr(KongresID) + ') ' +
                    ' ORDER BY MICE_VIR.MICE_TIP_ID, MICE_VIR.NAZIV ', 'DBRECEPC');
        if not dmSQL.Prazno then
        begin
          // Naložimo Resourse - MICE_VIR
          mdMiceVir.Close;
          mdMiceVir.Open;
          for i := mdMiceVir.RecordCount - 1 downto 0 do
          begin
            mdMiceVir.Delete;
          end;
          mdMiceVir.Refresh;

          dmSQL.SQL.First;
          while not dmSQL.SQL.Eof do
          begin
            mdMiceVir.Append;
            mdMiceVirID.AsInteger := dmSQL.SQL.FieldByName('MICE_VIR_ID').AsInteger;
            mdMiceVirName.AsString := UpperCase(dmSQL.SQL.FieldByName('NAZIV_TIPA').AsString) + ': ' + dmSQL.SQL.FieldByName('NAZIV').AsString;
            mdMiceVirVisible.AsBoolean := True;
            mdMiceVirWorkDays.AsInteger := 127;
      //      mdLokacijeColor.AsInteger :=
            mdMiceVir.Post;

            dmSQL.SQL.Next;
          end;
        end;
      end;
    end;

    // Poèisti vse evente
    mdMiceVr.Close;
    mdMiceVr.Open;
    for i := mdMiceVr.RecordCount - 1 downto 0 do
    begin
      mdMiceVr.Delete;
    end;
    mdMiceVr.Refresh;

    // Dodaj evente
    if TipPogleda = 0
      then DodajEventeIzQuerya(dmMICE.sqlSchedDogodki)
      else DodajEventeIzQuerya(dmMICE.sqlSchedStoritveDogodka);


    dxBarLargeButtonEditStoritev.Enabled := False; // (SelectedEventID > 0);
    dxBarLargeButtonKopirajStoritev.Enabled := False;
    dxBarLargeButtonEditKongres.Enabled := False; //  (SelectedEventID > 0);


    SchedulerDBStorage.EndUpdate;
    SchedulerDBStorage.FullRefresh;

  end;
end;

procedure TdlgMicePlahta.VidnostNastavitevVControls();
begin
  pnlCtrlYearView.Visible := Scheduler.ViewYear.Active = True; // (Scheduler.CurrentView is TcxSchedulerYearView);
  pnlCtrlTimeGridView.Visible :=  Scheduler.ViewTimeGrid.Active or Scheduler.ViewGantt.Active; //(Scheduler.CurrentView is TcxSchedulerYearView);

  cbSamoDelovniCas.Visible := (Scheduler.ViewGantt.Active) or (Scheduler.ViewDay.Active) or ((Scheduler.ViewTimeGrid.Active) and (Scheduler.ViewTimeGrid.Scales.MinorUnit = suHour));
  lblSamoDelovniCas.Visible := (Scheduler.ViewGantt.Active) or (Scheduler.ViewDay.Active) or ((Scheduler.ViewTimeGrid.Active) and (Scheduler.ViewTimeGrid.Scales.MinorUnit = suHour));

  Scheduler.ViewTimeGrid.WorkTimeOnly := cbSamoDelovniCas.Checked;
  Scheduler.ViewDay.WorkTimeOnly := cbSamoDelovniCas.Checked;
  Scheduler.ViewGantt.WorkTimeOnly := cbSamoDelovniCas.Checked;
  //Scheduler.ViewYear.Propreties.WorkTimeOnly := cbSamoDelovniCas.Checked;
end;

procedure TdlgMicePlahta.DodajEventeIzQuerya(pQuery: TFDQuery);
var
  AEvent: TcxSchedulerEvent;
  i, parentid: Integer;
  fnd: boolean;
begin
  // Samo doda event iz query-ja
  if Assigned(pQuery) and (pQuery.RecordCount> 0) then
  begin

    pQuery.First;
    while not pQuery.Eof do
    begin
      // Kontrola èe obstaja vir za storitev
      fnd := False;
      mdMiceVir.First;
      while not mdMiceVir.Eof do
      begin
        if mdMiceVir.FieldByName('ID').AsInteger = pQuery.FieldByName('MICE_VIR_ID').AsInteger then
        begin
          fnd := True;
          Break;
        end;
        mdMiceVir.Next;
      end;

      // Dodamo samo storitve za ketere obstaja vir
      if fnd then
      begin
        // Poišèemo najprej povezane storitve
        sqlPovezaneStoritve.Close;
        sqlPovezaneStoritve.ParamByName('MICEVR_AI').AsInteger := pQuery.FieldByName('MICEVR_AI').AsInteger;
        sqlPovezaneStoritve.Open;

        // Ta poskrbi, da bo šla zanka vsaj enkrat okrog. Ko je i=0 dodan osnovno storitev, vsak naslednji i je povezana storitev
        for i := 0 to sqlPovezaneStoritve.RecordCount do
        begin

          mdMiceVr.Append;

          mdMiceVrID.AsInteger := pQuery.FieldByName('MICEVR_AI').AsInteger * 100;

          mdMiceVrMICEVR_AI.AsInteger := pQuery.FieldByName('MICEVR_AI').AsInteger;

          mdMiceVrMICEGL_AI.AsInteger := pQuery.FieldByName('MICEGL_AI').AsInteger;
          mdMiceVrKONGRES_NAZIV.AsString := pQuery.FieldByName('KONGRES_NAZIV').AsString;

          mdMiceVrSTATUS_ID.AsInteger := pQuery.FieldByName('STATUS_ID').AsInteger;
          mdMiceVrSTATUS_NAZIV.AsString := pQuery.FieldByName('STATUS_NAZIV').AsString;

          mdMiceVrPOGODBA_ID.AsInteger := pQuery.FieldByName('POGODBA_ID').AsInteger;
          mdMiceVrPOGODBA_NAZIV.AsString := pQuery.FieldByName('POGODBA_NAZIV').AsString;
          mdMiceVrSKRBNIK_NAZIV.AsString := pQuery.FieldByName('SKRBNIK_NAZIV').AsString;
          mdMiceVrDATUM_OPCIJE.AsDateTime := pQuery.FieldByName('DATUM_OPCIJE').AsDateTime;
          mdMiceVrPARTNER_NAZIV.AsString := pQuery.FieldByName('PARTNER_NAZIV').AsString;
          mdMiceVrPARTNER_ID.AsInteger := pQuery.FieldByName('PARTNER_ID').AsInteger;

          mdMiceVrType.AsInteger := 0;
          mdMiceVrStart.AsDateTime := pQuery.FieldByName('DATUM_URA_OD').AsDateTime;
          mdMiceVrFinish.AsDateTime := pQuery.FieldByName('DATUM_URA_DO').AsDateTime;
    //      mdMiceVrOptions.AsInteger := 0;

          // Naziv v trakecu ene storitve na plahti
          mdMiceVrCaption.AsString := pQuery.FieldByName('KONGRES_NAZIV').AsString + ' ' + pQuery.FieldByName('NAZIV').AsString + ' - ' + pQuery.FieldByName('PARTNER_NAZIV').AsString;

          if i = 0 then
          begin
            mdMiceVrResourceID.AsInteger := pQuery.FieldByName('MICE_VIR_ID').AsInteger;
            mdMiceVrJE_POVEZANA.AsBoolean := False;
          end else
          begin
            mdMiceVrID.AsInteger := mdMiceVrID.AsInteger + i;
            mdMiceVrResourceID.AsInteger := sqlPovezaneStoritve.Fields[0].AsInteger; // pQuery.FieldByName('MICE_VIR_ID').AsInteger;
            mdMiceVrJE_POVEZANA.AsBoolean := True;
            sqlPovezaneStoritve.Next;
          end;

          mdMiceVrSTEVILO.AsInteger := pQuery.FieldByName('STEVILO').AsInteger;

          mdMiceVrState.AsInteger := 1;
          mdMiceVrLabelColor.AsInteger := pQuery.FieldByName('BARVA').AsInteger;;

          mdMiceVr.Post;
          OnNewEvent(AEvent, dmMICE.sqlSchedDogodkiMICEVR_AI.AsInteger);

          //if i > 0 then sqlPovezaneStoritve.Next;

        end;
      end;
      pQuery.Next;
    end;

    // Dodano sem ker mi je vsako odpiranje forme poveèevalo število cursorjev na bazi. Ne vem zakaj!!!! ZL 19.8.26
    sqlPovezaneStoritve.Close;
    sqlPovezaneStoritve.Unprepare;

    mdMiceVr.Refresh;
  end;
end;

procedure TdlgMicePlahta.dxBarLargeButtonRefreshClick(Sender: TObject);
begin
  NaloziPodatkeIzBaze;
end;

procedure TdlgMicePlahta.dxBarLargeButtonEditKongresClick(Sender: TObject);
begin
  pmiUrejanjeKongresa.Click;
end;

procedure TdlgMicePlahta.dxBarLargeButtonEditStoritevClick(Sender: TObject);
begin
  pmiUrejanjeStoritve.Click;
end;

procedure TdlgMicePlahta.dxBarLargeButtonGotoDateClick(Sender: TObject);
begin
  dtGO.Date := Date;
  RO_PojdiNaDatum.Show;
end;

procedure TdlgMicePlahta.dxBarLargeButtonKopirajStoritevClick(Sender: TObject);
var
  varCopyData: Variant;
  i: Integer;
begin
  //{$IFDEF PROGRAM_PRODAJA}

  if SelectedEventID > 0 then
  begin
    dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr_edit;
    dlgMiceVr.TipOperacije := 3;

    dmMICE.sqlMICE_vr_edit.Close;
    dmMICE.sqlMICE_vr_edit.ParamByName('MICEVR_AI').AsInteger := SelectedEventID;
    dmMICE.sqlMICE_vr_edit.Active := True;
    if dmMICE.sqlMICE_vr_edit.RecordCount = 1 then
    begin
      dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr_edit;

      varCopyData := VarArrayCreate([0, dmMICE.sqlMICE_vr_edit.FieldCount-1], varVariant);
      for i := 0 to dmMICE.sqlMICE_vr_edit.FieldCount-1 do
      begin
        if dmMICE.sqlMICE_vr_edit.Fields[i].Name = 'sqlMICE_vr_editMICEVR_AI' then varCopyData[i] := -1
        else if dmMICE.sqlMICE_vr_edit.Fields[i].Name = 'sqlMICE_vr_editNAZIV' then varCopyData[i] := 'Kopija ' + dmMICE.sqlMICE_vr_edit.Fields[i].Value
        else varCopyData[i] := dmMICE.sqlMICE_vr_edit.Fields[i].Value;
      end;

      dmMICE.sqlMICE_vr_edit.Append;

      for i := 0 to dmMICE.sqlMICE_vr_edit.FieldCount-1 do
        dmMICE.sqlMICE_vr_edit.Fields[i].Value := varCopyData[i];

      dlgMiceVr.TipOperacije := 1;
      dlgMiceVr.ShowModal;

      if dlgMiceVr.isEdited then ReloadEvent(dmMICE.sqlMICE_vr_edit.FieldByName('MICEVR_AI').AsInteger);
    end;
    dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr;
  end;

  //{$ENDIF}
end;

procedure TdlgMicePlahta.dxBarLargeButtonNewEventClick(Sender: TObject);
var
  i, recid, rowidx, dest: Integer;
  secs, secf: Word;
begin
  {$IFDEF PROGRAM_PRODAJA}

  if Scheduler.SelStart < Date then
  begin
    ShowMessage('Na morete dodajati dogodka/storitve za nazaj!');
    Exit;
  end;

  dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr_edit;
  dlgMiceVr.TipOperacije := 0;

  //Prikažemo najprej iskalnik
  dlgNaborPogodba.izbor := 7; // MICE storitve (MICE_VIR)

  if (TipPogleda = 0) then  // Pogled vseh storitev vseh dogodkov
  begin
    if (cbTipBar.CurEditValue <> Null) and (cbDestinacija.CurEditValue <> Null) then
    begin
      dest := Integer(cbDestinacija.CurEditValue);
      if dest = 0 then //Izbrane so vse destinacije
      begin
        dlgNaborPogodba.pProgramskiWhere := ' AND MVR.MICE_TIP_ID = ' + IntToStr(Integer(cbTipBar.CurEditValue));
        if(Destinacija_prm > 0) then //and (CentralnoUPR_prm = False) then
        begin
          dlgNaborPogodba.pProgramskiWhere := dlgNaborPogodba.pProgramskiWhere + ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID  =  ' + IntToStr(Destinacija_prm) + ') ';
        end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
        begin
          dlgNaborPogodba.pProgramskiWhere := dlgNaborPogodba.pProgramskiWhere + ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) ';
        end;
      end else
      begin
        // Izbrana je ena destinacija
        dlgNaborPogodba.pProgramskiWhere := ' AND MVR.MICE_TIP_ID = ' + IntToStr(Integer(cbTipBar.CurEditValue)) + ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(dest) + ')';
      end;
    end else dlgNaborPogodba.pProgramskiWhere := '';
  end else
  if (TipPogleda = 1) then  // Pogled vseh storitev enega dogodka
  begin
    if (pPogodbaDestinacija > 0) // Na pogodbi je izbrana toèno doloèena destinacija
      then dlgNaborPogodba.pProgramskiWhere := ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(pPogodbaDestinacija) + ') '
      else
    begin
      // Drugaèe omejimo glede na nastavitev v iniju
      if(Destinacija_prm > 0) then // and (CentralnoUPR_prm = False)  then
      begin
        dlgNaborPogodba.pProgramskiWhere :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID = ' + IntToStr(Destinacija_prm) + ') ';
      end else if (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '') and (UrejanjeSamoDolocenihDestinacijSeznam_prm <> '0') then
      begin
        dlgNaborPogodba.pProgramskiWhere :=  ' AND (MVR.DESTINACIJA_ID = 0 OR MVR.DESTINACIJA_ID IN (' + UrejanjeSamoDolocenihDestinacijSeznam_prm + ')) ';
      end
      else dlgNaborPogodba.pProgramskiWhere := '';
    end;
  end;

  dlgNaborPogodba.Sett_NazivForme := 'Storitve dogodka';
  dlgNaborPogodba.Sett_UniqeID := 0;
  dlgNaborPogodba.Sett_TipSeznama := -1; // tukaj ne potrebujemo zadnje izbrane storitve ker samo dodajamo

  //if not Assigned(SelectedResourceID) or (TipPogleda = 1)
  if (SelectedResourceID = 0) or (TipPogleda = 1)
    then dlgNaborPogodba.Sett_TrenutniID := 0
    else dlgNaborPogodba.Sett_TrenutniID := SelectedResourceID;
    //else dlgNaborPogodba.Sett_TrenutniID := SelectedResourceID.ResourceID; //StrToInt(VarToStr(cbTipBar.EditValue));

  dlgNaborPogodba.lblNaslov.Caption := 'Iskanje storitve dogodka';
  dlgNaborPogodba.Caption := dlgNaborPogodba.lblNaslov.Caption;

  dlgNaborPogodba.ShowModal;

  if dlgNaborPogodba.grdw.Controller.SelectedRecords[0] <> nil then
  begin
    if (dlgNaborPogodba.ModalResult = mrOk) and
       (dlgNaborPogodba.grdw.Controller.SelectedRecordCount = 1) then
    begin
      recid := dlgNaborPogodba.grdw.Controller.SelectedRecords[0].Values[0]; // dlgNaborPogodba.grdw.Controller.SelectedRecords[0].RecordIndex;

      // Poišèemo izbrano storitev v bazi in potrebne podatke
      dmMICE.sqlWork.Close;
      //dmMICE.sqlWork.SQL.Text := 'SELECT MICE_VIR_ID, MICE_TIP_ID, NAZIV, CENA, STRM_ID, TARIFA_ID FROM MICE_VIR WHERE MICE_VIR_ID = :MICE_VIR_ID';
      dmMICE.sqlWork.SQL.Text := 'SELECT MV.MICE_VIR_ID, MV.MICE_TIP_ID, MV.NAZIV, CENA, MV.STRM_ID, MV.TARIFA_ID, MT.FAKTURA_DANE, MT.TIP, MV.OPOMBA, MV.OPOMBA2 ' +
                                  'FROM MICE_VIR MV ' +
                                  'LEFT JOIN MICE_TIP MT ON MT.MICE_TIP_ID = MV.MICE_TIP_ID ' +
                                  'WHERE MICE_VIR_ID = :MICE_VIR_ID';

      dmMICE.sqlWork.ParamByName('MICE_VIR_ID').AsInteger := recid;
      dmMICE.sqlWork.Active := True;

      // Izbrana je storitev  -> Prikažemo okno za urejanje
      if dmMICE.sqlWork.RecordCount = 1 then
      begin
        if dmMICE.sqlMICE_vr_edit.Active = False then
        begin
          dmMICE.sqlMICE_vr_edit.ParamByName('MICEVR_AI').AsInteger := 0;
          dmMICE.sqlMICE_vr_edit.Active := True;
        end;

        dmMICE.sqlMICE_vr_edit.Append;
        if TipPogleda = 0
          then dmMICE.sqlMICE_vr_editMICEGL_AI.AsInteger := 0 // Naj sam izbere dmMICE.sqlKongresiAktivniMICEGL_AI.AsInteger; // dmMICE.sqlMICE_glMICEGL_AI.AsInteger;
          else
        begin
          dmMICE.sqlMICE_vr_editMICEGL_AI.AsInteger := KongresID;
        end;

        dmMICE.sqlMICE_vr_editPOGODBA_ID.AsInteger := dmMICE.sqlKongresiAktivniPOGODBA_ID.AsInteger; //  StrToInt(edPogodba_ID.Text);
        dmMICE.sqlMICE_vr_editPARTNER_ID.AsInteger := dmMICE.sqlKongresiAktivniPARTNER_ID.AsInteger;
        dmMICE.sqlMICE_vr_editPLACNIK_ID.AsInteger := dmMICE.sqlKongresiAktivniPLACNIK_ID.AsInteger;
        dmMICE.sqlMICE_vr_editOSEBA_ID.AsInteger := tekocaoseba;
        dmMICE.sqlMICE_vr_editV_UPORABI.AsInteger := 1;
        dmMICE.sqlMICE_vr_editPONUDBA_DANE.AsInteger := 1;
        dmMICE.sqlMICE_vr_editTARIFA_ID.AsInteger := dmMICE.sqlWork.FieldByName('TARIFA_ID').AsInteger;

        dmMICE.sqlMICE_vr_editMICE_VIR_ID.AsInteger := recid;
        dmMICE.sqlMICE_vr_editMICE_TIP_ID.AsInteger :=  dmMICE.sqlWork.FieldByName('MICE_TIP_ID').AsInteger;
        dmMICE.sqlMICE_vr_editSTRM_ID.AsInteger := dmMICE.sqlWork.FieldByName('STRM_ID').AsInteger;

        dmMICE.sqlMICE_vr_editNAZIV.AsString :=  dmMICE.sqlWork.FieldByName('NAZIV').AsString;
        dmMICE.sqlMICE_vr_editKOLICINA.AsInteger := 1;
        dmMICE.sqlMICE_vr_editCENA.AsFloat := dmMICE.sqlWork.FieldByName('CENA').AsFloat;
        dmMICE.sqlMICE_vr_editZNESEK.AsFloat := dmMICE.sqlMICE_vr_editKOLICINA.AsFloat * dmMICE.sqlMICE_vr_editCENA.AsFloat;
        if dmMICE.sqlWork.FieldByName('FAKTURA_DANE').AsInteger > 0
          then dmMICE.sqlMICE_vr_editFAKTURA_DANE.AsInteger := dmMICE.sqlWork.FieldByName('FAKTURA_DANE').AsInteger;

        // Nastavitev obraèunske enote
        if dmMICE.sqlWork.FieldByName('TIP').AsInteger = 1 then dmMICE.sqlMICE_vr_editENOTA.AsString := 'D'
        else if dmMICE.sqlWork.FieldByName('TIP').AsInteger = 2 then dmMICE.sqlMICE_vr_editENOTA.AsString := 'K'
        else if dmMICE.sqlWork.FieldByName('TIP').AsInteger = 3 then dmMICE.sqlMICE_vr_editENOTA.AsString := 'U';

        // Privzete opombe
        if (dmMICE.sqlWork.FieldByName('OPOMBA').AsString <> '') and (dmMICE.sqlWork.FieldByName('OPOMBA').AsString <> '<p>&nbsp;</p>')
          then dmMICE.sqlMICE_vr_editOPOMBA.AsString := dmMICE.sqlWork.FieldByName('OPOMBA').AsString;
        if (dmMICE.sqlWork.FieldByName('OPOMBA2').AsString <> '') and (dmMICE.sqlWork.FieldByName('OPOMBA2').AsString <> '<p>&nbsp;</p>')
          then dmMICE.sqlMICE_vr_editOPOMBA2.AsString := dmMICE.sqlWork.FieldByName('OPOMBA2').AsString;

        dmMICE.sqlWork.Close;

        // Èe gre za take poglede, ki imajo èas nastavi na izbran èas
        if (Scheduler.ViewTimeGrid.Active and (Scheduler.ViewTimeGrid.Scales.MinorUnit = suHour)) or
           (Scheduler.ViewDay.Active) then
        begin
          dmMICE.sqlMICE_vr_editDATUM_URA_OD.AsDateTime := Scheduler.SelStart;
          dmMICE.sqlMICE_vr_editDATUM_URA_DO.AsDateTime := Scheduler.SelFinish;
        end else
        begin
//          // Poišèemo najvišji èas za ta dan in nadaljujemo
//          dmMICE.sqlWork.Close;
//          dmMICE.sqlWork.SQL.Text := 'SELECT MAX(DATUM_URA_DO) FROM MICE_VR WHERE MICEGL_AI = :MICEGL_AI';
//          dmMICE.sqlWork.ParamByName('MICEGL_AI').AsInteger := dmMICE.sqlKongresiAktivniMICEGL_AI.AsInteger; // dmMICE.sqlMICE_glMICEGL_AI.AsInteger;
//          dmMICE.sqlWork.Active := True;
//          secs := SecondOfTheMinute(Scheduler.OptionsView.WorkStart);
//          secf := SecondOfTheMinute(Scheduler.OptionsView.WorkFinish);

          // Drugaèe nastavi na nastavljen delovni èas
          dmMICE.sqlMICE_vr_editDATUM_URA_OD.AsDateTime := (Scheduler.SelStart + Scheduler.OptionsView.WorkStart); //, Scheduler.OptionsView.WorkStart);  // Scheduler.SelStart;
          dmMICE.sqlMICE_vr_editDATUM_URA_DO.AsDateTime := IncDay((Scheduler.SelFinish + Scheduler.OptionsView.WorkFinish), -1); //, Scheduler.OptionsView.WorkFinish);  //IncHour(Scheduler.SelStart, 1);
//          dmMICE.sqlMICE_vr_editDATUM_URA_OD.AsDateTime := Inctime(Scheduler.SelStart, Scheduler.OptionsView.WorkStart);  // Scheduler.SelStart;
//          dmMICE.sqlMICE_vr_editDATUM_URA_DO.AsDateTime := IncHour(Scheduler.SelFinish, Scheduler.OptionsView.WorkFinish);  //IncHour(Scheduler.SelStart, 1);
        end;
        dlgMiceVr.NastaviKolicinoGledeNaTermin;

        dlgMiceVr.pnlKongres.Visible := True;
        if TipPogleda = 0 then
        begin
          dlgMiceVr.cbKongresi.EditValue := Null;
          dlgMiceVr.btDodajKongres.Visible := True;
        end
        else if TipPogleda = 1 then
        begin
          dlgMiceVr.cbKongresi.EditValue := KongresID;
          dlgMiceVr.btDodajKongres.Visible := False;
        end;

//        dlgMiceVr.cbKongresi.EditValue := '';
        dlgMiceVr.ShowModal;

        // Osvežimo v schedulerju, èe je potrdil vnos
        if dlgMiceVr.modalResult = mrOK then
        begin
          if TipPogleda = 0 then
          begin
            SchedulerDBStorage.BeginUpdate;

            if Assigned (dlgMiceVr.dodaniStoritveAi) and (dlgMiceVr.dodaniStoritveAi.Count > 0) then
            begin
              for i := 0 to dlgMiceVr.dodaniStoritveAi.Count - 1 do
              begin
                dmMICE.sqlSchedDogodek.Close;
                dmMICE.sqlSchedDogodek.ParamByName('MICEVR_AI').AsInteger := StrToInt(dlgMiceVr.dodaniStoritveAi[i]); // dmMICE.sqlMICE_vr_editMICEVR_AI.AsInteger;
                dmMICE.sqlSchedDogodek.Active := True;
                DodajEventeIzQuerya(dmMICE.sqlSchedDogodek);
              end;
            end;
            SchedulerDBStorage.EndUpdate;
            SchedulerDBStorage.FullRefresh;
          end else
          if TipPogleda = 1 then NaloziPodatkeIzBaze; // Pri tipu ena naredimo celotno osvežitev, ker itak gre samo za en kongres in ker je potrebna osvežitev virov
          isEdited := True;
        end;
      end;
    end
  end;
  dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr;
  {$ENDIF}
end;

procedure TdlgMicePlahta.dxSchedulerTimeGridViewExecute(Sender: TObject);
begin
  Scheduler.ViewTimeGrid.Active := True;
//  VidnostNastavitevVControls();
end;

procedure TdlgMicePlahta.dxSchedulerYearViewExecute(Sender: TObject);
begin
  Scheduler.ViewYear.Active := True;
//  VidnostNastavitevVControls();
  NaloziPodatkeIzBaze;
end;

//procedure TdlgMicePlahta.dxSchedulerYearViewExecute(Sender: TObject);
//begin
//  Scheduler.ViewYear.Active := True;
////  Scheduler.SelStart := minSelectedDate;
////  Scheduler.SelFinish := maxSelectedDate;
////  SelectDaysInYearView(Scheduler, minSelectedDate, maxSelectedDate, nil);
//end;

procedure TdlgMicePlahta.OnNewEvent(AEvent: TcxSchedulerEvent; AIndex: Integer);
begin

end;

procedure TdlgMicePlahta.pmiBrisiStoritevClick(Sender: TObject);
begin
//  if (SelectedEventID > 0) then
//  begin
//    Scheduler.DeleteSelectedEvents();
//  end;
  BrisiIzbranoStoritev;

  dxBarLargeButtonEditStoritev.Enabled := False;
  dxBarLargeButtonEditKongres.Enabled := False;
  dxBarLargeButtonKopirajStoritev.Enabled := False;

//  if TipPogleda = 1 then NaloziPodatkeIzBaze;

end;

procedure TdlgMicePlahta.pmiUrejanjeKongresaClick(Sender: TObject);
var
  gl_id: Integer;
begin
  if SelectedEventID > 0 then
  begin
    dmSQL.Query('SELECT MICEGL_AI FROM MICE_VR WHERE MICEVR_AI = ' + IntToStr(SelectedEventID), 'DBRECEPC');
    if not dmSQL.Prazno then
    begin
        gl_id := dmSQL.SQL.Fields[0].AsInteger;
        // Preklopi na Dataset za urejanje ene glave dmMICE.sqlMICE_gl_edit
        dmMICE.sqlMICE_gl_edit.Close;
        dmMICE.sqlMICE_gl_edit.ParamByName('MICEGL_AI').AsInteger := gl_id;
        dmMICE.sqlMICE_gl_edit.Active := True;
        dmMice.dsMICE_gl.DataSet := dmMICE.sqlMICE_gl_edit;
        dlgMiceGl.pTipOperacije := 1;
        dlgMiceGl.pVirKlica := 1;
        // Panel za pogodbo skrijemo, ker tu poznamo pogodbo
        dlgMiceGl.pnlPogodba.Visible := False;
        dlgMiceGl.ShowModal;

        if dlgMiceGl.isEdited then
        begin
          //naredi reload vse eventov, ki se jih tièe ta glava
          dmSQL.SQL.Close;
          dmSQL.Query('SELECT MICEVR_AI FROM MICE_VR WHERE MICEGL_AI = ' + IntToStr(gl_id), 'DBRECEPC');
          if not dmSQL.Prazno then
          begin
            dmSQL.SQL.First;
            while not dmSQL.SQL.Eof do
            begin
              ReloadEvent(dmSQL.SQL.Fields[0].AsInteger);
              dmSQL.SQL.Next;
            end;
          end;
          dmSQL.SQL.Close;
          isEdited := True;
        end;
    end;
  end;
end;

procedure TdlgMicePlahta.pmiUrejanjeStoritveClick(Sender: TObject);
begin
  if SelectedEventID > 0 then
  begin
    dmMICE.sqlMICE_vr_edit.Close;
    dmMICE.sqlMICE_vr_edit.ParamByName('MICEVR_AI').AsInteger := SelectedEventID;
    dmMICE.sqlMICE_vr_edit.Active := True;
    if dmMICE.sqlMICE_vr_edit.RecordCount = 1 then
    begin
      dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr_edit;
      dlgMiceVr.TipOperacije := 1;
      dlgMiceVr.ShowModal;
      if dlgMiceVr.isEdited then ReloadEvent(SelectedEventID);
    end;
  end;
end;

procedure TdlgMicePlahta.popupEventPopup(Sender: TObject);
begin
  if g_prio_UrejanjeKongresov then
  begin
    pmiUrejanjeStoritve.Caption := 'Urejanje storitve';
    pmiUrejanjeKongresa.Caption := 'Urejanje dogodka';;
  end else
  begin
    pmiUrejanjeStoritve.Caption := 'Prikaži storitev';
    pmiUrejanjeKongresa.Caption := 'Prikaži dogodek';
  end;
  pmiBrisiStoritev.Enabled := g_prio_UrejanjeKongresov;
end;

procedure TdlgMicePlahta.popupSchedulerPopup(Sender: TObject);
begin
  pmniNovaStoritev.Enabled := g_prio_UrejanjeKongresov;
end;

procedure TdlgMicePlahta.ReloadEvent (pEventID: Integer);
var
  i: Integer;
begin
  SchedulerDBStorage.BeginUpdate;

  mdMiceVr.First;
  while not mdMiceVr.Eof do
  begin
    if mdMiceVrMICEVR_AI.AsInteger = pEventID then
    begin
      mdMiceVr.Delete;
      //Break; NE NAREDIMO BREAK TA POBRIŠE TUDI POVEZANE
    end else mdMiceVr.Next;
  end;

  dmMICE.sqlSchedDogodek.Close;
  dmMICE.sqlSchedDogodek.ParamByName('MICEVR_AI').AsInteger := pEventID;
  dmMICE.sqlSchedDogodek.Active := True;
  DodajEventeIzQuerya(dmMICE.sqlSchedDogodek);

//  SchedulerDBStorage.PostEvents;

  SchedulerDBStorage.EndUpdate;
  SchedulerDBStorage.FullRefresh;

//  Scheduler.Repaint;
end;

procedure TdlgMicePlahta.SchedulerAfterDragEvent(Sender: TcxCustomScheduler; Target: TObject; X, Y: Integer; var Accept: Boolean);
var
  AEvent: TcxSchedulerControlEvent;
  NewResourceID: Variant;
  NewStart, NewFinish: TDateTime;
  Duration: Integer;
begin
  Accept := True; // privzeto ne
  try
    // Izklopimo refresh
    tmrRefresh.Enabled := False;

      // premika se lahko samo en event naenkrat
    if TcxScheduler(Sender).SelectedEventCount > 0 then
    begin
      AEvent := TcxScheduler(Sender).SelectedEvents[0];

      if TcxScheduler(Sender).CurrentView.HitTest.HitAtResource then
        NewResourceID := TcxScheduler(Sender).CurrentView.HitTest.Resource.ResourceID
      else
        NewResourceID := AEvent.ResourceID; // èe ni toèno na resource, ga tretiramo kot istega

      // Zgodil se je premik med viri
      if AEvent.ResourceID <> NewResourceID then
      begin
        // Kontrola èe je povezana storitev na ciljnem viru
        dmSQL.SQL.Close;
        dmSQL.Query('SELECT * FROM MICE_VR_POVEZANE WHERE MICEVR_AI = ' + IntToStr(SelectedEventID) + ' AND MICE_VIR_ID = ' + IntToStr(NewResourceID), 'DBRECEPC');
        if not dmSQL.Prazno then
        begin
          ShowMessage('Ne morete premakniti storitve na vir kjer se že nahaja povezana storitev! Najprej odstranite povezano storitev.');
          Accept := False;
        end else
        begin
          // Kaj se updejta, èe se premiakmo med viri:
          //  -	Nov zaèetek in konec, èe smo spremenili datum.
          //  -	Novo ime storitve, èe smo zamenjali prostor:
          //  -	Novo Stroškovno mesto, èe smo spremenili prostor.
          //  -	Lokacija se briše (izberemo novo roèno)
          //  -	Cena se briše (zapišemo roèno na novo)
          //  -	Partner in Plaènik se prepiše.
          dmMICE.sqlMICE_vr_edit.Close;
          dmMICE.sqlMICE_vr_edit.ParamByName('MICEVR_AI').AsInteger := SelectedEventID;
          dmMICE.sqlMICE_vr_edit.Active := True;
          if dmMICE.sqlMICE_vr_edit.RecordCount = 1 then
          begin

            if TcxScheduler(Sender).CurrentView.HitTest.HitAtTime then
            begin
              // trajanje v minutah
              Duration := MinutesBetween(AEvent.Finish, AEvent.Start);
              // NOVI zaèetek = èas na drop mestu odštet za offset kjer je kliknil z miško (ker drugaèe je spustil tam kjer je miška)
              NewStart := TcxScheduler(Sender).CurrentView.HitTest.Time - FDragOffset;
              if Frac(NewStart) = 0 then
                NewStart := Trunc(NewStart) + Frac(AEvent.Start);
              // trajanje dogodka ostane enako kot prej
              NewFinish := IncMinute(NewStart, Duration);

              dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr_edit;

              dmMICE.sqlMICE_vr_edit.Edit;
              dmMICE.sqlMICE_vr_editDATUM_URA_OD.AsDateTime := NewStart; // AEvent.Start + cas_zac;
              dmMICE.sqlMICE_vr_editDATUM_URA_DO.AsDateTime := NewFinish; //AEvent.Finish + cas_kon;
              dmMICE.sqlMICE_vr_editMICE_VIR_ID.AsInteger := NewResourceID;
              dmMICE.sqlMICE_vr_editSTRM_ID.AsInteger := 0;
              dmMICE.sqlMICE_vr_editLOKACIJA_NAZIV.AsString := '';
              dmMICE.sqlMICE_vr_editCENA.AsFloat := 0;
              dmMICE.sqlMICE_vr_editPOPUST_PROCENT.AsFloat := 0;
              dmMICE.sqlMICE_vr_editPOPUST_ZNESEK.AsFloat := 0;
              dmMICE.sqlMICE_vr_editZNESEK.AsFloat := 0;

              dlgMiceVr.TipOperacije := 1;
              dlgMiceVr.ShowModal;
              if dlgMiceVr.isEdited
                then Accept := True
                else Accept := False;

            end;
          end;
        end;
        dmSQL.SQL.Close;
      end;
    end;
  finally
    FEditMode := emNone;
    tmrRefresh.Interval := fastTimer;
    // Timer vklapljamo samo te Plahto dogodkov
    if TipPogleda = 0 then tmrRefresh.Enabled := True;
  end;
end;

procedure TdlgMicePlahta.SchedulerAfterSizingEvent(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent; X, Y: Integer; var Accept: Boolean);
var
  NewStart, NewFinish: TDateTime;
  MinDur: TDateTime;
  MouseEndPos: TPoint;
begin
  Accept := True;
  if AEvent = nil then Exit;


  MinDur := EncodeTime(0, 15, 0, 0); // minimalna dolžina 15 min
  MouseEndPos := Mouse.CursorPos;

  // doloèimo katero stran vleèe uporabnik
  if FResizeSide = rsNone then
  begin
    if AEvent.Start <> FOldStart then
      FResizeSide := rsStart
    else if AEvent.Finish <> FOldFinish then
      FResizeSide := rsFinish;
  end;

  // Pri premiku na koncu naredimo eno malo korekcijo. Problem je v tem da pri potegu na kocu taska levo/desno vrne datum od naslednjega kvadrateka(dneva)
  // Z pozicijo miške ugotovimo èe je bil narejen premik.
  // korekcija se naredit tako da odštejem 15 min in naredim trunc da dobim celi dan. Pravi èas se prišteje pozneje.
  if (FResizeSide = rsFinish) and (
      (Scheduler.ViewTimeGrid.Scales.MajorUnit = suWeek) or
      (Scheduler.ViewTimeGrid.Scales.MajorUnit = suMonth) or
      (Scheduler.ViewTimeGrid.Scales.MajorUnit = suYear)) then
  begin
    if (MouseEndPos.X <> FMouseStartPos.X) and (Frac(AEvent.Finish) = 0)
      then AEvent.Finish := Trunc(AEvent.Finish - MinDur); //EncodeTime(0,1,0,0));
  end;

  case FResizeSide of
    rsStart:
      begin
        // ohrani uro
        if Frac(AEvent.Start) = 0 then
          AEvent.Start := Trunc(AEvent.Start) + Frac(FOldStart);
        // minimalna dolžina
        if AEvent.Start >= FOldFinish then
          AEvent.Start := FOldFinish - MinDur;
      end;
    rsFinish:
      begin
        // ohrani uro
        if Frac(AEvent.Finish) = 0 then
          AEvent.Finish := Trunc(AEvent.Finish) + Frac(FOldFinish);
        // minimalna dolžina
        if AEvent.Finish <= FOldStart then
          AEvent.Finish := FOldStart + MinDur;
      end;
  end;

  FEditMode := emNone;
  FResizeSide := rsNone;

end;

procedure TdlgMicePlahta.SchedulerBeforeDragEvent(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent; X, Y: Integer; var Allow: Boolean);
begin
  if TcxScheduler(Sender).CurrentView.HitTest.HitAtEvent then
  begin
    if not VarIsNull(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI')) then
    begin
      if VarAsType(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI'), varInteger) then
      begin
        //Dobimo ID iz custom polja, ker je TcxScheduler(Sender).CurrentView.HitTest.Event.ID vraèal napaèen ID
        SelectedEventID := VarAsType(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI'), varInteger);
        // Povezane storitve ne dovolim premikat
        if VarAsType(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('JE_POVEZANA'), varBoolean) = True
          then Allow := False;
      end;
    end;
    // shrani stare vrednosti pred premikom
    FOldStart := AEvent.Start;
    FOldFinish := AEvent.Finish;
//    FEditMode := emDrag;
  end;
  if TcxScheduler(Sender).CurrentView.HitTest.HitAtResource then
  begin
    SelectedResourceID := TcxScheduler(Sender).CurrentView.HitTest.Resource.ResourceID;
  end;

  if TcxScheduler(Sender).CurrentView.HitTest.HitAtEvent then
    FDragOffset := TcxScheduler(Sender).CurrentView.HitTest.Time - AEvent.Start; // globalna spremenljivka

  // V katerih pogledih ne dovolimo premikanja
  if Allow then
  begin
    if (Scheduler.ViewAgenda.Active) or
       (Scheduler.ViewTimeGrid.Active and (Scheduler.ViewTimeGrid.Scales.MajorUnit = suYear)) then Allow := False;
  end;

  if Allow then
    FEditMode := emDrag
  else
    FEditMode := emNone;
end;

procedure TdlgMicePlahta.SchedulerBeforeSizingEvent(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent; X, Y: Integer; var Allow: Boolean);
begin
  Allow := True;
  FEditMode := emResize;
  FOldStart := AEvent.Start;
  FOldFinish := AEvent.Finish;

  // Refresh da bo SelectedResourceID pravi za SchedulerDBStorageEventModified
  if not VarIsNull(AEvent.ResourceID)
    then SelectedResourceID := VarAsType(AEvent.ResourceID, varInteger);

  // Ker nimamo HitCode, doloèimo "ResizeSide" kasneje v AfterSizingEvent po primerjavi Start/Finish
  FResizeSide := rsNone;
  FMouseStartPos := Mouse.CursorPos; // shrani screen pozicijo

  // V katerih pogledih ne dovolimo premikanja
  if Allow then
  begin
    if (Scheduler.ViewAgenda.Active) or
       (Scheduler.ViewTimeGrid.Active and (Scheduler.ViewTimeGrid.Scales.MajorUnit = suYear)) then Allow := False;
  end;
end;

procedure TdlgMicePlahta.SchedulerClick(Sender: TObject);
var v: Boolean;
begin
  if RO_PojdiNaDatum.Visible then RO_PojdiNaDatum.Hide;
  if TcxScheduler(Sender).CurrentView.HitTest.HitAtEvent then
  begin
    if not VarIsNull(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI')) then
    begin
      if VarAsType(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI'), varInteger) then
      begin
        //Dobimo ID iz custom polja, ker je TcxScheduler(Sender).CurrentView.HitTest.Event.ID vraèal napaèen ID
        SelectedEventID := VarAsType(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI'), varInteger);
        v := (SelectedEventID > 0);
      end;
    end;
  end;
  if TcxScheduler(Sender).CurrentView.HitTest.HitAtResource then
  begin
    SelectedResourceID := TcxScheduler(Sender).CurrentView.HitTest.Resource.ResourceID;
  end;
  dxBarLargeButtonEditStoritev.Enabled := g_prio_UrejanjeKongresov and v;
  dxBarLargeButtonEditKongres.Enabled := g_prio_UrejanjeKongresov and v;
  dxBarLargeButtonKopirajStoritev.Enabled := g_prio_UrejanjeKongresov and v;
//  SelectedDay := TcxScheduler(Sender).CurrentView.HitTest.h;
end;

procedure TdlgMicePlahta.SchedulerDateNavigatorPeriodChanged(Sender: TObject; const AStart, AFinish: TDateTime);
begin
//  minSelectedDate := AStart;
//  maxSelectedDate := AFinish;

 if Self.Visible then NaloziPodatkeIzBaze;
end;

procedure TdlgMicePlahta.SchedulerDateNavigatorSelectionChanged(Sender: TObject; const AStart, AFinish: TDateTime);
begin
//  NaloziPodatkeIzBaze;
end;

procedure TdlgMicePlahta.SchedulerDblClick(Sender: TObject);
var id: Integer;
begin
  if RO_PojdiNaDatum.Visible then RO_PojdiNaDatum.Hide;
  if TcxScheduler(Sender).CurrentView.HitTest.HitAtEvent then
  begin
    if not VarIsNull(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI')) then
    begin
      if VarAsType(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI'), varInteger) then
      begin
        //Dobimo ID iz custom polja, ker je TcxScheduler(Sender).CurrentView.HitTest.Event.ID vraèal napaèen ID
        id := VarAsType(TcxScheduler(Sender).CurrentView.HitTest.Event.GetCustomFieldValueByName('MICEVR_AI'), varInteger);
        dmMICE.sqlMICE_vr_edit.Close;
        dmMICE.sqlMICE_vr_edit.ParamByName('MICEVR_AI').AsInteger := id;
        dmMICE.sqlMICE_vr_edit.Active := True;
        if dmMICE.sqlMICE_vr_edit.RecordCount = 1 then
        begin
          dmMICE.dsMICE_vr.DataSet := dmMICE.sqlMICE_vr_edit;
          dlgMiceVr.TipOperacije := 1;
          dlgMiceVr.ShowModal;
          if dlgMiceVr.isEdited then ReloadEvent(id);
        end;
      end;
    end;
  end;
end;

procedure TdlgMicePlahta.SchedulerDBStorageEventIntersect(Sender: TcxCustomSchedulerStorage; AEvent1, AEvent2: TcxSchedulerEvent; var Allow: Boolean);
//var
//  ev1id, ev2id: integer;
//  p1, p2: Boolean;
begin
// ZACIKLA SE. NE VEM ZAKAJ.
//  ev1id := VarAsType(AEvent1.GetCustomFieldValueByName('MICEVR_AI'), varInteger);
//  ev2id := VarAsType(AEvent2.GetCustomFieldValueByName('MICEVR_AI'), varInteger);
//
//  if ev1id <> ev2id then
//  begin
//    if MessageDlg('Na tem mestu že obstaja druga storitev!' + sLineBreak + sLineBreak +
//                    'Ali ste preeprièani, da želite premakniti storitev?', mtWarning,[mbYes,mbNo],0) = mrYes
//    then Allow := True
//    else Allow := False;
//  end else
//  begin
//    // V tem primeru gre zagotovo za povezano storitev
//    p1 := VarAsType(AEvent1.GetCustomFieldValueByName('JE_POVEZANA'), varBoolean);
//    p2 := VarAsType(AEvent2.GetCustomFieldValueByName('JE_POVEZANA'), varBoolean);
//    if (p1 = False)  and (p2 = True) then
//    begin
//      Allow := False;
//      ShowMessage('Ne morete premaknit v vir, ki je nastavljen kot povezana storitev!' + sLineBreak + sLineBreak +
//                  'Najprej odstranite povezano storitev');
//    end;
//
//  end;

end;

procedure TdlgMicePlahta.SchedulerDBStorageEventModified(Sender: TObject; AEvent: TcxSchedulerEvent; var AHandled: Boolean);
var
  i, resID: integer;
  dmSQLupd: TdmSQL;
  dmSqlCheckVir, dmSqlEventStoritev: TdmSQL;
  s: string;
  NewStart, NewFinish: TDateTime;
begin
  resID := VarAsType(AEvent.ResourceID, varInteger);
  if not VarIsNull(AEvent.GetCustomFieldValueByName('MICEVR_AI'))
    then SelectedEventID := VarAsType(AEvent.GetCustomFieldValueByName('MICEVR_AI'), varInteger);

  // Premik znotraj enega vira
  if resID = SelectedResourceID  then
  begin

    dmSqlCheckVir := nil;
    dmSqlEventStoritev := nil;
    dmSQLupd := nil;

    try

      // Izklopimo refresh
      tmrRefresh.Enabled := False;

      if FEditMode = emDrag then
      begin
        NewStart := AEvent.Start;
        NewFinish := FOldFinish + (NewStart - FOldStart);

        // ohrani ure, èe MonthView odreže na 00:00
        if Frac(NewStart) = 0 then NewStart := Trunc(NewStart) + Frac(FOldStart);
        if Frac(NewFinish) = 0 then NewFinish := Trunc(NewFinish) + Frac(FOldFinish);

        AEvent.Start := NewStart;
        AEvent.Finish := NewFinish;
      end else
      begin
        NewStart := AEvent.Start;
        NewFinish := AEvent.Finish;
      end;

      FEditMode := emNone;

      dmSqlCheckVir := TdmSQL.Create(Self);
      dmSqlCheckVir.Query('SELECT * FROM MICE_VIR WHERE MICE_VIR_ID = ' + IntToStr(resID), 'DBRECEPC');

      dmMICE.sqlWork.Close;
      dmMICE.sqlWork.SQL.Text := 'UPDATE MICE_VR SET DATUM_URA_OD = :DATUM_URA_OD, DATUM_URA_DO = :DATUM_URA_DO, DATUM_SPREMEMBE = :DATUM_SPREMEMBE, SPREMENIL_ID = :SPREMENIL_ID, STRM_ID = :STRM_ID WHERE MICEVR_AI = :MICEVR_AI';    //, MICE_VIR_ID = :MICE_VIR_ID
      dmMICE.sqlWork.ParamByName('DATUM_URA_OD').AsDateTime := NewStart;
      dmMICE.sqlWork.ParamByName('DATUM_URA_DO').AsDateTime := NewFinish;
      dmMICE.sqlWork.ParamByName('DATUM_SPREMEMBE').AsDateTime := Now;
      dmMICE.sqlWork.ParamByName('SPREMENIL_ID').AsInteger := tekocaoseba;
      dmMICE.sqlWork.ParamByName('STRM_ID').AsInteger := dmSqlCheckVir.SQL.FieldByName('STRM_ID').AsInteger; // sqlCheck.FieldByName('STRM_ID').AsInteger;
      dmMICE.sqlWork.ParamByName('MICEVR_AI').AsInteger := SelectedEventID; // AEvent.ID;
      //dmMICE.sqlWork.ParamByName('MICE_VIR_ID').AsInteger := AEvent.ResourceID;    // Komentirano, ker èe premakneš povezano storitev ti nastavi vir od povezane in pokvari glavno stor.
      dmMICE.sqlWork.ExecSQL;

      // Najdemo posodobljeno storitev z vsemi podatki
      dmSqlEventStoritev := TdmSQL.Create(Self);
      dmSqlEventStoritev.Query('SELECT * FROM MICE_VR WHERE MICEVR_AI = ' + IntToStr(SelectedEventID), 'DBRECEPC');

      //Popravi konèni / zaèetni datum  glave glede na storitev
      dmSQL.Query('SELECT DATUM_URA_OD, DATUM_URA_DO FROM MICE_GL WHERE MICEGL_AI = ' + dmSqlEventStoritev.SQL.FieldByName('MICEGL_AI').AsString, 'DBRECEPC');
      if not dmSQL.Prazno then
      begin
        if (dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime > dmSqlEventStoritev.SQL.FieldByName('DATUM_URA_OD').AsDateTime) or
           (dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime < dmSqlEventStoritev.SQL.FieldByName('DATUM_URA_DO').AsDateTime) then
        begin
          if MessageDlg('Zaèetni/konèni èas storitve je izven okvirjev èasa glave dogodka!' + sLineBreak + sLineBreak +
                      'Ali želite premakniti èase v glavi dogodka, da se ujema s èasom storitve?', mtWarning,[mbYes,mbNo],0) = mrYes then
          begin
            dmSQLupd := TdmSQL.Create(Self);
            if (dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime > dmSqlEventStoritev.SQL.FieldByName('DATUM_URA_OD').AsDateTime)  then
              dmSQLupd.Exec('UPDATE MICE_GL SET DATUM_URA_OD = ' + FormatSQLDateTime(dmSqlEventStoritev.SQL.FieldByName('DATUM_URA_OD').AsDateTime) + ' WHERE MICEGL_AI = ' + dmSqlEventStoritev.SQL.FieldByName('MICEGL_AI').AsString, 'DBRECEPC');

            if (dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime < dmSqlEventStoritev.SQL.FieldByName('DATUM_URA_DO').AsDateTime)  then
              dmSQLupd.Exec('UPDATE MICE_GL SET DATUM_URA_DO = ' + FormatSQLDateTime(dmSqlEventStoritev.SQL.FieldByName('DATUM_URA_DO').AsDateTime) + ' WHERE MICEGL_AI = ' + dmSqlEventStoritev.SQL.FieldByName('MICEGL_AI').AsString, 'DBRECEPC');
          end;
        end;
      end;

      isEdited := True;

      // Refresh povezanih
//      SchedulerDBStorage.BeginUpdate;
      mdMiceVr.First;
      while not mdMiceVr.Eof do
      begin
        if (mdMiceVrMICEVR_AI.AsInteger = SelectedEventID) then //and (mdMiceVrJE_POVEZANA.AsBoolean = True) odstranjeno da osveži tudi povezane
        begin
          mdMiceVr.Edit;
//          mdMiceVrStart.AsDateTime := AEvent.Start + NewStart;
//          mdMiceVrFinish.AsDateTime := AEvent.Finish + NewFinish;
          mdMiceVrStart.AsDateTime := NewStart;
          mdMiceVrFinish.AsDateTime := NewFinish;
          mdMiceVr.Post;
        end;
        mdMiceVr.Next;
      end;
//      SchedulerDBStorage.EndUpdate;
//      SchedulerDBStorage.FullRefresh;
      TThread.ForceQueue(nil,
                          procedure
                          begin
                            if not (csDestroying in ComponentState) then
                              SchedulerDBStorage.FullRefresh;
                          end);

    finally
      FreeAndNil(dmSqlCheckVir);
      FreeAndNil(dmSqlEventStoritev);
      FreeAndNil(dmSQLupd);

      tmrRefresh.Interval := fastTimer;
      // Timer vklapljamo samo te Plahto dogodkov
      if TipPogleda = 0 then tmrRefresh.Enabled := True;
    end;

  end else
  // Premik med viri
  begin
    // Zaradi kontrol je to premaknjeno v SchedulerAfterDragEvent
  end;

end;

procedure TdlgMicePlahta.SchedulerEnter(Sender: TObject);
begin
//  dxBarLargeButtonEditStoritev.Enabled :=  (SelectedEventID > 0);
//  dxBarLargeButtonEditKongres.Enabled :=  (SelectedEventID > 0);
end;

procedure TdlgMicePlahta.SchedulerEventSelectionChanged(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent);
var v:Boolean;
begin
  if AEvent <> nil then
  begin
    SelectedEventID := VarAsType(AEvent.GetCustomFieldValueByName('MICEVR_AI'), varInteger);
//    SelectedResourceID := AEvent.ResourceID;
  end;
//  SelectedResourceID := AEvent.ResourceID;
  v := (SelectedEventID > 0);
  if TcxScheduler(Sender).CurrentView.HitTest.HitAtResource
    then SelectedResourceID := TcxScheduler(Sender).CurrentView.HitTest.Resource.ResourceID;
  //SelectedResourceID := StrToIntDef(AEvent.ResourceID, 0);
  dxBarLargeButtonEditStoritev.Enabled := g_prio_UrejanjeKongresov and v;
  dxBarLargeButtonEditKongres.Enabled := g_prio_UrejanjeKongresov and v;
  dxBarLargeButtonKopirajStoritev.Enabled := g_prio_UrejanjeKongresov and v;
end;

procedure TdlgMicePlahta.SchedulerExit(Sender: TObject);
begin
//  dxBarLargeButtonEditStoritev.Enabled :=  (SelectedEventID > 0);
//  dxBarLargeButtonEditKongres.Enabled :=  (SelectedEventID > 0);
end;

procedure TdlgMicePlahta.SchedulerGetEventModernStyleHintInfo(Sender: TObject; AEvent: TcxSchedulerControlEvent; AInfo: TcxSchedulerEventModernStyleHintInfo);
var
  t: string;
  d: TDateTime;
begin

  AInfo.ShowLocation := True;
  AInfo.ShowFinish := True;
  AInfo.ShowReminder := True;
  AInfo.ShowStart := True;
  AInfo.ShowTaskComplete := False;


  // Po dogovoru 18.8.24
  AInfo.Caption := 'Pogodba št.' + IntToStr(AEvent.GetCustomFieldValueByName('POGODBA_ID')) + ' - ' +
                    Trim(AEvent.GetCustomFieldValueByName('POGODBA_NAZIV')) + ' (št. oseb/stojišè: ' + IntToStr(AEvent.GetCustomFieldValueByName('STEVILO')) + ')';

  // To je v FormCreate
//  cxSetResourceString(@scxModernStyleHintStart, 'Dogodek:');
//  cxSetResourceString(@scxModernStyleHintEnd, 'Partner:');
//  cxSetResourceString(@scxModernStyleHintLocation, 'Skrbnik pogodbe:');
//  cxSetResourceString(@scxModernStyleHintReminder, 'Status:');

  AInfo.Start := Trim(AEvent.GetCustomFieldValueByName('KONGRES_NAZIV'));
  t := Trim(AEvent.GetCustomFieldValueByName('PARTNER_NAZIV'));
  if Length(t) > 50 then t := t.Substring(0, 46) + '...';
  AInfo.Finish := t; // Trim(IntToStr(AEvent.GetCustomFieldValueByName('PARTNER_ID')) + ' - ' + AEvent.GetCustomFieldValueByName('PARTNER_NAZIV'));
  AInfo.Location := Trim(AEvent.GetCustomFieldValueByName('SKRBNIK_NAZIV'));
  if AEvent.GetCustomFieldValueByName('STATUS_ID') = 1 then
  begin
    if AEvent.GetCustomFieldValueByName('DATUM_OPCIJE') <> Null then
    begin
      try
        // Èe uspe pretvorit datum opcije ga izpiši
        d := VarToDateTime(AEvent.GetCustomFieldValueByName('DATUM_OPCIJE'));
        AInfo.Reminder := UpperCase(AEvent.GetCustomFieldValueByName('STATUS_NAZIV')) + ' (Opcija do: ' + DateTimeToStr(AEvent.GetCustomFieldValueByName('DATUM_OPCIJE')) + ')'
      except
        AInfo.Reminder := AEvent.GetCustomFieldValueByName('STATUS_NAZIV');
      end;
    end else AInfo.Reminder := AEvent.GetCustomFieldValueByName('STATUS_NAZIV');
  end else
  begin
    AInfo.Reminder := AEvent.GetCustomFieldValueByName('STATUS_NAZIV');
  end;
//  AInfo.TaskComplete := AEvent.GetCustomFieldValueByName('STEVILO');

  // V Reminder zapišemo naziv kongresa - prevod labele je v create od forme
  //  AInfo.Reminder := AEvent.GetCustomFieldValueByName('KONGRES_NAZIV') + ' (Status: ' + AEvent.GetCustomFieldValueByName('STATUS_NAZIV') + ')';
end;

procedure TdlgMicePlahta.SchedulerInitEventImages(Sender: TcxCustomScheduler; AEvent: TcxSchedulerControlEvent; AImages: TcxSchedulerEventImages);
var
  iconID, ai: Integer;
  statusID: Variant;
  je_povezan: Boolean;
begin
  // for a global scope the image index might be initialized at a higher application level
  iconID := 0;
  statusID := AEvent.GetCustomFieldValueByName('STATUS_ID');
  ai := AEvent.GetCustomFieldValueByName('MICEVR_AI'); //  mdMiceVrMICEVR_AI.AsInteger
  je_povezan := AEvent.GetCustomFieldValueByName('JE_POVEZANA');
  if not VarIsNull(statusID) then
  begin

    case statusID of
      1: iconID := 432; //frmStyles.ikoneOffice16.GetImage(52, pImage.Picture.Bitmap);
      2: iconID := 433; //frmStyles.ikoneOffice16.GetImage(55, pImage.Picture.Bitmap);
      3: iconID := 434; //frmStyles.ikoneOffice16.GetImage(53, pImage.Picture.Bitmap);
      4: iconID := 435; //frmStyles.ikoneOffice16.GetImage(54, pImage.Picture.Bitmap);
    else iconID := 0;
    end;

    if iconID > 0 then AImages.Add(iconID, False);
    if je_povezan then AImages.Add(377, False);

  end;
end;

procedure TdlgMicePlahta.SchedulerKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_DELETE) and g_prio_UrejanjeKongresov and (Scheduler.SelectedEventCount > 0) then
  begin
    Key := 0; // prepreèi, da bi TcxScheduler še sam enkrat sprožil brisanje
    BrisiIzbranoStoritev;
  end
  else if (Key = VK_INSERT) and g_prio_UrejanjeKongresov then
  begin
    Key := 0;
    dxBarLargeButtonNewEvent.Click;
  end;
end;

procedure TdlgMicePlahta.SchedulerMoreEventsButtonClick(Sender: TcxCustomScheduler; var AHandled: Boolean);
var
  ADate: TDateTime;
begin
  // Razširi pogled na letnem viewu, da vidimo veè dogodkov
  if Sender.CurrentView is TcxSchedulerYearView then
  begin
    ADate := (Sender.CurrentView as TcxSchedulerYearView).HitTest.Button.DateTime;
    if (Sender.CurrentView as TcxSchedulerYearView).Scale = 12 then
      (Sender.CurrentView as TcxSchedulerYearView).Scale := 6
    else
      (Sender.CurrentView as TcxSchedulerYearView).Scale := 3;
    Sender.GoToDate(ADate);
  end;
end;

procedure TdlgMicePlahta.SchedulerScaleScroll(Sender: TcxCustomScheduler; AStartDateTime, AFinishDateTime: TDateTime);
begin
  // Ko uporabnik scrolla se tudi morajo naložit podatki za datume, ki noso na desnem koledarju in so vidni na gridu
  if (AStartDateTime < minSelectedDate) or (AFinishDateTime > maxSelectedDate)
    then NaloziPodatkeIzBaze(AStartDateTime, AFinishDateTime);
end;

procedure TdlgMicePlahta.SchedulerViewTypeChanged(Sender: TObject; APrevView, ANewView: TcxSchedulerCustomView);
begin
  VidnostNastavitevVControls();
end;

// Slider na èasovnici
procedure TdlgMicePlahta.tbPogledTimeViewPropertiesChange(Sender: TObject);
var
  ADate: TDateTime;
begin
  //if Scheduler.CurrentView is TcxSchedulerTimeGridView then
  if Scheduler.CurrentView.ClassName = 'TcxSchedulerTimeGridView' then
  begin
    ADate := (Scheduler.CurrentView as TcxSchedulerTimeGridView).SelectedDays[0];

    case tbPogledTimeView.Position of
      0:
      begin
        Scheduler.ViewTimeGrid.Scales.MajorUnit := suDay;
        Scheduler.ViewTimeGrid.Scales.MinorUnit := suHour;
        Scheduler.ViewTimeGrid.Scales.MinorUnitWidth := 35;
        lblTimeViewScroller.Caption := 'Pogled: Dan/Ura';
      end;
      1:
      begin
        Scheduler.ViewTimeGrid.Scales.MajorUnit := suWeek;
        Scheduler.ViewTimeGrid.Scales.MinorUnit := suDay;
        Scheduler.ViewTimeGrid.Scales.MinorUnitWidth := 40;
        lblTimeViewScroller.Caption := 'Pogled: Teden/Dan';
      end;
      2:
      begin
        Scheduler.ViewTimeGrid.Scales.MajorUnit := suMonth;
        Scheduler.ViewTimeGrid.Scales.MinorUnit := suDay;
        Scheduler.ViewTimeGrid.Scales.MinorUnitWidth := 40;
        lblTimeViewScroller.Caption := 'Pogled: Mesec/Dan';
      end;
      3:
      begin
        Scheduler.ViewTimeGrid.Scales.MajorUnit := suYear;
        Scheduler.ViewTimeGrid.Scales.MinorUnit := suMonth;
        Scheduler.ViewTimeGrid.Scales.MinorUnitWidth := 40;
        lblTimeViewScroller.Caption := 'Pogled: Leto/Mesec';
        NaloziPodatkeIzBaze;
      end;

    end;
    Scheduler.GoToDate(ADate);

    cbSamoDelovniCas.Visible := ((Scheduler.ViewTimeGrid.Active) and (Scheduler.ViewTimeGrid.Scales.MinorUnit = suHour));
    lblSamoDelovniCas.Visible := ((Scheduler.ViewTimeGrid.Active) and (Scheduler.ViewTimeGrid.Scales.MinorUnit = suHour));
  end else
//  if Scheduler.CurrentView is TcxSchedulerGanttView then
  if Scheduler.CurrentView.ClassName = 'TcxSchedulerGanttView' then
  begin
    ADate := (Scheduler.CurrentView as TcxSchedulerGanttView).SelectedDays[0];

    case tbPogledTimeView.Position of
      0:
      begin
        Scheduler.ViewGantt.Scales.MajorUnit := suDay;
        Scheduler.ViewGantt.Scales.MinorUnit := suHour;
        Scheduler.ViewGantt.Scales.MinorUnitWidth := 35;
        lblTimeViewScroller.Caption := 'Pogled: Dan/Ura';
      end;
      1:
      begin
        Scheduler.ViewGantt.Scales.MajorUnit := suWeek;
        Scheduler.ViewGantt.Scales.MinorUnit := suDay;
        Scheduler.ViewGantt.Scales.MinorUnitWidth := 40;
        lblTimeViewScroller.Caption := 'Pogled: Teden/Dan';
      end;
      2:
      begin
        Scheduler.ViewGantt.Scales.MajorUnit := suMonth;
        Scheduler.ViewGantt.Scales.MinorUnit := suDay;
        Scheduler.ViewGantt.Scales.MinorUnitWidth := 40;
        lblTimeViewScroller.Caption := 'Pogled: Mesec/Dan';
      end;
      3:
      begin
        Scheduler.ViewGantt.Scales.MajorUnit := suYear;
        Scheduler.ViewGantt.Scales.MinorUnit := suMonth;
        Scheduler.ViewGantt.Scales.MinorUnitWidth := 40;
        lblTimeViewScroller.Caption := 'Pogled: Leto/Mesec';
        NaloziPodatkeIzBaze;
      end;

    end;
    Scheduler.GoToDate(ADate);

    cbSamoDelovniCas.Visible := ((Scheduler.ViewGantt.Active) and (Scheduler.ViewGantt.Scales.MinorUnit = suHour));
    lblSamoDelovniCas.Visible := ((Scheduler.ViewGantt.Active) and (Scheduler.ViewGantt.Scales.MinorUnit = suHour));
  end;
end;

procedure TdlgMicePlahta.tbPogledYearViewPropertiesChange(Sender: TObject);
var
  ADate: TDateTime;
  sc: Integer;
begin
  if Scheduler.CurrentView is TcxSchedulerYearView then
  begin
    ADate := (Scheduler.CurrentView as TcxSchedulerYearView).SelectedDays[0];
    sc := (Scheduler.CurrentView as TcxSchedulerYearView).Scale;

    case tbPogledYearView.Position of
      0:
      begin
        sc := 3;
        lblPogledYearView.Caption := '3 meseèni pogled';
      end;
      1:
      begin
        sc := 6;
        lblPogledYearView.Caption := '6 meseèni pogled';
      end;
      2:
      begin
        sc := 12;
        lblPogledYearView.Caption := '12 meseèni pogled';
      end;
    end;

    Scheduler.ViewYear.Scale := sc;
    Scheduler.GoToDate(ADate);
  end;
end;

procedure TdlgMicePlahta.tmrRefreshTimer(Sender: TObject);
var
  ParentForm: TCustomForm;
begin

  if (TipPogleda <> 0) or (cbTipBar.CurEditValue = Null) then Exit;

  // Èe je odprto kakršnokoli modalno okno (MessageDlg, dlgMiceVr, dlgMiceGl...)
  // ali uporabnik ravno premika/razteguje storitev, briše,... potem osvežitev preskoèi
  ParentForm := GetParentForm(Self);
  if (ParentForm <> nil) and (not IsWindowEnabled(ParentForm.Handle)) then Exit;

  if FEditMode <> emNone then Exit;

  // Zaèetni (pri aktivaciji forme) interval nastavim na normalni
  if tmrRefresh.Interval = fastTimer then tmrRefresh.Interval := slowTimer;

  //Primerja z zadnjim številom dogodkov, èasom zadnjega vnosa in zadnje spremembe
  sqlRefresh.Close;
  sqlRefresh.ParamByName('MICE_TIP_ID').AsInteger := cbTipBar.CurEditValue;
  sqlRefresh.ParamByName('DATUM_URA_OD').AsDateTime := minSelectedDate;
  sqlRefresh.ParamByName('DATUM_URA_DO').AsDateTime := IncDay(maxSelectedDate, 1);
  sqlRefresh.Active := True;

  // SELECT COUNT(MICE_VR.MICEVR_AI), MAX(MICE_VR.DATUM_KREIRANJA), MAX(MICE_VR.DATUM_SPREMEMBE)
  if (sqlRefresh.Fields[0].AsInteger <> lastCountEvents) or
     (sqlRefresh.Fields[1].AsDateTime <> lastCreated) or
     (sqlRefresh.Fields[2].AsDateTime <> lastChanged) then
  begin
    NaloziPodatkeIzBaze;
// To se posodobi v NaloziPodatkeIzBaze
//    lastCountEvents := sqlRefresh.Fields[0].AsInteger;
//    lastCreated := sqlRefresh.Fields[1].AsDateTime;
//    lastChanged := sqlRefresh.Fields[2].AsDateTime;
  end;
  sqlRefresh.Close;

end;

procedure TdlgMicePlahta.Prikaz;
var
  tabindex: integer;
begin
  {$IFDEF PROGRAM_PRODAJA}

  tabindex := -1;
  Self.DragMode := dmManual;
  Self.DragKind := dkDock;
  Self.BorderStyle := bsNone;
  if not Self.Visible then
  begin
    self.ManualDock(frmmain.fp);
  end;

  if tabindex = -1 then
    tabindex := frmmain.gettabindex(self);

  frmmain.fp.Pages[tabindex].BringToFront;
  if not Self.Visible then
  begin
    frmmain.fp.ActivePage := frmmain.fp.Pages[tabindex];
    Show
  end
  else if frmmain.fp.PageCount > 0 then
  begin
    frmmain.fp.ActivePage := frmmain.fp.Pages[tabindex];
    frmmain.fp.ActivePage.BringToFront;
  end;
  {$ELSE}
  Self.ShowModal;
  {$ENDIF}
end;


function TdlgMicePlahta.MyMessageDlg(CONST Msg: string; DlgTypt: TmsgDlgType; button: TMsgDlgButtons; Caption: ARRAY OF string; dlgcaption: string): Integer;
var
  aMsgdlg: TForm;
  i: Integer;
  Dlgbutton: Tbutton;
  Captionindex: Integer;
begin
  aMsgdlg := createMessageDialog(Msg, DlgTypt, button);
  try
    aMsgdlg.Caption := dlgcaption;
    aMsgdlg.BiDiMode := bdLeftToRight;
    Captionindex := 0;
    for i := 0 to aMsgdlg.componentcount - 1 Do
    begin
      if (aMsgdlg.components[i] is Tbutton) then
      Begin
        Dlgbutton := Tbutton(aMsgdlg.components[i]);
        if Captionindex <= High(Caption) then
          Dlgbutton.Caption := Caption[Captionindex];
        inc(Captionindex);
      end;
    end;
    aMsgdlg.Width := 600;
    Result := aMsgdlg.Showmodal;
  finally
    aMsgdlg.Free;
  end;
end;


procedure TdlgMicePlahta.BrisiIzbranoStoritev;
var
  AEvent: TcxSchedulerControlEvent;
  sqlTemp: TFDQuery;
  isOK, isLinked: Boolean;
  odg, eventID, virID: Integer;
begin
  if not g_prio_UrejanjeKongresov then Exit;
  if Scheduler.SelectedEventCount = 0 then Exit;

  AEvent := Scheduler.SelectedEvents[0];
  if VarIsNull(AEvent.GetCustomFieldValueByName('MICEVR_AI')) then Exit;

  eventID := VarAsType(AEvent.GetCustomFieldValueByName('MICEVR_AI'), varInteger);
  if eventID <= 0 then Exit;

  sqlTemp := nil;
  try
    sqlTemp := TFDQuery.Create(nil);
    sqlTemp.ConnectionName := 'DBRECEPC';

    sqlTemp.SQL.Text := 'SELECT FAKTURA_ID FROM MICE_VR WHERE MICEVR_AI = :MICEVR_AI';
    sqlTemp.ParamByName('MICEVR_AI').AsInteger := eventID;
    sqlTemp.Active := True;

    isOK := True;
    if (sqlTemp.RecordCount > 0) and (sqlTemp.FieldByName('FAKTURA_ID').AsInteger > 0) then
    begin
      ShowMessage('Storitev je že fakturirana! Brisanje ni možno.');
      isOK := False;
    end;

    if isOK then
    begin
      isLinked := False;
      if not VarIsNull(AEvent.GetCustomFieldValueByName('JE_POVEZANA')) then
        isLinked := VarAsType(AEvent.GetCustomFieldValueByName('JE_POVEZANA'), varBoolean);

      if isLinked then
        odg := MyMessageDlg('Za brisanje ste izbrali povezano storitev!' + sLineBreak + sLineBreak +
                            'Izbrišete lahko samo povezano storitev ali pa nosilno storitev z vsemi povezanimi storitvami.' + sLineBreak + sLineBreak +
                            'Kaj želite izbrisati?', mtConfirmation, [mbYes, mbNo, mbCancel],
                            ['Povezano', 'Nosilno', 'Preklièi'], 'Brisanje storitve')
      else
        odg := MessageDlg('Ali ste preprièani, da želite izbrisati izbrano storitev iz dogodka?', mtConfirmation, mbYesNo, 0);

      if (isLinked and (odg in [mrYes, mrNo])) or ((not isLinked) and (odg = mrYes)) then
      begin
        if isLinked and (odg = mrYes) then
        begin
          virID := VarAsType(AEvent.ResourceID, varInteger);
          sqlTemp.Close;
          sqlTemp.SQL.Text := 'DELETE FROM MICE_VR_POVEZANE WHERE MICEVR_AI = :MICEVR_AI AND MICE_VIR_ID = :MICE_VIR_ID';
          sqlTemp.ParamByName('MICEVR_AI').AsInteger := eventID;
          sqlTemp.ParamByName('MICE_VIR_ID').AsInteger := virID;
          sqlTemp.ExecSQL;
        end else
        begin
          sqlTemp.Close;
          sqlTemp.SQL.Text := 'DELETE FROM MICE_VR_POVEZANE WHERE MICEVR_AI = :MICEVR_AI';
          sqlTemp.ParamByName('MICEVR_AI').AsInteger := eventID;
          sqlTemp.ExecSQL;

          sqlTemp.Close;
          sqlTemp.SQL.Text := 'DELETE FROM MICE_VR WHERE MICEVR_AI = :MICEVR_AI';
          sqlTemp.ParamByName('MICEVR_AI').AsInteger := eventID;
          sqlTemp.ExecSQL;
        end;

        isEdited := True;
        SelectedEventID := 0;
        dxBarLargeButtonEditStoritev.Enabled := False;
        dxBarLargeButtonEditKongres.Enabled := False;
        dxBarLargeButtonKopirajStoritev.Enabled := False;

        if TipPogleda = 1 then
          NaloziPodatkeIzBaze
        else
          ReloadEvent(eventID);
      end;
    end;
  finally
    FreeAndNil(sqlTemp);
  end;
end;

end.
