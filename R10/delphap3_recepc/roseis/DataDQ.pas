unit DataDQ;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  mxDB, mxstore, Db, mxtables;

type
  TdmDQ = class(TDataModule)
    DQsqlR_HOTEL: TDecisionQuery;
    DQR_HOTEL: TDecisionCube;
    dsDQR_HOTEL: TDecisionSource;
    ds2: TDecisionSource;
    dq2: TDecisionQuery;
    dc2: TDecisionCube;
    dq3: TDecisionQuery;
    dc3: TDecisionCube;
    ds3: TDecisionSource;
    procedure tblR_hotelNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
  Function REZERV(var crka : string): Boolean;
  Function AVANSI(var zac:TdateTime;kon: TdateTime; tip:string; koliko : Integer; vrednost: Double): Boolean;
  Function zasedi(var zac:TdateTime;kon: TdateTime; tip:string; koliko : Integer): Boolean;
    { Public declarations }
  end;

var
  dmDQ: TdmDQ;

implementation

uses
  DataPlahtaOsnova;

{$R *.DFM}

procedure TdmDQ.tblR_hotelNewRecord(DataSet: TDataSet);
begin
(*
    tblR_hotelDATUM.AsDateTime:=Date;
    tblR_hotelTIP_PROSTOR.aSsTRING:='SOBA';
    tblR_hotelPROSTOR_ID.aSiNTEGER:=0;
    tblR_hotelPROSTO.ASINTEGER:=2;
    tblR_hotelTIP_PROSTO.aSsTRING:='NEZASEDENO';
    tblR_hotelAVANS.AsFloat:=0;
    tblR_hotelCENA.AsFloat:=0;
    tblR_hotelPOPUST.AsFloat:=0;
    tblR_hotelTIP_ZASEDENOSTI.AsFloat:=0;
*)
end;

Function TdmDQ.zasedi(var zac:TdateTime;kon: TdateTime; tip:string; koliko : Integer): Boolean;
VAR
  k:Integer;
begin
(*
    tblR_hotel.SetRange([zac,tip],[kon,tip]);
    tblR_hotel.First;
    While not tblR_hotel.eof do Begin
      for k:=1 to koliko do Begin
         tblR_hotel.edit;
         tblR_hotelPROSTO.ASINTEGER:=0;
         tblR_hotelZASEDENO.ASINTEGER:=tblR_hotelKapaciteta.ASINTEGER;
         tblR_hotelTIP_PROSTO.aSsTRING:='ZASEDENO';
         tblR_hotel.post;
         tblR_hotel.Next;
      end;
      zac:=zac+1;
      tblR_hotel.SetRange([zac,tip],[kon,tip]);
    end;

result:=True;
*)
end;

Function TdmDQ.REZERV(var crka : string): Boolean;
begin
(*
    While not tblR_hotel.eof do Begin
         tblR_hotel.edit;
         if tblR_hotelTIP_PROSTO.aSsTRING='ZASEDENO' then
         Begin
              tblR_hotelPROSTO.ASINTEGER:=0;
              tblR_hotelZASEDENO.ASINTEGER:=tblR_hotelKapaciteta.ASINTEGER;
              tblR_hotelTIP_ZASEDENOSTI.AsFloat:=2;
         end
         else
         Begin
              tblR_hotelZasedeno.ASINTEGER:=0;
              tblR_hotelprosto.ASINTEGER:=tblR_hotelKapaciteta.ASINTEGER;
              tblR_hotelTIP_ZASEDENOSTI.AsFloat:=1
         end;
         tblR_hotel.post;
         tblR_hotel.Next;
      end;
result:=True;
*)
end;


Function TdmDQ.AVANSI(var zac:TdateTime;kon: TdateTime; tip:string; koliko : Integer; vrednost: Double): Boolean;
VAR
  k:Integer;
begin
(*
    tblR_hotel.SetRange([zac,tip],[kon,tip]);
    tblR_hotel.First;
    While not tblR_hotel.eof do Begin
      for k:=1 to koliko do Begin
         tblR_hotel.edit;
         tblR_hotelAVANS.ASFLOAT:=vrednost;
         tblR_hotel.post;
         tblR_hotel.Next;
      end;
      zac:=zac+1;
      tblR_hotel.SetRange([zac,tip],[kon,tip]);
    end;
  result:=True;
*)
end;



end.
