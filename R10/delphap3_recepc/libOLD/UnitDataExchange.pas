unit UnitDataExchange;
{
Author: Andrej.Marinic@ros.si
Date: 23-dec-2009
Notes:
  Unit enables data exchange for ROS FP550 driver
  Due to Delphi 3 changes ROSFP550 project contains same file UnitDataExchange.pas
  changes must be applied to both modules

}
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  //NEVER CHASNGE ORDER
  TCopyDataType = (cdtOpen, cdtSell, cdtPay, cdtCustom,cdtRegister,cdtRegisterAll, cdtSellAll);
  TExchangeEvent = procedure (Sender:TObject; Data:TStringList) of object;
{ ANDREJM 2009-12-23: NOT NEEDED FOR NOW
  TDataReciever = class(Tcomponent)
    private
      Data:TStringList;
    public
      OnCustom,
      OnPay,
      OnSell,
      OnOpen:TExchangeEvent;
    procedure WMCopyData(var Msg : TWMCopyData);

  Constructor Create(Aowner:TComponent);Override;
  Destructor Destroy;override;
  end;
}

  TDataSender = class(TComponent)
    private
      Data:TStringList;
    //store
      ts_ClassName,
      ts_WindowName:String;
      ti_Handle:THandle;
      Function SendData(copyDataStruct: TCopyDataStruct):Integer;
      Procedure RecFind;
    public
      Property RecWindowName:String read ts_WindowName;
      Property RecClassName:String read ts_ClassName;
      Property RecHandle:Thandle read ti_Handle;
      Function DataSendList(SendType: TCopyDataType; List:TStringList):Integer;
      Function DataSend(SendType: TCopyDataType; csv:String):Integer;

//D3    Constructor Create(Aowner:TComponent; const psClassName, psWindowName:String);reintroduce;overload;
    Constructor Create(Aowner:TComponent; const psClassName:String);
    Destructor Destroy;override;

  end;


implementation
(*
{ TDataReciever }

constructor TDataReciever.Create(Aowner: TComponent);
begin
  inherited;
  data:=TStringList.Create;
end;

destructor TDataReciever.Destroy;
begin
  data.Free;
  inherited;
end;

procedure TDataReciever.WMCopyData(var Msg: TWMCopyData);
var
  copyDataType : TCopyDataType;
  ms: TMemoryStream;
begin
  copyDataType := TCopyDataType(Msg.CopyDataStruct.dwData);
  data.clear;
  ms := TMemoryStream.Create;
  try
    ms.Write(Msg.copyDataStruct.lpData^, Msg.copyDataStruct.cbData);
    ms.Position := 0;
    Data.LoadFromStream(ms);
  finally
    ms.Free;
  end;
  try
    case copyDataType of
      cdtOpen: OnOpen(self, data);
      cdtSell: OnSell(self, data);
      cdtPay: OnPay(self,data);
    end;
    msg.Result := 1;
  except
    msg.Result := 0;
  end;

end;
*)
{ TDataSender }
{
constructor TDataSender.Create(Aowner:TComponent; const psClassName, psWindowName:String);
begin
  inherited Create(Aowner);
  Data:=TStringList.Create;
  ts_ClassName:=psClassName;
  ts_WindowName:=psWindowName;
  ti_Handle:=0;
end;
}
Function TDataSender.SendData(copyDataStruct: TCopyDataStruct):Integer;

begin
  result:=0;
  RecFind;
  if RecHandle = 0 then
  begin
    ShowMessage( RecClassName+ ' NOT found!');
    Exit;
  end;

  result := SendMessage(RecHandle, WM_COPYDATA, Integer(TApplication(Owner).Handle), Integer(@copyDataStruct));
end;

Function TDataSender.DataSendList(SendType: TCopyDataType; List: TStringList):Integer;
var
  ms : TMemoryStream;
  copyDataStruct : TCopyDataStruct;
begin
  ms := TMemoryStream.Create;
  try
    List.SaveToStream(ms);
    copyDataStruct.dwData := Integer(SendType); //use it to identify the message contents
    copyDataStruct.cbData := ms.Size;
    copyDataStruct.lpData := ms.Memory;

    result:=SendData(copyDataStruct);

  finally
    ms.Free;
  end;
end;

destructor TDataSender.Destroy;
begin
  data.Free;
  inherited;
end;

procedure TDataSender.RecFind;
begin
  if Length(RecWindowName)>0
  then
    ti_Handle:=FindWindow(PChar(RecClassName),PChar(RecWindowName))
  else
    ti_Handle:=FindWindow(PChar(RecClassName),NIL)

end;

Function TDataSender.DataSend(SendType: TCopyDataType; csv: String):Integer;
var
  lList:TstringList;
begin
  lList:=TstringList.Create;
  try
    lList.CommaText:=csv;
    result:=DataSendList(SendType, lList);
  finally
    lList.Free;
  end;
end;

constructor TDataSender.Create(Aowner:TComponent; const psClassName:String);
begin
//  Create(Aowner,psClassName,'');
  inherited Create(Aowner);
  Data:=TStringList.Create;
  ts_ClassName:=psClassName;
  ts_WindowName:='';
  ti_Handle:=0;

end;

end.
