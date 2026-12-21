unit FormPartner;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, ExtCtrls,
  ComCtrls, wwidlg;

type
  TfrmPartnerji = class(TfrmOsnova)
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DialogPartnerInitDialog(Dialog: TwwLookupDlg);
    procedure lblImeSortaClick(Sender: TObject);
  private
    { Private declarations }
    Poms:Integer;
    Pomn:String;
  public
    { Public declarations }
  end;

var
  frmPartnerji: TfrmPartnerji;

implementation

uses DataPartnerji, DataPartnerjiOsnova, UnitListeREC;

{$R *.DFM}

procedure TfrmPartnerji.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F2 then Begin
     key:=0;
     dmPartnerji.DialogPartner.execute;
  end;
  if (key = VK_F12) or (key = VK_F4) then Begin
     key:=0;
     Poms:=1;
     Pomn:='A';
     if ListaPartnerjev(Poms,PomN) then
        dmPartnerji.tblPartnerji.LOCATE('NAZIV',PomN,[]);
//        dmPartnerji.tblPartnerji.LOCATE('PARTNER_ID',Poms,[]);
  end;
end;

procedure TfrmPartnerji.DialogPartnerInitDialog(Dialog: TwwLookupDlg);
begin
  inherited;
  dmPartnerji.TekociSort:=1;
end;

procedure TfrmPartnerji.lblImeSortaClick(Sender: TObject);
begin
  inherited;
  PoazurirajSortnoPanelo;
end;

initialization
  RegisterClass(TfrmPartnerji);

end.
