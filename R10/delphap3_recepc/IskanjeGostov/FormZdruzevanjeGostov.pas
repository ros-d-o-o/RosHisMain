unit FormZdruzevanjeGostov;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, 
  cxLookAndFeelPainters, cxContainer, cxEdit, cxGroupBox, cxRadioGroup, 
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, 
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, 
  cxGridTableView, cxGridDBTableView, cxGrid, DBClient, Provider, Menus, 
  cxButtons, cxCheckBox, UnitGost, cxTextEdit, cxLabel, cxCalendar, 
  cxGridCustomPopupMenu, cxGridPopupMenu, cxDBLookupComboBox, cxMaskEdit, 
  cxSpinEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, dxBarBuiltInMenu;

type
  TGostRecord = class
    private
    protected
    public
      GostReferenca : TGost;
      RecNum : Integer;
      constructor Create(curGost : TGost; curRecNo : Integer);
  end;

  TfrmZdruzevanjeGostov = class(TForm)
    pnlGosti: TPanel;
    pnlBottom: TPanel;
    pnlGrid: TPanel;
    grdw: TcxGridDBTableView;
    grdlvl: TcxGridLevel;
    grid: TcxGrid;
    sqlVeza: TFDQuery;
    dsVeza: TDataSource;
    sqlVezaVEZA_ID: TFloatField;
    grdwVEZA_ID: TcxGridDBColumn;
    vezaProvider: TDataSetProvider;
    tblVeza: TClientDataSet;
    tblVezaVEZA_ID: TFloatField;
    sbContent: TScrollBox;
    grdIzbor: TcxGrid;
    grdwIzbor: TcxGridDBTableView;
    grdIzborLvl: TcxGridLevel;
    sqlGosti: TFDQuery;
    gostiProvider: TDataSetProvider;
    tblGosti: TClientDataSet;
    dsGosti: TDataSource;
    sqlGostiGOST_ID: TFloatField;
    sqlGostiTIP_GOST: TStringField;
    sqlGostiSTALNOST: TStringField;
    sqlGostiNAZIV: TStringField;
    sqlGostiSPOL: TStringField;
    sqlGostiDAT_ROJSTVA: TDateTimeField;
    sqlGostiEMSO: TStringField;
    sqlGostiKRAJ_ROJSTVA: TStringField;
    sqlGostiNAS_ULICA: TStringField;
    sqlGostiNAS_POSTA: TStringField;
    sqlGostiNAS_KRAJ: TStringField;
    sqlGostiOBCINA_ID: TFloatField;
    sqlGostiDRZAVA_ID: TFloatField;
    sqlGostiPODJETJE: TStringField;
    sqlGostiPOKLIC_ID: TStringField;
    sqlGostiDEJAVNOST_ID: TStringField;
    sqlGostiSTOPNJA_IZOB: TFloatField;
    sqlGostiSTAN: TFloatField;
    sqlGostiTIP_OS_DOK: TStringField;
    sqlGostiID_OS_DOK: TStringField;
    sqlGostiIZD_OS_DOK: TStringField;
    sqlGostiDAT_IZD_OS_DOK: TDateTimeField;
    sqlGostiDAT_VELJ_OS_DOK: TDateTimeField;
    sqlGostiSPOROCILA: TStringField;
    sqlGostiINTERES: TFloatField;
    sqlGostiOPOMBA: TStringField;
    sqlGostiSTEVILO_BIVANJ: TFloatField;
    sqlGostiTEL: TStringField;
    sqlGostiFAX: TStringField;
    sqlGostiEMAIL: TStringField;
    sqlGostiZZZSSTEV: TStringField;
    sqlGostiTITULA: TStringField;
    sqlGostiKREDIT_KARD: TStringField;
    sqlGostiPRIPADNOST: TStringField;
    sqlGostiPOPUST_ID: TFloatField;
    sqlGostiODSTOTEK: TFloatField;
    sqlGostiPRIIMEK: TStringField;
    sqlGostiIME: TStringField;
    sqlGostiBONUS: TFloatField;
    sqlGostiDRZAVLJAN_ID: TFloatField;
    sqlGostiNASLOV_PODJETJE: TStringField;
    sqlGostiKRAJ_PODJETJE: TStringField;
    sqlGostiDAVCNAST_PODJETJE: TStringField;
    sqlGostiCRM_ID: TStringField;
    sqlGostiOSEBA_ID_STAT: TFloatField;
    sqlGostiCRM_RAZRED_ID: TFloatField;
    sqlGostiDATUM_SPREMEMBE: TDateTimeField;
    sqlGostiSPREJET_OBRAZEC: TStringField;
    sqlGostiDATUM_OBRAZEC: TDateTimeField;
    sqlGostiJEZIK_SK: TFloatField;
    sqlGostiCRM: TFloatField;
    sqlGostiTEL_GSM: TStringField;
    sqlGostiPZ_KARTICA: TStringField;
    sqlGostiVIR_PRIDOBITVE: TStringField;
    sqlGostiSTRM_PRISTOPA: TFloatField;
    sqlGostiOPERATER_PRISTOPA: TFloatField;
    sqlGostiDATUM_PRISTOPA: TDateTimeField;
    sqlGostiSKUPAJ_TOCKE: TFloatField;
    sqlGostiKORISCENE_TOCKE: TFloatField;
    sqlGostiSTANJE: TFloatField;
    sqlGostiNIVO_CLANSTVA: TFloatField;
    sqlGostiPARTNER_ID: TFloatField;
    sqlGostiCRM_OBRAZEC_PODPISAN: TFloatField;
    sqlGostiCRM_DATUM_PODPISA: TDateTimeField;
    sqlGostiCRM_STATUS_CLANSTVA: TFloatField;
    sqlGostiKREDIT_KARD_2: TStringField;
    sqlGostiOSEBA_ID_SPREMEMBE: TFloatField;
    sqlGostiSPOROCILA_PREK: TStringField;
    sqlGostiTIP_OBRAZEC: TStringField;
    sqlGostiWRM: TStringField;
    sqlGostiTIP_STALNOSTI_ID: TFloatField;
    sqlGostiTIP_SPECIFIK_ID: TFloatField;
    sqlGostiTIP_SLH_ID: TFloatField;
    tblGostiGOST_ID: TFloatField;
    tblGostiTIP_GOST: TStringField;
    tblGostiSTALNOST: TStringField;
    tblGostiNAZIV: TStringField;
    tblGostiSPOL: TStringField;
    tblGostiDAT_ROJSTVA: TDateTimeField;
    tblGostiEMSO: TStringField;
    tblGostiKRAJ_ROJSTVA: TStringField;
    tblGostiNAS_ULICA: TStringField;
    tblGostiNAS_POSTA: TStringField;
    tblGostiNAS_KRAJ: TStringField;
    tblGostiOBCINA_ID: TFloatField;
    tblGostiDRZAVA_ID: TFloatField;
    tblGostiPODJETJE: TStringField;
    tblGostiPOKLIC_ID: TStringField;
    tblGostiDEJAVNOST_ID: TStringField;
    tblGostiSTOPNJA_IZOB: TFloatField;
    tblGostiSTAN: TFloatField;
    tblGostiTIP_OS_DOK: TStringField;
    tblGostiID_OS_DOK: TStringField;
    tblGostiIZD_OS_DOK: TStringField;
    tblGostiDAT_IZD_OS_DOK: TDateTimeField;
    tblGostiDAT_VELJ_OS_DOK: TDateTimeField;
    tblGostiSPOROCILA: TStringField;
    tblGostiINTERES: TFloatField;
    tblGostiOPOMBA: TStringField;
    tblGostiSTEVILO_BIVANJ: TFloatField;
    tblGostiTEL: TStringField;
    tblGostiFAX: TStringField;
    tblGostiEMAIL: TStringField;
    tblGostiZZZSSTEV: TStringField;
    tblGostiTITULA: TStringField;
    tblGostiKREDIT_KARD: TStringField;
    tblGostiPRIPADNOST: TStringField;
    tblGostiPOPUST_ID: TFloatField;
    tblGostiODSTOTEK: TFloatField;
    tblGostiPRIIMEK: TStringField;
    tblGostiIME: TStringField;
    tblGostiBONUS: TFloatField;
    tblGostiDRZAVLJAN_ID: TFloatField;
    tblGostiNASLOV_PODJETJE: TStringField;
    tblGostiKRAJ_PODJETJE: TStringField;
    tblGostiDAVCNAST_PODJETJE: TStringField;
    tblGostiCRM_ID: TStringField;
    tblGostiOSEBA_ID_STAT: TFloatField;
    tblGostiCRM_RAZRED_ID: TFloatField;
    tblGostiDATUM_SPREMEMBE: TDateTimeField;
    tblGostiSPREJET_OBRAZEC: TStringField;
    tblGostiDATUM_OBRAZEC: TDateTimeField;
    tblGostiJEZIK_SK: TFloatField;
    tblGostiCRM: TFloatField;
    tblGostiTEL_GSM: TStringField;
    tblGostiPZ_KARTICA: TStringField;
    tblGostiVIR_PRIDOBITVE: TStringField;
    tblGostiSTRM_PRISTOPA: TFloatField;
    tblGostiOPERATER_PRISTOPA: TFloatField;
    tblGostiDATUM_PRISTOPA: TDateTimeField;
    tblGostiSKUPAJ_TOCKE: TFloatField;
    tblGostiKORISCENE_TOCKE: TFloatField;
    tblGostiSTANJE: TFloatField;
    tblGostiNIVO_CLANSTVA: TFloatField;
    tblGostiPARTNER_ID: TFloatField;
    tblGostiCRM_OBRAZEC_PODPISAN: TFloatField;
    tblGostiCRM_DATUM_PODPISA: TDateTimeField;
    tblGostiCRM_STATUS_CLANSTVA: TFloatField;
    tblGostiKREDIT_KARD_2: TStringField;
    tblGostiOSEBA_ID_SPREMEMBE: TFloatField;
    tblGostiSPOROCILA_PREK: TStringField;
    tblGostiTIP_OBRAZEC: TStringField;
    tblGostiWRM: TStringField;
    tblGostiTIP_STALNOSTI_ID: TFloatField;
    tblGostiTIP_SPECIFIK_ID: TFloatField;
    tblGostiTIP_SLH_ID: TFloatField;
    grdwIzborGOST_ID: TcxGridDBColumn;
    grdwIzborTIP_GOST: TcxGridDBColumn;
    grdwIzborSTALNOST: TcxGridDBColumn;
    grdwIzborNAZIV: TcxGridDBColumn;
    grdwIzborSPOL: TcxGridDBColumn;
    grdwIzborDAT_ROJSTVA: TcxGridDBColumn;
    grdwIzborEMSO: TcxGridDBColumn;
    grdwIzborKRAJ_ROJSTVA: TcxGridDBColumn;
    grdwIzborNAS_ULICA: TcxGridDBColumn;
    grdwIzborNAS_POSTA: TcxGridDBColumn;
    grdwIzborNAS_KRAJ: TcxGridDBColumn;
    grdwIzborOBCINA_ID: TcxGridDBColumn;
    grdwIzborDRZAVA_NAZIV: TcxGridDBColumn;
    grdwIzborPODJETJE: TcxGridDBColumn;
    grdwIzborPOKLIC_ID: TcxGridDBColumn;
    grdwIzborDEJAVNOST_ID: TcxGridDBColumn;
    grdwIzborSTOPNJA_IZOB: TcxGridDBColumn;
    grdwIzborSTAN: TcxGridDBColumn;
    grdwIzborTIP_OS_DOK: TcxGridDBColumn;
    grdwIzborID_OS_DOK: TcxGridDBColumn;
    grdwIzborIZD_OS_DOK: TcxGridDBColumn;
    grdwIzborDAT_IZD_OS_DOK: TcxGridDBColumn;
    grdwIzborDAT_VELJ_OS_DOK: TcxGridDBColumn;
    grdwIzborSPOROCILA: TcxGridDBColumn;
    grdwIzborINTERES: TcxGridDBColumn;
    grdwIzborOPOMBA: TcxGridDBColumn;
    grdwIzborSTEVILO_BIVANJ: TcxGridDBColumn;
    grdwIzborTEL: TcxGridDBColumn;
    grdwIzborFAX: TcxGridDBColumn;
    grdwIzborEMAIL: TcxGridDBColumn;
    grdwIzborZZZSSTEV: TcxGridDBColumn;
    grdwIzborTITULA: TcxGridDBColumn;
    grdwIzborKREDIT_KARD: TcxGridDBColumn;
    grdwIzborPRIPADNOST: TcxGridDBColumn;
    grdwIzborPOPUST_ID: TcxGridDBColumn;
    grdwIzborODSTOTEK: TcxGridDBColumn;
    grdwIzborPRIIMEK: TcxGridDBColumn;
    grdwIzborIME: TcxGridDBColumn;
    grdwIzborBONUS: TcxGridDBColumn;
    grdwIzborDRZAVLJAN_ID: TcxGridDBColumn;
    grdwIzborNASLOV_PODJETJE: TcxGridDBColumn;
    grdwIzborKRAJ_PODJETJE: TcxGridDBColumn;
    grdwIzborDAVCNAST_PODJETJE: TcxGridDBColumn;
    grdwIzborCRM_ID: TcxGridDBColumn;
    grdwIzborOPOMBA2: TcxGridDBColumn;
    grdwIzborOSEBA_ID_STAT: TcxGridDBColumn;
    grdwIzborCRM_RAZRED_ID: TcxGridDBColumn;
    grdwIzborDATUM_SPREMEMBE: TcxGridDBColumn;
    grdwIzborSPREJET_OBRAZEC: TcxGridDBColumn;
    grdwIzborDATUM_OBRAZEC: TcxGridDBColumn;
    grdwIzborJEZIK_SK: TcxGridDBColumn;
    grdwIzborCRM: TcxGridDBColumn;
    grdwIzborTEL_GSM: TcxGridDBColumn;
    grdwIzborPZ_KARTICA: TcxGridDBColumn;
    grdwIzborVIR_PRIDOBITVE: TcxGridDBColumn;
    grdwIzborSTRM_PRISTOPA: TcxGridDBColumn;
    grdwIzborOPERATER_PRISTOPA: TcxGridDBColumn;
    grdwIzborDATUM_PRISTOPA: TcxGridDBColumn;
    grdwIzborSKUPAJ_TOCKE: TcxGridDBColumn;
    grdwIzborKORISCENE_TOCKE: TcxGridDBColumn;
    grdwIzborSTANJE: TcxGridDBColumn;
    grdwIzborNIVO_CLANSTVA: TcxGridDBColumn;
    grdwIzborPARTNER_ID: TcxGridDBColumn;
    grdwIzborCRM_OBRAZEC_PODPISAN: TcxGridDBColumn;
    grdwIzborCRM_DATUM_PODPISA: TcxGridDBColumn;
    grdwIzborCRM_STATUS_CLANSTVA: TcxGridDBColumn;
    grdwIzborKREDIT_KARD_2: TcxGridDBColumn;
    grdwIzborOSEBA_ID_SPREMEMBE: TcxGridDBColumn;
    grdwIzborSPOROCILA_PREK: TcxGridDBColumn;
    grdwIzborTIP_OBRAZEC: TcxGridDBColumn;
    grdwIzborWRM: TcxGridDBColumn;
    grdwIzborTIP_STALNOSTI_ID: TcxGridDBColumn;
    grdwIzborTIP_SPECIFIK_ID: TcxGridDBColumn;
    grdwIzborTIP_SLH_ID: TcxGridDBColumn;
    btnZdruziGoste: TcxButton;
    btnOdstraniGosta: TcxButton;
    sqlGostiOZNACENO: TFloatField;
    sqlGostiPZ: TStringField;
    sqlGostiSTATUS: TStringField;
    tblGostiOZNACENO: TFloatField;
    tblGostiPZ: TStringField;
    tblGostiSTATUS: TStringField;
    grdwIzborOZNACENO: TcxGridDBColumn;
    grdwIzborPZ: TcxGridDBColumn;
    grdwIzborSTATUS: TcxGridDBColumn;
    pnlRezultat: TPanel;
    pnlDivider: TPanel;
    dsRezultat: TDataSource;
    sqlVezaNAZIV: TStringField;
    tblVezaNAZIV: TStringField;
    grdwNAZIV: TcxGridDBColumn;
    Label1: TLabel;
    lblRezultat: TcxLabel;
    sqlGostiMASTER: TFloatField;
    tblGostiMASTER: TFloatField;
    Panel1: TPanel;
    chkPrikazUrejenih: TcxCheckBox;
    btnStornoZdruzitveGosta: TcxButton;
    sqlVezaSTATUS: TFloatField;
    tblVezaSTATUS: TFloatField;
    grdwSTATUS: TcxGridDBColumn;
    sqlVezaSTATUS_STRING: TStringField;
    tblVezaSTATUS_STRING: TStringField;
    grdwSTATUS_STRING: TcxGridDBColumn;
    sqlVezaDATUM_SPREMEMBE: TDateTimeField;
    sqlVezaOSEBA_ID: TFloatField;
    sqlVezaOSEBA_NAZIV: TStringField;
    tblVezaDATUM_SPREMEMBE: TDateTimeField;
    tblVezaOSEBA_ID: TFloatField;
    tblVezaOSEBA_NAZIV: TStringField;
    grdwDATUM_SPREMEMBE: TcxGridDBColumn;
    grdwOSEBA_ID: TcxGridDBColumn;
    grdwOSEBA_NAZIV: TcxGridDBColumn;
    sqlRezultat: TFDQuery;
    providerRezultat: TDataSetProvider;
    tblRezultat: TClientDataSet;
    sqlRezultatGOST_ID: TFloatField;
    sqlRezultatIME: TStringField;
    sqlRezultatPRIIMEK: TStringField;
    sqlRezultatPZ: TStringField;
    sqlRezultatSTATUS: TStringField;
    sqlRezultatDAT_ROJSTVA: TDateTimeField;
    sqlRezultatNAS_ULICA: TStringField;
    sqlRezultatNAS_POSTA: TStringField;
    sqlRezultatNAS_KRAJ: TStringField;
    sqlRezultatKRAJ_ROJSTVA: TStringField;
    sqlRezultatOPOMBA: TStringField;
    sqlRezultatDRZAVA_ID: TFloatField;
    sqlRezultatNAZIV_DRZAVA: TStringField;
    sqlRezultatTEL: TStringField;
    sqlRezultatTEL_GSM: TStringField;
    sqlRezultatFAX: TStringField;
    sqlRezultatEMAIL: TStringField;
    sqlRezultatTITULA: TStringField;
    sqlRezultatSPOL: TStringField;
    sqlRezultatEMSO: TStringField;
    tblRezultatGOST_ID: TFloatField;
    tblRezultatIME: TStringField;
    tblRezultatPRIIMEK: TStringField;
    tblRezultatPZ: TStringField;
    tblRezultatSTATUS: TStringField;
    tblRezultatDAT_ROJSTVA: TDateTimeField;
    tblRezultatNAS_ULICA: TStringField;
    tblRezultatNAS_POSTA: TStringField;
    tblRezultatNAS_KRAJ: TStringField;
    tblRezultatKRAJ_ROJSTVA: TStringField;
    tblRezultatOPOMBA: TStringField;
    tblRezultatDRZAVA_ID: TFloatField;
    tblRezultatNAZIV_DRZAVA: TStringField;
    tblRezultatTEL: TStringField;
    tblRezultatTEL_GSM: TStringField;
    tblRezultatFAX: TStringField;
    tblRezultatEMAIL: TStringField;
    tblRezultatTITULA: TStringField;
    tblRezultatSPOL: TStringField;
    tblRezultatEMSO: TStringField;
    cxGridPopupMenu1: TcxGridPopupMenu;
    grdwRezultat: TcxGridDBTableView;
    grdRezultatLevel1: TcxGridLevel;
    grdRezultat: TcxGrid;
    grdwRezultatGOST_ID: TcxGridDBColumn;
    grdwRezultatIME: TcxGridDBColumn;
    grdwRezultatPRIIMEK: TcxGridDBColumn;
    grdwRezultatPZ: TcxGridDBColumn;
    grdwRezultatSTATUS: TcxGridDBColumn;
    grdwRezultatDAT_ROJSTVA: TcxGridDBColumn;
    grdwRezultatNAS_ULICA: TcxGridDBColumn;
    grdwRezultatNAS_POSTA: TcxGridDBColumn;
    grdwRezultatNAS_KRAJ: TcxGridDBColumn;
    grdwRezultatKRAJ_ROJSTVA: TcxGridDBColumn;
    grdwRezultatOPOMBA: TcxGridDBColumn;
    grdwRezultatNAZIV_DRZAVA: TcxGridDBColumn;
    grdwRezultatTEL: TcxGridDBColumn;
    grdwRezultatTEL_GSM: TcxGridDBColumn;
    grdwRezultatFAX: TcxGridDBColumn;
    grdwRezultatEMAIL: TcxGridDBColumn;
    grdwRezultatTITULA: TcxGridDBColumn;
    grdwRezultatSPOL: TcxGridDBColumn;
    grdwRezultatEMSO: TcxGridDBColumn;
    sqlGostiNAZIV_DRZAVA: TStringField;
    sqlGostiINDEKS: TFloatField;
    tblGostiNAZIV_DRZAVA: TStringField;
    tblGostiINDEKS: TFloatField;
    grdwIzborDRZAVA_ID: TcxGridDBColumn;
    grdwIzborINDEKS: TcxGridDBColumn;
    sqlListaDrzav: TFDQuery;
    dsListaDrzav: TDataSource;
    sqlListaDrzavDRZAVA_ID: TFloatField;
    sqlListaDrzavNAZIV: TStringField;
    btnZapriOkno: TcxButton;
    grdwRezultatDRZAVA_ID: TcxGridDBColumn;
    tblListaDrzav: TClientDataSet;
    providerListaDrzav: TDataSetProvider;
    sqlListaDrzavSIFRANT_POST: TStringField;
    tblListaDrzavDRZAVA_ID: TFloatField;
    tblListaDrzavNAZIV: TStringField;
    tblListaDrzavSIFRANT_POST: TStringField;
    pnlDrzava: TPanel;
    grdwDrzava: TcxGridDBTableView;
    Level1: TcxGridLevel;
    grdDrzava: TcxGrid;
    pnlDrzavaIzbor: TPanel;
    btnIzberiDrzava: TcxButton;
    btnPrekliciDrzava: TcxButton;
    grdwDrzavaDRZAVA_ID: TcxGridDBColumn;
    grdwDrzavaNAZIV: TcxGridDBColumn;
    sqlListaPoste: TFDQuery;
    providerListaPoste: TDataSetProvider;
    tblListaPoste: TClientDataSet;
    dsListaPoste: TDataSource;
    sqlListaPostePOSTA_ID: TStringField;
    sqlListaPosteNAZIVPOSTA: TStringField;
    sqlListaPosteDRZAVA_ID: TFloatField;
    sqlListaPosteREGIJA_ID: TFloatField;
    tblListaPostePOSTA_ID: TStringField;
    tblListaPosteNAZIVPOSTA: TStringField;
    tblListaPosteDRZAVA_ID: TFloatField;
    tblListaPosteREGIJA_ID: TFloatField;
    grdwPoste: TcxGridDBTableView;
    grdwPostePOSTA_ID: TcxGridDBColumn;
    grdwPosteNAZIVPOSTA: TcxGridDBColumn;
    grdwPosteDRZAVA_ID: TcxGridDBColumn;
    grdwPosteREGIJA_ID: TcxGridDBColumn;
    Level2: TcxGridLevel;
    lbl_warning: TcxLabel;
    sqlGostiOPOMBA2: TStringField;
    tblGostiOPOMBA2: TStringField;
    procedure grdwFocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormShow(Sender: TObject);
    procedure grdwIzborCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnOdstraniGostaClick(Sender: TObject);
    procedure grdwIzborOZNACENOPropertiesEditValueChanged(Sender: TObject);
    procedure tblVezaBeforeOpen(DataSet: TDataSet);
    procedure chkPrikazUrejenihPropertiesEditValueChanged(Sender: TObject);
    procedure btnStornoZdruzitveGostaClick(Sender: TObject);
    procedure btnZdruziGosteClick(Sender: TObject);
    procedure grdwIzborCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var FDone: Boolean);
    procedure tblRezultatBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure grdwRezultatNAZIV_DRZAVAPropertiesCloseUp(Sender: TObject);
    procedure grdwRezultatDAT_ROJSTVAPropertiesCloseUp(Sender: TObject);
    procedure grdwRezultatIMEPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatPRIIMEKPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatKRAJ_ROJSTVAPropertiesEditValueChanged(
      Sender: TObject);
    procedure grdwRezultatNAS_POSTAPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatNAS_KRAJPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatNAS_ULICAPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatOPOMBAPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatSPOLPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatEMSOPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatEMAILPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatTELPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatTEL_GSMPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatFAXPropertiesEditValueChanged(Sender: TObject);
    procedure grdwRezultatTITULAPropertiesEditValueChanged(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnZapriOknoClick(Sender: TObject);
    procedure grdwRezultatDRZAVA_IDPropertiesCloseUp(Sender: TObject);
    procedure grdwRezultatDRZAVA_IDPropertiesChange(Sender: TObject);
    procedure grdwDrzavaKeyPress(Sender: TObject; var Key: Char);
    procedure grdwRezultatNAZIV_DRZAVAPropertiesChange(Sender: TObject);
    procedure btnIzberiDrzavaClick(Sender: TObject);
    procedure btnPrekliciDrzavaClick(Sender: TObject);
    procedure grdwRezultatEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure grdwRezultatKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdwDrzavaSelectionChanged(Sender: TcxCustomGridTableView);
    procedure grdwDrzavaCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure grdwRezultatNAS_POSTAPropertiesChange(Sender: TObject);
    procedure grdwRezultatNAS_KRAJPropertiesChange(Sender: TObject);
    procedure grdwPosteSelectionChanged(Sender: TcxCustomGridTableView);
    procedure grdwPosteKeyPress(Sender: TObject; var Key: Char);
    procedure grdwPosteCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure grdwIzborStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
      {
    procedure grdwIzborStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      out AStyle: TcxStyle);
      }
  private
    { Private declarations }
    procedure PripraviPoste();
    function ZracunajLeftPozicijoPanelaZaPrikaz(col : TcxGridDBColumn) : integer;
    function JeDrzavaVeljavna(DrzavaID : integer) : boolean; overload;
    function JeDrzavaVeljavna(DrzavaNaziv : string) : boolean; overload;
    function JePostaVeljavna(Posta : string; TipIskanja : integer) : boolean;
    procedure IzberiPosto;
    procedure IzberiDrzavo;
    procedure PreveriInNastaviNovegaMasteraNaVezaDuplikat();
    procedure UpdateVezaDuplikat(VezaID : integer; GostID : double; JeMaster : integer);
  public
    { Public declarations }
    var
    MasterGost : TGost;
    ListaGostov : TList;
    PremikZTipkami : boolean;
    procedure NaloziPrimerjavoGostov(curVeza : integer);
    procedure PocistiObstojeceKontrole;
    function NajdiGosta(RecNo : integer) : TGost;
    procedure NastaviStatusVezi(Veza_ID : integer; Status : integer);
    procedure RefreshRezultat;
    function ObstajaVezaVArhivu(VezaID : integer) : boolean;
    procedure SprazniNaslove();
    function VrniListoGostovKotListoTGost() : TList;
  end;

