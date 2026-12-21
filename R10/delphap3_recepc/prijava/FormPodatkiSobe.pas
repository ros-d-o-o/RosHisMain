unit FormPodatkiSobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Wwdatsrc, Wwquery, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, ExtCtrls, ComCtrls, 
  Mask, DBCtrls, Buttons, checklst, wwdbedit, Wwdotdot, Wwdbcomb, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPodatkiSobe = class(TForm)
    pnlGlava: TPanel;
    Label1: TLabel;
    lblSoba: TLabel;
    sqlGosti: TFDQuery;
    dsGosti: TwwDataSource;
    Panel1: TPanel;
    grdGosti: TwwDBGrid;
    Panel2: TPanel;
    btnNoviGost: TSpeedButton;
    btnPodatGosta: TSpeedButton;
    Label2: TLabel;
    Panel5: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label31: TLabel;
    prihodOd: TLabel;
    Label19: TLabel;
    REZERVACIJA_ID: TDBEdit;
    POSTAVKA_ID: TDBEdit;
    SKUPINA_ID: TDBEdit;
    skupina: TEdit;
    TIP_GOST_ID: TDBEdit;
    tip_gosta: TEdit;
    TIP_PROGRAM_ID: TDBEdit;
    tip_program: TEdit;
    DAT_PRI: TDBEdit;
    DAT_ODH: TDBEdit;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel6: TPanel;
    grdStoritve: TwwDBGrid;
    Panel7: TPanel;
    btnNovaStor: TSpeedButton;
    btnSpremStor: TSpeedButton;
    btnBrisanjeStor: TSpeedButton;
    SumSob: TLabel;
    Panel8: TPanel;
    Label3: TLabel;
    cbHotel: TCheckBox;
    cbDodatne: TCheckBox;
    Panel9: TPanel;
    Panel10: TPanel;
    Label28: TLabel;
    POPUST_ID: TEdit;
    POPUST: TEdit;
    POPUST_ODS: TEdit;
    Label21: TLabel;
    Label18: TLabel;
    cmbFiksnaCena: TwwDBComboBox;
    Label29: TLabel;
    JEZIKOVNA_SKUPINA: TEdit;
    JEZIKOVNASKUPINA: TEdit;
    Label32: TLabel;
    DBEdit1: TDBEdit;
    Label4: TLabel;
    podatki1: TEdit;
    lblStatus: TLabel;
    TIP_OBROK_P: TwwDBComboBox;
    TIP_OBROK_O: TwwDBComboBox;
    Label23: TLabel;
    TIP_PROSTOR_ID: TEdit;
    TIPPROSTORA: TEdit;
    Label24: TLabel;
    PROSTOR_ID: TEdit;
    Label20: TLabel;
    ALI_ZASEDA_LEZ: TwwDBComboBox;
    Label5: TLabel;
    edDni: TEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPodatkiSobe: TfrmPodatkiSobe;

implementation

{$R *.DFM}

end.
