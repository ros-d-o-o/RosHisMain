unit FormDQ;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, mxgrid, ExtCtrls, mxpivsrc, Buttons;

type
  TfrmHotel = class(TForm)
    DPivot: TDecisionPivot;
    grd: TDecisionGrid;
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHotel: TfrmHotel;

implementation

uses DataDQ;

{$R *.DFM}

procedure TfrmHotel.SpeedButton1Click(Sender: TObject);
VAR I,J:INTEGER;
  DAT : TDATEtIME;
begin
(*
WITH DMDQ DO
BEGIN
   WHILE NOT tblR_hotel.EOF DO tblR_hotel.DELETE;

 for i:=0 to 30 do Begin
   DAT:=DATE+I;
   FOR J:=0 TO 30 DO BEGIN
    tblR_hotel.Insert;
    tblR_hotelDATUM.AsDateTime:=DAT;
    tblR_hotelTIP_PROSTOR.aSsTRING:='2P-SOBA';
    tblR_hotelPROSTOR_ID.aSiNTEGER:=201+J;
    tblR_hotelPROSTO.ASINTEGER:=2;
    tblR_hotelZASEDENO.ASINTEGER:=0;
    tblR_hotelKAPACITETA.ASINTEGER:=2;
    tblR_hotelTIP_PROSTO.aSsTRING:='NEZASEDENO';
    tblR_hotelCena.AsFloat:=120;
    tblR_hotel.Post;
    END;
 end;
 for i:=0 to 30 do Begin
   DAT:=DATE+I;
   FOR J:=0 TO 4 DO BEGIN
    tblR_hotel.Insert;
    tblR_hotelDATUM.AsDateTime:=DaT;
    tblR_hotelTIP_PROSTOR.aSsTRING:='APARTMA';
    tblR_hotelPROSTOR_ID.aSiNTEGER:=501+j;
    tblR_hotelPROSTO.ASINTEGER:=4;
    tblR_hotelZASEDENO.ASINTEGER:=0;
    tblR_hotelKAPACITETA.ASINTEGER:=4;
    tblR_hotelTIP_PROSTO.aSsTRING:='NEZASEDENO';
    tblR_hotelCena.AsFloat:=250;
    tblR_hotel.Post;
 end;
 end;
 for i:=0 to 30 do Begin
   DAT:=DATE+I;
   FOR J:=0 TO 4 DO BEGIN
    tblR_hotel.Insert;
    tblR_hotelDATUM.AsDateTime:=DaT;
    tblR_hotelTIP_PROSTOR.aSsTRING:='1P-SOBA';
    tblR_hotelPROSTOR_ID.aSiNTEGER:=101+j;
    tblR_hotelPROSTO.ASINTEGER:=1;
    tblR_hotelZASEDENO.ASINTEGER:=0;
    tblR_hotelKAPACITETA.ASINTEGER:=1;
    tblR_hotelTIP_PROSTO.aSsTRING:='NEZASEDENO';
    tblR_hotelCena.AsFloat:=100;
    tblR_hotel.Post;
 end;
 end;

end;
*)
END;

procedure TfrmHotel.SpeedButton2Click(Sender: TObject);
begin
DMDQ.DQsqlR_HOTEL.close;
DMDQ.DQsqlR_HOTEL.open;
Dpivot.decisionsource:=dmdq.dsDQR_HOTEL;
grd.decisionsource:=dmDQ.dsDQR_HOTEL;
end;

procedure TfrmHotel.SpeedButton3Click(Sender: TObject);
begin
DMDQ.DQsqlR_HOTEL.close;
DMDQ.DQ2.close;
DMDQ.DQ2.open;
Dpivot.decisionsource:=dmdq.ds2;
grd.decisionsource:=dmDQ.ds2;
end;


procedure TfrmHotel.FormShow(Sender: TObject);
begin
DMDQ.DQsqlR_HOTEL.close;
DMDQ.DQsqlR_HOTEL.open;
Dpivot.decisionsource:=dmdq.dsDQR_HOTEL;
grd.decisionsource:=dmDQ.dsDQR_HOTEL;
end;

end.