var
  frmZdruzevanjeGostov: TfrmZdruzevanjeGostov;

implementation

{$R *.dfm}

uses
  DataIskanjeGostov, AppGlob, cxDropDownEdit, FormIskanjeGostov, FormStylesRcp;

function TfrmZdruzevanjeGostov.VrniListoGostovKotListoTGost() : TList;
var
i : integer;
OznaceniGosti : TList;
curGost : TGost;
begin
  OznaceniGosti := TList.Create;

  for I := 0 to ListaGostov.Count - 1 do
  begin
    curGost := TGostRecord(ListaGostov[i]).GostReferenca;
    OznaceniGosti.Add(curGost);
  end;

  if(OznaceniGosti.Count > 0)
  then Result := OznaceniGosti
  else Result := nil;
end;

procedure TfrmZdruzevanjeGostov.PreveriInNastaviNovegaMasteraNaVezaDuplikat();
begin
  if(tblGosti.Active) then
  begin
    grdwIzbor.DataController.DataModeController.SyncMode := false;
    try
      try
        tblGosti.First;
        while not tblGosti.Eof do
        begin
          UpdateVezaDuplikat(tblVeza.FieldByName('VEZA_ID').AsInteger,tblGosti.FieldByName('GOST_ID').AsFloat,tblGosti.FieldByName('OZNACENO').AsInteger);
          tblGosti.Next;
        end;
      finally

      end;
    finally
        grdwIzbor.DataController.DataModeController.SyncMode := true;
    end;
  end;
