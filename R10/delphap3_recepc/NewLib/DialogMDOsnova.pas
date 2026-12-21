unit DialogMDOsnova;
{
OnCreate vpisi FDataModuleSpodaj:=dmXXXXX
on dialgoshow : activecontrol:=prvo polje !
grd poèisti nastavitve ==> aplication error
}
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogOsnova, wwDialog, Wwlocate, DBCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, 
  StdCtrls, ExtCtrls, ComCtrls, TMDataM, wwSpeedButton, wwDBNavigator, Db;

type
  TdlgMDOsnova = class(TdlgOsnova)
    grdVr: TwwDBGrid;
    Panel1: TPanel;
    btnNewVrstica: TSpeedButton;
    btnEditVrstica: TSpeedButton;
    btnDeleteVrstica: TSpeedButton;
    btnRefresh: TSpeedButton;
    btnIsci: TSpeedButton;
    LocateVrstice: TwwLocateDialog;
    dbNavigator: TwwDBNavigator;
    wwDBNavigator1First: TwwNavButton;
    wwDBNavigator1PriorPage: TwwNavButton;
    wwDBNavigator1Prior: TwwNavButton;
    wwDBNavigator1Next: TwwNavButton;
    wwDBNavigator1NextPage: TwwNavButton;
    wwDBNavigator1Last: TwwNavButton;
    wwDBNavigator1SaveBookmark: TwwNavButton;
    wwDBNavigator1RestoreBookmark: TwwNavButton;
    dbNavigatorFilterDialog: TwwNavButton;
    dbNavigatorLocateDialog: TwwNavButton;
    dbNavigatorSearchDialog: TwwNavButton;
    procedure btnRefreshClick(Sender: TObject);
    procedure btnIsciClick(Sender: TObject);
    procedure btnNewVrsticaClick(Sender: TObject);
    procedure grdVrKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEditVrsticaClick(Sender: TObject);
    procedure btnDeleteVrsticaClick(Sender: TObject);
    procedure grdVrDblClick(Sender: TObject);
  private
    { Private declarations }
    FIzvajamoIzbiro : Boolean;       { ali zivajamo izbiro }
  protected
    FDataModuleSpodaj : TMDataModule;
  public
    { Public declarations }
    property DataModuleSpodaj : TMDataModule read FDataModuleSpodaj;
    property IzvajamoIzbiro : Boolean read FIzvajamoIzbiro;
  end;

var
  dlgMDOsnova: TdlgMDOsnova;

implementation

{$R *.DFM}

procedure TdlgMDOsnova.btnRefreshClick(Sender: TObject);
begin
  inherited;
//  datamodule.Tabela.ApplyUpdates;
  if DataModuleSpodaj.Tabela.state in [dsEdit, dsInsert] then Begin
     DataModuleSpodaj.Tabela.post;
     DataModuleSpodaj.Tabela.ApplyUpdates;
     DataModuleSpodaj.Tabela.Odpri;
  end;
  grdVr.DataSource.DataSet.refresh;
end;

procedure TdlgMDOsnova.btnIsciClick(Sender: TObject);
begin
  inherited;
  LocateVrstice.Execute;
end;

procedure TdlgMDOsnova.btnNewVrsticaClick(Sender: TObject);
begin
  inherited;
  if DataModuleSpodaj.LahkoDodajamoNovZapis(True) then
     DataModuleSpodaj.IzvediOperacijoDialoga(0)
end;

procedure TdlgMDOsnova.grdVrKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = vk_insert then Begin
     key:=0;
     if btnNewVrstica.enabled then
        btnNewVrstica.click;
   end;
  if key = vk_return then Begin
     key:=0;
     if btnEditVrstica.enabled then
        btnEditVrstica.click;
   end;
  if key = vk_delete then Begin
     key:=0;
     if btnDeleteVrstica.enabled then
        btnDeleteVrstica.click;
   end;


end;

procedure TdlgMDOsnova.btnEditVrsticaClick(Sender: TObject);
begin
  inherited;
  if DataModuleSpodaj.LahkoEditiramoTekociZapis(True) then
     DataModuleSpodaj.IzvediOperacijoDialoga(1)
end;

procedure TdlgMDOsnova.btnDeleteVrsticaClick(Sender: TObject);
begin
  inherited;
  if btnDeleteVrstica.Enabled then
    if DataModuleSpodaj.LahkoBrisemoTekociZapis(True) then
      if MessageDlg('Brisem tekoci zapis ?', mtConfirmation,
                    [mbYes, mbNo], 0) = mrYes then
        DataModuleSpodaj.Tabela.Delete;
end;

procedure TdlgMDOsnova.grdVrDblClick(Sender: TObject);
begin
  inherited;
  if FdataModule.Tabela.AsDataSet.EOF and FdataModule.Tabela.AsDataSet.BOF then
    if FIzvajamoIzbiro then
      ModalResult := mrCancel
    else
      if btnNewVrstica.enabled then
         btnNewVrsticaClick(Sender)
  else
    if FIzvajamoIzbiro then
      ModalResult := mrOk
    else
     if btnEditVrstica.enabled then
        btnEditVrsticaClick(Sender);

end;

end.