end;

procedure TfrmZdruzevanjeGostov.UpdateVezaDuplikat(VezaID : integer; GostID : double; JeMaster : integer);
var SQLQuery : TFDQuery;
begin
  SQLQuery := TFDQuery.Create(nil);
  SQLQuery.ConnectionName := 'DBRECEPC';
  SQLQuery.SQL.Text := 'UPDATE DUPLIKAT_VEZA SET MASTER=:MASTER WHERE VEZA_ID = :VEZA_ID AND GOST_ID=:GOST_ID';
  SQLQuery.ParamByName('VEZA_ID').AsInteger := VezaID;
  SQLQuery.ParamByName('GOST_ID').AsFloat := GostID;
  SQLQuery.ParamByName('MASTER').AsInteger := JeMaster;
  SQLQuery.ExecSQL;
end;

function TfrmZdruzevanjeGostov.ZracunajLeftPozicijoPanelaZaPrikaz(col : TcxGridDBColumn) : integer;
var i,SkupajDolzina : integer;
begin
 SkupajDolzina := 0;

 for I := 0 to grdwRezultat.ColumnCount - 1 do
 begin
  if(grdwRezultat.Columns[i] <> col) then
  begin
    SkupajDolzina := SkupajDolzina + grdwRezultat.Columns[i].Width;
  end
  else
  begin
    Result := SkupajDolzina - grdwRezultat.Columns[i].Width - grdwRezultat.Controller.LeftPos;
    Exit;
  end;
 end;
end;

procedure TfrmZdruzevanjeGostov.PripraviPoste();
var val : Variant;
begin
  val := tblListaDrzav.FieldByName('SIFRANT_POST').AsVariant;
  
  if(VarIsNull(val))
  then
  begin
    tblListaPoste.Active := false;
  end
  else
  begin
    tblListaPoste.Active := false;
    sqlListaPoste.ParamByName('DRZAVA_ID').AsInteger := tblRezultat.FieldByName('DRZAVA_ID').AsInteger;
    tblListaPoste.Active := true;
  end;
end;

procedure TfrmZdruzevanjeGostov.SprazniNaslove();
begin
  MasterGost.Nas_Ulica := '';
  MasterGost.Nas_Kraj := '';
  MasterGost.Nas_Posta := '';
  PripraviPoste();
end;

function TfrmZdruzevanjeGostov.JeDrzavaVeljavna(DrzavaID : integer) : boolean;
begin
  tblListaDrzav.Locate('DRZAVA_ID', DrzavaID, []);

  if(DrzavaID = tblListaDrzav.FieldByName('DRZAVA_ID').AsInteger)
  then Result := true
  else Result := false; 
end;

function TfrmZdruzevanjeGostov.JeDrzavaVeljavna(DrzavaNaziv : string) : boolean;
begin
  tblListaDrzav.Locate('NAZIV', DrzavaNaziv, []);

  if(DrzavaNaziv = tblListaDrzav.FieldByName('NAZIV').AsString)
  then Result := true
  else Result := false; 
end;

function TfrmZdruzevanjeGostov.JePostaVeljavna(Posta : string; TipIskanja : integer) : boolean;
begin
  //0 = NAZIV
  //1 = POSTA_ID
  if(TipIskanja = 0) then
  begin
    tblListaPoste.Locate('NAZIVPOSTA', Posta, []);

    if(Posta = tblListaPoste.FieldByName('NAZIVPOSTA').AsString)
    then Result := true
    else Result := false;
  end
  else if (TipIskanja = 1) then
  begin
    tblListaPoste.Locate('POSTA_ID', Posta, []);

    if(Posta = tblListaPoste.FieldByName('POSTA_ID').AsString)
    then Result := true
    else Result := false;
  end
  else Result := false;
end;

procedure TfrmZdruzevanjeGostov.IzberiPosto;
begin
  PremikZTipkami := false;
  tblRezultat.Edit;
  MasterGost.Nas_Kraj := tblListaPoste.FieldByName('NAZIVPOSTA').AsString;
  MasterGost.Nas_Posta := tblListaPoste.FieldByName('POSTA_ID').AsString;
  tblRezultat.FieldByName('NAS_POSTA').AsString := tblListaPoste.FieldByName('POSTA_ID').AsString;
  tblRezultat.FieldByName('NAS_KRAJ').AsString := tblListaPoste.FieldByName('NAZIVPOSTA').AsString;
  pnlDrzava.Visible := false;
  RefreshRezultat;
  grdRezultat.SetFocus;
end;

procedure TfrmZdruzevanjeGostov.IzberiDrzavo;
begin
  PremikZTipkami := false;
  tblRezultat.Edit;
  MasterGost.Drzava_ID := tblListaDrzav.FieldByName('DRZAVA_ID').AsInteger;
  tblRezultat.FieldByName('DRZAVA_ID').AsInteger := tblListaDrzav.FieldByName('DRZAVA_ID').AsInteger;
  tblRezultat.FieldByName('NAZIV_DRZAVA').AsString := tblListaDrzav.FieldByName('NAZIV').AsString;
  pnlDrzava.Visible := false;
  SprazniNaslove;
  RefreshRezultat;
  grdRezultat.SetFocus;
end;

procedure TfrmZdruzevanjeGostov.NastaviStatusVezi(Veza_ID : integer; Status : integer);
var UpdateStatusSQL : TFDQuery;
begin
  UpdateStatusSQL := TFDQuery.Create(self);
  UpdateStatusSQL.ConnectionName := 'DBRECEPC';
  UpdateStatusSQL.SQL.Text := 'UPDATE DUPLIKAT_VEZA SET STATUS = :STATUS,DATUM_SPREMEMBE=:DATUM_SPR WHERE VEZA_ID = :VEZA_ID';
  UpdateStatusSQL.ParamByName('STATUS').AsInteger := Status;
  UpdateStatusSQL.ParamByName('DATUM_SPR').AsDateTime := Now;
  UpdateStatusSQL.ParamByName('VEZA_ID').AsInteger := Veza_ID;
  UpdateStatusSQL.ExecSQL;
end;

function TfrmZdruzevanjeGostov.NajdiGosta(RecNo : integer) : TGost;
var i :integer;
begin
  for i := 0 to ListaGostov.Count - 1 do
  begin
    if(TGostRecord(ListaGostov[i]).RecNum = RecNo) then
    begin
      Result := TGostRecord(ListaGostov[i]).GostReferenca;
      Exit;
    end;
  end;

  Result := nil;
end;

constructor TGostRecord.Create(curGost : TGost; curRecNo : Integer);
begin
  GostReferenca := curGost;
  RecNum := curRecNo;
end;

procedure TfrmZdruzevanjeGostov.btnIzberiDrzavaClick(Sender: TObject);
begin
{
  PremikZTipkami := false;
  tblRezultat.Edit;
  MasterGost.Drzava_ID := tblListaDrzav.FieldByName('DRZAVA_ID').AsInteger;
  tblRezultat.FieldByName('DRZAVA_ID').AsInteger := tblListaDrzav.FieldByName('DRZAVA_ID').AsInteger;
  tblRezultat.FieldByName('NAZIV_DRZAVA').AsString := tblListaDrzav.FieldByName('NAZIV').AsString;
  pnlDrzava.Visible := false;
  SprazniNaslove;
  RefreshRezultat;
  grdRezultat.SetFocus;
  }
end;

procedure TfrmZdruzevanjeGostov.btnOdstraniGostaClick(Sender: TObject);
var i : integer;
RecIdx,VezaID,GostID : integer;
sqlBrisemDuplikat : TFDQuery;
sqlBrisemCRMZdruzitev : TFDQuery;
tempOLD : double;
tempNEW : double;
begin
  if(tblGosti.Active = false) or (tblVeza.Active = false) then Exit;
  if(tblGosti.RecordCount = 0) or (tblVeza.RecordCount = 0) then Exit;
  if(grdwIzbor.Controller.SelectedRecordCount = 0) then Exit;
  if(MasterGost = nil) then
  begin
    ShowMessage('Master Gost ni izbran. Ni mogoèe izbrisati izbora.');
    Exit;
  end;

  //brišem vezo
  if(tblGosti.RecordCount-grdwIzbor.Controller.SelectedRecordCount < 2) then
  begin
    if (MessageDlg('Z brisanjem trenutnega izbora ostaneta manj kot dva gosta v paketu. IZBRISAN bo celoten paket povezav.',mtConfirmation, mbOKCancel, 0) = mrOK) then
    begin
      grdw.OnFocusedRecordChanged := nil;
      VezaID := tblVeza.FieldByName('VEZA_ID').AsInteger;

      sqlBrisemDuplikat := TFDQuery.Create(self);
      sqlBrisemDuplikat.ConnectionName := 'DBRECEPC';
      sqlBrisemDuplikat.SQL.Text := 'DELETE FROM DUPLIKAT_VEZA WHERE VEZA_ID = :VEZA_ID';
      sqlBrisemDuplikat.ParamByName('VEZA_ID').AsInteger := VezaID;
      sqlBrisemDuplikat.ExecSQL;
      sqlBrisemDuplikat.Free;

      MasterGost := nil;
      tblVeza.CancelUpdates;
      grdw.OnFocusedRecordChanged := grdwFocusedRecordChanged;
      tblVeza.Refresh;
      RefreshRezultat;
    end;
  end
  else
  begin
    for i := 0 to grdwIzbor.Controller.SelectedRecordCount - 1 do
    begin
      grdw.OnFocusedRecordChanged := nil;
      RecIdx := grdwIzbor.Controller.SelectedRecords[i].RecordIndex;
      VezaID := tblVeza.FieldByName('VEZA_ID').AsInteger;
      GostID := grdwIzbor.DataController.Values[RecIdx, grdwIzbor.DataController.GetItemByFieldName('GOST_ID').Index];

      if(MasterGost.Gost_ID = GostID) then
      begin
        ShowMessage('Master Gosta ne morate izbrisati iz izbora èe ni eden izmed zadnjih dveh.');
        grdw.OnFocusedRecordChanged := grdwFocusedRecordChanged;
        Abort;
      end;
    end;

    if (MessageDlg('Ali res želite IZBRISATI trenutno izbrane goste iz te veze duplikatov?',mtConfirmation, mbOKCancel, 0) = mrOK) then
    begin


      grdw.OnFocusedRecordChanged := nil;

      for i := 0 to grdwIzbor.Controller.SelectedRecordCount - 1 do
      begin
        RecIdx := grdwIzbor.Controller.SelectedRecords[i].RecordIndex;
        VezaID := tblVeza.FieldByName('VEZA_ID').AsInteger;
        GostID := grdwIzbor.DataController.Values[RecIdx, grdwIzbor.DataController.GetItemByFieldName('GOST_ID').Index];

        sqlBrisemDuplikat := TFDQuery.Create(self);
        sqlBrisemDuplikat.ConnectionName := 'DBRECEPC';
        sqlBrisemDuplikat.SQL.Text := 'DELETE FROM DUPLIKAT_VEZA WHERE VEZA_ID = :VEZA_ID AND GOST_ID = :GOST_ID';
        sqlBrisemDuplikat.ParamByName('VEZA_ID').AsInteger := VezaID;
        sqlBrisemDuplikat.ParamByName('GOST_ID').AsInteger := GostID;
        sqlBrisemDuplikat.ExecSQL;
        sqlBrisemDuplikat.Free;
      end;

      grdw.OnFocusedRecordChanged := grdwFocusedRecordChanged;

      tblVeza.CancelUpdates;
      tblVeza.Refresh;
      RefreshRezultat;
    end;
  end;
end;

procedure TfrmZdruzevanjeGostov.btnPrekliciDrzavaClick(Sender: TObject);
begin
  PremikZTipkami := false;
  pnlDrzava.Visible := false;
  RefreshRezultat;
end;

procedure TfrmZdruzevanjeGostov.btnStornoZdruzitveGostaClick(Sender: TObject);
begin
  //NYI

  //Preveri èe je ta združitev zadnja, za tega master gosta

  //Èe ni opozori uporabnika na to da je kasneje še bila dodatna ureditev na tem gostu

  //Èe je potem restoriraj originalne recorde v tabeli gost

  //??? za CRM_ZDRUŽITEV

  //Nastavi recorde v DUPLIKAT_VEZA na STATUS = -1
end;

procedure TfrmZdruzevanjeGostov.btnZapriOknoClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmZdruzevanjeGostov.btnZdruziGosteClick(Sender: TObject);
var
CRMZdruzitevInsert,UpdateMasterGost : TFDQuery;
i : integer;
vezaID : integer;
begin
  if(MasterGost = nil) then
  begin
    ShowMessage('Master Gost ni izbran.');
    Exit;
  end;

  if(JeDrzavaVeljavna(tblRezultat.FieldByName('DRZAVA_ID').AsInteger) = true) then
  begin
    if (MessageDlg('Ali želite združiti goste na seznamu v vezi?',mtConfirmation, mbOKCancel, 0) = mrOK) then
    begin
      vezaID := tblVeza.FieldByName('VEZA_ID').AsInteger;

      if(ObstajaVezaVArhivu(vezaID) = false) then
      begin
        PreveriInNastaviNovegaMasteraNaVezaDuplikat;
        MasterGost.UpdateDBMasterRecord(vezaID);
        NastaviStatusVezi(vezaID,1);
        tblVeza.Refresh;
        ShowMessage('Združevanje opravljeno.');
      end
      else ShowMessage('Združevanje te veze je že bilo opravljeno, izberite drugo vezo.');
    end;
  end
  else ShowMessage('Izberite veljavno državo.');
end;

procedure TfrmZdruzevanjeGostov.chkPrikazUrejenihPropertiesEditValueChanged(
  Sender: TObject);
begin
  if(chkPrikazUrejenih.Checked)
  then grdw.FilterRow.Visible := true
  else grdw.FilterRow.Visible := false;

  tblVeza.Active := false;
  tblVeza.Active := true;
end;

procedure TfrmZdruzevanjeGostov.FormCreate(Sender: TObject);
begin
  lbl_warning.Caption := '';
  tblListaDrzav.Active := true;
  
  if(MsSQL = true) then
  begin
    sqlGostiPZ_Kartica.Destroy;
    sqlGostiVIR_Pridobitve.Destroy;
    sqlGostiSTRM_Pristopa.Destroy;
    sqlGostiOPERATER_PRISTOPA.Destroy;
    sqlGostiDATUM_PRISTOPA.Destroy;
    sqlGostiSKUPAJ_TOCKE.Destroy;
    sqlGostiKORISCENE_TOCKE.Destroy;
    sqlGostiCRM_OBRAZEC_PODPISAN.Destroy;
    sqlGostiCRM_DATUM_PODPISA.Destroy;
    sqlGostiCRM_STATUS_CLANSTVA.Destroy;
    sqlGostiPZ.Destroy;
    sqlGostiSTATUS.Destroy;

    tblGostiPZ_Kartica.Destroy;
    tblGostiVIR_Pridobitve.Destroy;
    tblGostiSTRM_Pristopa.Destroy;
    tblGostiOPERATER_PRISTOPA.Destroy;
    tblGostiDATUM_PRISTOPA.Destroy;
    tblGostiSKUPAJ_TOCKE.Destroy;
    tblGostiKORISCENE_TOCKE.Destroy;
    tblGostiCRM_OBRAZEC_PODPISAN.Destroy;
    tblGostiCRM_DATUM_PODPISA.Destroy;
    tblGostiCRM_STATUS_CLANSTVA.Destroy;
    tblGostiPZ.Destroy;
    tblGostiSTATUS.Destroy;

    grdwIzborPZ.Visible := false;
    grdwStatus.Visible := false;
  end;
end;

procedure TfrmZdruzevanjeGostov.FormShow(Sender: TObject);
begin
  if(tblVeza.Active = false)
  then tblVeza.Active := true
  else tblVeza.Refresh;

  {
  if(sqlListaDrzav.Active = false)
  then sqlListaDrzav.Active := true;
  }
end;

procedure TfrmZdruzevanjeGostov.RefreshRezultat;
var colIdx,recIdx : Integer;
begin
  if(MasterGost = nil) then
  begin
    grdwRezultat.DataController.RecordCount := 0;
    Exit;
  end;

  {
  with grdwRezultat.DataController do
  begin
    RecordCount := 1;
    colIdx := grdwRezultat.DataController.GetItemByFieldName('GOST_ID').Index;
    Values[0 , colIdx] := MasterGost.Gost_ID;
  end;
  }


  if(tblRezultat.Active = false) then tblRezultat.Active := true;
  grdwRezultat.DataController.RecordCount := 0;
  //tblRezultat.Append;
  tblRezultat.CancelUpdates;
  with grdwRezultat.DataController do
  begin
    Append;

    tblRezultat.FieldByName('IME').AsString := MasterGost.Ime;
    tblRezultat.FieldByName('PRIIMEK').AsString := MasterGost.Priimek;
    tblRezultat.FieldByName('DAT_ROJSTVA').AsDateTime := MasterGost.Dat_Rojstva;
    tblRezultat.FieldByName('KRAJ_ROJSTVA').AsString := MasterGost.Kraj_Rojstva;
    tblRezultat.FieldByName('NAS_POSTA').AsString := MasterGost.Nas_Posta;
    tblRezultat.FieldByName('NAS_KRAJ').AsString := MasterGost.Nas_Kraj;
    tblRezultat.FieldByName('NAS_ULICA').AsString := MasterGost.Nas_Ulica;
    tblRezultat.FieldByName('OPOMBA').AsString := MasterGost.Opomba;
    tblRezultat.FieldByName('DRZAVA_ID').AsInteger := MasterGost.Drzava_ID;
    if(tblListaDrzav.Active = false) then tblListaDrzav.Active := true;
    tblListaDrzav.Locate('DRZAVA_ID',MasterGost.Drzava_ID,[]);
    tblRezultat.FieldByName('NAZIV_DRZAVA').AsString := tblListaDrzav.FieldByName('NAZIV').AsString;
    tblRezultat.FieldByName('SPOL').AsString := MasterGost.Spol;
    tblRezultat.FieldByName('EMSO').AsString := MasterGost.EMSO;
    tblRezultat.FieldByName('TEL').AsString := MasterGost.Tel;
    tblRezultat.FieldByName('TEL_GSM').AsString := MasterGost.Tel_GSM;
    tblRezultat.FieldByName('FAX').AsString := MasterGost.FAX;
    tblRezultat.FieldByName('EMAIL').AsString := MasterGost.EMail;
    tblRezultat.FieldByName('TITULA').AsString := MasterGost.Titula;
    tblRezultat.FieldByName('GOST_ID').AsFloat := MasterGost.Gost_ID;
  end;
  
end;

procedure TfrmZdruzevanjeGostov.tblRezultatBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  Abort;
end;

procedure TfrmZdruzevanjeGostov.tblVezaBeforeOpen(DataSet: TDataSet);
begin
  sqlVeza.SQL.Text := 'SELECT VEZA_ID,G.NAZIV,DV.STATUS,DV.DATUM_SPREMEMBE,DV.OSEBA_ID,O.NAZIV OSEBA_NAZIV,';
  sqlVeza.SQL.Append(' CASE STATUS WHEN 0 THEN ''Odprto'' WHEN 1 THEN ''V teku'' ELSE ''Obdelano'' END AS STATUS_STRING FROM DUPLIKAT_VEZA DV LEFT OUTER JOIN');
  sqlVeza.SQL.Append(' GOST G ON G.GOST_ID = DV.GOST_ID LEFT OUTER JOIN OSEBJE O ON DV.OSEBA_ID = O.OSEBA_ID WHERE DV.MASTER = 1');

  if(chkPrikazUrejenih.Checked) then
  begin
    sqlVeza.SQL.Append(' AND DV.STATUS IN (0,1,2)');
  end
  else
  begin
    sqlVeza.SQL.Append(' AND DV.STATUS = 0');
  end;

  sqlVeza.SQL.Append(' ORDER BY VEZA_ID');
end;

procedure TfrmZdruzevanjeGostov.PocistiObstojeceKontrole;
var
i :integer;
begin
  for i := 0 to sbContent.ControlCount - 1 do
  begin
    if(sbContent.Controls[i] is TcxRadioGroup) then
    begin
      sbContent.Controls[i].Free;
    end;
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwDrzavaCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  IzberiDrzavo;
end;

procedure TfrmZdruzevanjeGostov.grdwDrzavaKeyPress(Sender: TObject;
  var Key: Char);
begin
  if(Key = #13) then
  begin
    IzberiDrzavo;
  end
  else if (Key = #27) then
  begin
    btnPrekliciDrzavaClick(Sender);
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwPosteCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  IzberiPosto;
end;

procedure TfrmZdruzevanjeGostov.grdwPosteKeyPress(Sender: TObject;
  var Key: Char);
begin
  if(Key = #13) then
  begin
    IzberiPosto;
  end
  else if (Key = #27) then
  begin
    btnPrekliciDrzavaClick(Sender);
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwDrzavaSelectionChanged(
  Sender: TcxCustomGridTableView);
begin
  PremikZTipkami := true;
end;

procedure TfrmZdruzevanjeGostov.grdwFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var curVeza : integer;
var ListaOznacenihGostov : TList;
begin
  if(tblVeza.Active = false) then Exit;
  if(tblVeza.RecordCount = 0) then Exit;
  
  curVeza := AFocusedRecord.Values[0];
  if(ListaGostov = nil) then ListaGostov := TList.Create;
  NaloziPrimerjavoGostov(curVeza);
  ListaOznacenihGostov := VrniListoGostovKotListoTGost;

  //LAHKO SAMO V PRIEMRU DA NOBEN IZMED GOSTOV NIMA ZZZS/CRM / ALI ÈE NI ZZZS & IMA VEÈ GOSTOV CRM
  if(frmIskanjeGostov.AliNobenGostNimaZZZS(ListaOznacenihGostov) and frmIskanjeGostov.AliNobenGostNimaCRM(ListaOznacenihGostov)) then
  begin
    grdwIzborOznaceno.Options.Editing := true;
    lbl_warning.Caption := '';
  end
  else if(frmIskanjeGostov.AliNobenGostNimaZZZS(ListaOznacenihGostov) and frmIskanjeGostov.ImaVecGostovCRM(ListaOznacenihGostov)) then
  begin
    grdwIzborOznaceno.Options.Editing := true;
    lbl_warning.Caption := '';
  end
  else
  begin
    lbl_warning.Caption := 'Menjava master gosta v tej vezi ni mogoèa zaradi pravil o ZZZS Številkah / CRM.';
    grdwIzborOznaceno.Options.Editing := false;
  end;

  if(tblVeza.FieldByName('STATUS').AsInteger = 1) then
  begin
    btnZdruziGoste.Enabled := false;
    btnOdstraniGosta.Enabled := false;
    grdwIzborOznaceno.Options.Editing := false;
    //btnStornirajZdruzitevGosta.Enabled := true;
  end
  else if(tblVeza.FieldByName('STATUS').AsInteger = 0) then
  begin
    btnZdruziGoste.Enabled := true;
    btnOdstraniGosta.Enabled := true;
    PripraviPoste();
    //btnStornirajZdruzitevGosta.Enabled := false;
  end
  else
  begin
    btnZdruziGoste.Enabled := false;
    btnOdstraniGosta.Enabled := false;
    grdwIzborOznaceno.Options.Editing := false;
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwIzborCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; 
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
  var
  curCol : TcxGridDBColumn;
  curGost : TGost;
  imePolja : string;
  vrednost : Variant;
begin
  if(tblVeza.FieldByName('STATUS').AsInteger <> 0) then Exit;
  
  if(Mastergost = nil) then
  begin
    ShowMessage('Pred nadalnjim delom, je treba izbrati Master Gosta v katerega se bo izvajalo združevanje.');
    Exit;
  end;
  
  curCol := ACellViewInfo.Item as TcxGridDBColumn;
  curGost := NajdiGosta(tblGosti.RecNo);
  
  imePolja := curCol.DataBinding.FieldName;

  if(imePolja = 'NAZIV') then
  begin
    MasterGost.SetFieldValues('IME',curGost.Ime);
    MasterGost.SetFieldValues('PRIIMEK',curGost.Priimek);
  end
  else if ((imePolja = 'NAS_KRAJ') or (imePolja = 'NAS_POSTA') or (imePolja = 'NAS_ULICA')) then
  begin
    MasterGost.SetFieldValues('NAS_KRAJ',curGost.Nas_Kraj);
    MasterGost.SetFieldValues('NAS_POSTA',curGost.Nas_Posta);
    MasterGost.SetFieldValues('NAS_ULICA',curGost.Nas_Ulica);
  end
  else if (imePolja = 'NAZIV_DRZAVA') then
  begin
    MasterGost.SetFieldValues('DRZAVA_ID',curGost.Drzava_ID);
  end
  else if (imePolja = 'GOST_ID')
  or (imePolja = 'PZ')
  or (imePolja = 'STATUS')
  then
  begin
    //NI DOVOLJENO
  end
  else
  begin
    vrednost := curGost.GetFieldByNameAsVariant(imePolja);

    try
      if(vrednost <> null)
      then MasterGost.SetFieldValues(imePolja,vrednost);
    except
    on E : Exception do
      ShowMessage('Prenos izbranega podatka na master gosta ni bil uspešen.' + E.ClassName + ': ' + E.Message);
    end;
  end;

  RefreshRezultat;
end;

procedure TfrmZdruzevanjeGostov.grdwIzborCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var FDone: Boolean);
  var ColIdx,GostIDIndex : integer;
begin
  ColIdx := grdwIzbor.DataController.GetItemByFieldName('OZNACENO').Index;

  if(AViewInfo.GridRecord.Values[ColIdx] = 1) then
  begin
    ACanvas.Font.Style := [fsBold];
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwIzborOZNACENOPropertiesEditValueChanged(
  Sender: TObject);
var recNo,topRecIndex : integer;
var vrednost : integer;
//var ABookmark : string;
var ABookmark : TBookmark;
var curRecNo : integer;
var curCheckbox : TcxCheckBox;
var bVseOk : boolean;
var ListaOznacenihGostov : TList;
var PreviousMasterGost : TGost;
begin

  curCheckbox := Sender as TcxCheckBox;

  //Èe je klik na istega pol ne naredi niè
  if(curCheckbox.Checked = false) then
  begin
    curCheckbox.Properties.OnEditValueChanged := nil;
    curCheckbox.Checked := not curCheckbox.Checked;
    curCheckbox.Properties.OnEditValueChanged := grdwIzborOZNACENOPropertiesEditValueChanged;
    Abort;
  end;

  if (MessageDlg('Ali želite zamenjati MASTER gosta v tej vezi?',mtConfirmation, mbOKCancel, 0) = mrOK) then
  begin
    curRecNo := tblGosti.RecNo;

    ListaOznacenihGostov := VrniListoGostovKotListoTGost;
    PreviousMasterGost := MasterGost;

    //LAHKO SAMO V PRIEMRU DA NOBEN IZMED GOSTOV NIMA ZZZS/CRM / ALI ÈE NI ZZZS & IMA VEÈ GOSTOV CRM
    if(frmIskanjeGostov.AliNobenGostNimaZZZS(ListaOznacenihGostov) and frmIskanjeGostov.AliNobenGostNimaCRM(ListaOznacenihGostov)) then
    begin
      //VSE OK
    end
    else if(frmIskanjeGostov.AliNobenGostNimaZZZS(ListaOznacenihGostov) and frmIskanjeGostov.ImaVecGostovCRM(ListaOznacenihGostov)) then
    begin
      //VSE OK
    end
    else
    begin
      curCheckbox.Properties.OnEditValueChanged := nil;
      curCheckbox.Checked := not curCheckbox.Checked;
      curCheckbox.Properties.OnEditValueChanged := grdwIzborOZNACENOPropertiesEditValueChanged;
      Abort;
    end;

    if(curCheckbox.Checked)
    then MasterGost := TGost.Create(tblGosti.FieldByName('GOST_ID').AsFloat)
    else MasterGost := nil;
  
    if(tblGosti.Active) then
    begin
    grdwIzbor.Controller.EditingController.HideEdit(True);
    grdwIzbor.BeginUpdate;
    try
      vrednost := 0;
      ABookmark := tblGosti.Bookmark;
      grdwIzbor.DataController.BeginLocate;
      try
        tblGosti.First;
        while not tblGosti.Eof do
        begin
          if (tblGosti.FieldByName('OZNACENO').Value = 1) and (curRecNo <> tblGosti.RecNo) then
          begin
            tblGosti.Edit;
            tblGosti.FieldByName('OZNACENO').Value := 0;
          end;

          tblGosti.Next;
        end;
        tblGosti.Bookmark := ABookmark;
      finally
        grdwIzbor.DataController.EndLocate;
      end;
    finally
      grdwIzbor.EndUpdate;
      grdwIzbor.Controller.EditingController.ShowEdit;
      UpdateVezaDuplikat(tblVeza.FieldByName('VEZA_ID').AsInteger,PreviousMasterGost.GOST_ID,0);
      UpdateVezaDuplikat(tblVeza.FieldByName('VEZA_ID').AsInteger,MasterGost.GOST_ID,1);
    end;

    RefreshRezultat;

    end;
  end
  else
  begin
    curCheckbox.Properties.OnEditValueChanged := nil;
    curCheckbox.Checked := not curCheckbox.Checked;
    curCheckbox.Properties.OnEditValueChanged := grdwIzborOZNACENOPropertiesEditValueChanged;
    Abort;
  end;
end;


procedure TfrmZdruzevanjeGostov.grdwIzborStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  var AColumn : TcxCustomGridTableItem;
  var VrednostZZZS : string;
  var VrednostCRM : integer;
  var CRM,ZZZS : boolean;
begin
 CRM := false;
 ZZZS := false;

 AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('ZZZSSTEV');

 if(VarIsNull(ARecord.Values[AColumn.Index]))
 then ZZZS := false
 else
 begin
    VrednostZZZS := VarToStr(ARecord.Values[AColumn.Index]);
    if VrednostZZZS <> '' then ZZZS := true;
 end;

 AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('CRM');
 if(VarIsNull(ARecord.Values[AColumn.Index]))
 then CRM := false
 else
 begin
   VrednostCRM := Variant(ARecord.Values[AColumn.Index]);
   if VrednostCRM = 1 then CRM := true;
 end;

 if(CRM and not ZZZS) then AStyle := frmIskanjeGostov.crmStyle
 else if(ZZZS and not CRM) then AStyle := frmIskanjeGostov.zzzsStyle
 else if (CRM and ZZZS) then AStyle := frmIskanjeGostov.zzzsCRMstyle;
end;

{
procedure TfrmZdruzevanjeGostov.grdwIzborStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
  var AColumn : TcxCustomGridTableItem;
  var VrednostZZZS : string;
  var VrednostCRM : integer;
  var CRM,ZZZS : boolean;
begin
 CRM := false;
 ZZZS := false;

 AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('ZZZSSTEV');

 if(VarIsNull(ARecord.Values[AColumn.Index]))
 then ZZZS := false
 else
 begin
    VrednostZZZS := VarToStr(ARecord.Values[AColumn.Index]);
    if VrednostZZZS <> '' then ZZZS := true;
 end;

 AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('CRM');
 if(VarIsNull(ARecord.Values[AColumn.Index]))
 then CRM := false
 else
 begin
   VrednostCRM := Variant(ARecord.Values[AColumn.Index]);
   if VrednostCRM = 1 then CRM := true;
 end;

 if(CRM and not ZZZS) then AStyle := frmIskanjeGostov.crmStyle
 else if(ZZZS and not CRM) then AStyle := frmIskanjeGostov.zzzsStyle
 else if (CRM and ZZZS) then AStyle := frmIskanjeGostov.zzzsCRMstyle;
end;
}
procedure TfrmZdruzevanjeGostov.grdwPosteSelectionChanged(
  Sender: TcxCustomGridTableView);
begin
  PremikZTipkami := true;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatDAT_ROJSTVAPropertiesCloseUp(
  Sender: TObject);
begin
  MasterGost.Dat_Rojstva := (Sender as TcxDateEdit).Date;
  RefreshRezultat;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatDRZAVA_IDPropertiesChange(
  Sender: TObject);
var AItemList: TcxFilterCriteriaItemList;
value : string;
begin
  value := (Sender as TcxMaskEdit).Text;
  grdwDrzava.DataController.Filter.Active := false;
  
  with grdwDrzava.DataController.Filter do
  begin
    BeginUpdate;
    try
      Root.Clear;
      Root.BoolOperatorKind := fboOr;
      Root.AddItem(grdwDrzavaDRZAVA_ID, foLike, value + '%', value + '%');
    finally
      EndUpdate;
    end;
  end;

  grdDrzava.Levels[0].GridView := grdwDrzava;
  grdwDrzava.DataController.Filter.Active := true;
  pnlDrzava.Left := ZracunajLeftPozicijoPanelaZaPrikaz(grdwRezultatDRZAVA_ID);
  pnlDrzava.Visible := true;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatNAZIV_DRZAVAPropertiesChange(
  Sender: TObject);
var AItemList: TcxFilterCriteriaItemList;
value : string;
begin
  value := (Sender as TcxTextEdit).Text;

  grdwDrzava.DataController.Filter.Active := false;

  with grdwDrzava.DataController.Filter do
  begin
    BeginUpdate;
    try
      Root.Clear;
      Root.BoolOperatorKind := fboOr;
      Root.AddItem(grdwDrzavaNAZIV, foLike, value + '%', value + '%');
    finally
      EndUpdate;
    end;
  end;

  grdDrzava.Levels[0].GridView := grdwDrzava;
  grdwDrzava.DataController.Filter.Active := true;
  pnlDrzava.Left := ZracunajLeftPozicijoPanelaZaPrikaz(grdwRezultatNAZIV_DRZAVA);
  pnlDrzava.Visible := true;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatNAS_POSTAPropertiesChange(
  Sender: TObject);
var ImaPoste : Variant;
value : string;
begin
  ImaPoste := tblListaDrzav.FieldByName('SIFRANT_POST').AsVariant;

  if(VarIsNull(ImaPoste)) then Exit
  else
  begin
    value := (Sender as TcxTextEdit).Text;

    grdwPoste.DataController.Filter.Active := false;

    with grdwPoste.DataController.Filter do
    begin
      BeginUpdate;
      try
        Root.Clear;
        Root.BoolOperatorKind := fboOr;
        Root.AddItem(grdwPostePOSTA_ID, foLike, value + '%', value + '%');
      finally
        EndUpdate;
      end;
    end;

    grdDrzava.Levels[0].GridView := grdwPoste;
    grdwPoste.DataController.Filter.Active := true;
    pnlDrzava.Left := ZracunajLeftPozicijoPanelaZaPrikaz(grdwRezultatNAS_POSTA);
    pnlDrzava.Visible := true;
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatNAS_KRAJPropertiesChange(
  Sender: TObject);
var ImaPoste : Variant;
value : string;
begin
  ImaPoste := tblListaDrzav.FieldByName('SIFRANT_POST').AsVariant;

  if(VarIsNull(ImaPoste)) then Exit
  else
  begin
    value := (Sender as TcxTextEdit).Text;

    grdwPoste.DataController.Filter.Active := false;

    with grdwPoste.DataController.Filter do
    begin
      BeginUpdate;
      try
        Root.Clear;
        Root.BoolOperatorKind := fboOr;
        Root.AddItem(grdwPosteNAZIVPOSTA, foLike, value + '%', value + '%');
      finally
        EndUpdate;
      end;
    end;

    grdDrzava.Levels[0].GridView := grdwPoste;
    grdwPoste.DataController.Filter.Active := true;
    pnlDrzava.Left := ZracunajLeftPozicijoPanelaZaPrikaz(grdwRezultatNAS_KRAJ);
    pnlDrzava.Visible := true;
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if((Key = VK_UP) or (Key = VK_DOWN) or (Key = VK_NEXT) or (Key = VK_PRIOR)) and (pnlDrzava.Visible = false) then
  begin
   Exit;
  end;
  
  if(Key = VK_UP) then
  begin
    PremikZTipkami := true;
    grdDrzava.SetFocus;
  end
  else if (Key = VK_DOWN) then
  begin
    PremikZTipkami := true;
    grdDrzava.SetFocus;
  end
  else if (Key = VK_NEXT) then
  begin
    PremikZTipkami := true;
    grdDrzava.SetFocus;
  end
  else if (Key = VK_PRIOR) then
  begin
    PremikZTipkami := true;
    grdDrzava.SetFocus;
  end
  else if (Key = VK_ESCAPE) then
  begin
    //if(pnlDrzava.Visible) then btnPrekliciDrzavaClick(Sender);
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatEMAILPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.EMail := (Sender as TcxTextEdit).Text;
  RefreshRezultat;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatEMSOPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.EMSO := (Sender as TcxTextEdit).Text;
  RefreshRezultat;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatFAXPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Fax := (Sender as TcxTextEdit).Text;
  RefreshRezultat;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatIMEPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Ime := (Sender as TcxTextEdit).Text;
  MasterGost.GenerirajNaziv;
  RefreshRezultat;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if(Key = VK_ESCAPE) then
 begin
  btnPrekliciDrzavaClick(Sender);
  Abort;
 end;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatKRAJ_ROJSTVAPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Kraj_Rojstva := (Sender as TcxTextEdit).Text;
  RefreshRezultat;
end;



procedure TfrmZdruzevanjeGostov.grdwRezultatNAS_KRAJPropertiesEditValueChanged(
  Sender: TObject);
  var ImaPoste : Variant;
  Value : string;
begin


  if(VarIsNull((Sender as TcxTextEdit).EditValue)) then
  begin
    tblRezultat.FieldByName('NAS_KRAJ').AsString := tblRezultat.FieldByName('NAS_KRAJ').OldValue;
    RefreshRezultat;
    Exit;
  end;

  Value := (Sender as TcxTextEdit).EditValue;

  ImaPoste := tblListaDrzav.FieldByName('SIFRANT_POST').AsVariant;

  if(VarIsNull(ImaPoste)) then
  begin
    MasterGost.Nas_Kraj := (Sender as TcxTextEdit).Text;
    RefreshRezultat;
  end
  else
  begin
    if(JePostaVeljavna(Value,0)) then
    begin
      IzberiPosto;
    end
    else
    begin
      if(grdwPoste.DataController.FilteredRecordCount = 0) then
      begin
        grdwPoste.DataController.Filter.Active := false;
        tblListaPoste.Locate('NAZIVPOSTA',tblRezultat.FieldByName('NAS_KRAJ').OldValue,[]);
        IzberiPosto;
      end
      else
      begin
        if(PremikZTipkami = false) then
        begin
          grdwPoste.DataController.FocusedRowIndex := 0;
          grdwPoste.Controller.FocusedRow.Selected := True;
          IzberiPosto;
        end;
      end;
    end;
  end;
end;



procedure TfrmZdruzevanjeGostov.grdwRezultatNAS_POSTAPropertiesEditValueChanged(
  Sender: TObject);
  var ImaPoste : Variant;
  var Value : string;
begin
  if(VarIsNull((Sender as TcxTextEdit).EditValue)) then
  begin
    tblRezultat.FieldByName('NAS_POSTA').AsString := tblRezultat.FieldByName('NAS_POSTA').OldValue;
    RefreshRezultat;
    Exit;
  end;

  Value := (Sender as TcxTextEdit).EditValue;

  ImaPoste := tblListaDrzav.FieldByName('SIFRANT_POST').AsVariant;

  if(VarIsNull(ImaPoste)) then
  begin
    MasterGost.Nas_Posta := (Sender as TcxTextEdit).Text;
    RefreshRezultat;
  end
  else
  begin
    if(JePostaVeljavna(Value,1)) then
    begin
      IzberiPosto;
    end
    else
    begin
      if(grdwPoste.DataController.FilteredRecordCount = 0) then
      begin
        grdwPoste.DataController.Filter.Active := false;
        tblListaPoste.Locate('POSTA_ID',tblRezultat.FieldByName('NAS_POSTA').OldValue,[]);
        IzberiPosto;
      end
      else
      begin
        if(PremikZTipkami = false) then
        begin
          grdwPoste.DataController.FocusedRowIndex := 0;
          grdwPoste.Controller.FocusedRow.Selected := True;
          IzberiPosto;
        end;
      end;
    end;
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatNAS_ULICAPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Nas_Ulica := (Sender as TcxTextEdit).Text;
  RefreshRezultat;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatDRZAVA_IDPropertiesCloseUp(
  Sender: TObject);
  var Value : integer;
begin
  if(VarIsNull((Sender as TcxMaskEdit).EditValue)) then
  begin
    tblRezultat.FieldByName('NAZIV_DRZAVA').AsInteger := tblRezultat.FieldByName('NAZIV_DRZAVA').OldValue;
    RefreshRezultat;
    Exit;
  end;

  Value := (Sender as TcxMaskEdit).EditValue;
  if(JeDrzavaVeljavna(Value)) then
  begin
    IzberiDrzavo;
  end
  else
  begin
    if(PremikZTipkami = false) then
    begin
      grdwDrzava.DataController.FocusedRowIndex := 0;
      grdwDrzava.Controller.FocusedRow.Selected := True;
      IzberiDrzavo;
    end;
  end;;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatNAZIV_DRZAVAPropertiesCloseUp(
  Sender: TObject);
var value : string;
begin
  if(VarIsNull((Sender as TcxTextEdit).EditValue)) then
  begin
    tblRezultat.FieldByName('NAZIV_DRZAVA').AsString := tblRezultat.FieldByName('NAZIV_DRZAVA').OldValue;
    RefreshRezultat;
    Exit;
  end;

  Value := (Sender as TcxTextEdit).EditValue;

  if(JeDrzavaVeljavna(Value)) then
  begin
    IzberiDrzavo;
  end
  else
  begin
    if(PremikZTipkami = false) then
    begin
      grdwDrzava.DataController.FocusedRowIndex := 0;
      grdwDrzava.Controller.FocusedRow.Selected := True;
      IzberiDrzavo;
    end;
  end;
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatOPOMBAPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Opomba := (Sender as TcxTextEdit).Text;
  RefreshRezultat;  
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatPRIIMEKPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Priimek := (Sender as TcxTextEdit).Text;
  MasterGost.GenerirajNaziv;
  RefreshRezultat;  
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatSPOLPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Spol := (Sender as TcxMaskEdit).Text;
  RefreshRezultat;  
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatTELPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Tel := (Sender as TcxTextEdit).Text;
  RefreshRezultat;  
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatTEL_GSMPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Tel_GSM := (Sender as TcxTextEdit).Text;
  RefreshRezultat;  
end;

procedure TfrmZdruzevanjeGostov.grdwRezultatTITULAPropertiesEditValueChanged(
  Sender: TObject);
begin
  MasterGost.Titula := (Sender as TcxTextEdit).Text;
  RefreshRezultat;  
end;

procedure TfrmZdruzevanjeGostov.NaloziPrimerjavoGostov(curVeza : integer);
var
interniGosti : TFDQuery;
Gosti : TList;
GostiID : array of Integer;
curGroup : TcxRadioGroup;
curItem : TcxRadioGroupItem;
i,stevecFieldov : integer;
dolzina : integer;
curGost : TGost;
curGostRecord : TGostRecord;
margin : integer;
curField : TField;
FieldPointer : Pointer;
begin

  margin := 5;
  tblGosti.Active := false;

  if(MsSQL = false) then
  begin
    sqlGosti.SQL.Text := ' SELECT 0 AS OZNACENO,VD.MASTER,';
    sqlGosti.SQL.Append(' DECODE(GOST.CRM,1,CRMRAZRED.OPIS,null) as PZ,');
    sqlGosti.SQL.Append(' SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status,');
  end
  else sqlGosti.SQL.Text := 'SELECT 0.0 AS OZNACENO,VD.MASTER,';

  sqlGosti.SQL.Append(' DRZAVA.NAZIV AS NAZIV_DRZAVA,');
  sqlGosti.SQL.Append(' GOST.*');
  sqlGosti.SQL.Append(' FROM DUPLIKAT_VEZA VD');
  sqlGosti.SQL.Append(' LEFT OUTER JOIN GOST ON VD.GOST_ID = GOST.GOST_ID');
  sqlGosti.SQL.Append(' LEFT OUTER JOIN STATUS_GOSTA ON GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID');
  sqlGosti.SQL.Append(' LEFT OUTER JOIN CRMRAZRED ON GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID');
  sqlGosti.SQL.Append(' LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID');
  sqlGosti.SQL.Append(' WHERE VD.VEZA_ID = :VEZA_ID');
  sqlGosti.SQL.Append(' AND GOST.GOST_ID IS NOT NULL');

  sqlGosti.ParamByName('VEZA_ID').AsInteger := curVeza;
  tblGosti.Active := true;

  tblGosti.DisableControls;
  tblGosti.First;

  ListaGostov.Clear;
  
  while not(tblGosti.Eof) do
  begin
    curGost := TGost.Create(tblGosti.FieldByName('GOST_ID').AsFloat);
    curGost.MasterRecord := tblGosti.FieldByName('MASTER').AsInteger;

    if(tblGosti.FieldByName('MASTER').AsInteger = 1) then
    begin
      tblGosti.Edit;
      tblGosti.FieldByName('OZNACENO').AsInteger := 1;
      MasterGost := TGost.Create(curGost.Gost_ID);
    end;

    curGostRecord := TGostRecord.Create(curGost,tblGosti.RecNo);
    ListaGostov.Add(curGostRecord);
    tblGosti.Next;
  end;
  tblGosti.First;
  tblGosti.EnableControls;

  RefreshRezultat;
  //stevecFieldov := 0;
{
  for curField in dmIskanjeGostov.tblGosti.Fields do
  begin
    if(curField.FieldName = 'OZNACENO')
    then Continue;

    curGroup := TcxRadioGroup.Create(sbContent);
    curGroup.Parent := sbContent;

    curGroup.Properties.Columns := Gosti.Count;
    curGroup.Caption := curField.DisplayLabel;
    curGroup.Height := 50;

    curGroup.Left := margin;
    curGroup.Top := stevecFieldov*curGroup.Height + 2*margin;

    curGroup.Width := pnlTop.Width - (margin*2) - 55;
    curGroup.Anchors := [akLeft,akTop,akRight];

    for i := 0 to Gosti.Count - 1 do
    begin
      curGost := TGost(Gosti[i]);
      curItem := curGroup.Properties.Items.Add;

      if(curField.FieldName = 'GOST_ID') then
      begin
        if(curGost.GostImaZZZSStevilko) then
        begin
          curGroup.ItemIndex := curItem.Index;
          curGroup.Enabled := false;
          curGroup.Properties.ReadOnly := true;
        end;
      end;

      curItem.Caption := curGost.GetFieldByNameAsString(curField.FieldName);
      curItem.Value := curGost.GetFieldByNameAsVariant(curField.FieldName);
    end;
    stevecFieldov := stevecFieldov + 1;
  end;
}
end;

function TfrmZdruzevanjeGostov.ObstajaVezaVArhivu(VezaID : integer) : boolean;
var SqlQuery : TFDQuery;
st : integer;
begin
  SqlQuery := TFDQuery.Create(nil);
  SqlQuery.ConnectionName := 'DBRECEPC';
  SqlQuery.SQL.Text := 'SELECT COUNT(1) AS STEVILO FROM GOST_ZDRUZITEV_BACKUP WHERE ZDRUZEVANJE_VEZA_ID = :VEZA_ID';
  SqlQuery.ParamByName('VEZA_ID').AsInteger := VezaID;
  SqlQuery.Open;

  st := SqlQuery.FieldByName('STEVILO').AsInteger;

  if(st = 0)
  then Result := false
  else Result := true;

  SqlQuery.Close;
  SqlQuery.Free;
end;

end.
