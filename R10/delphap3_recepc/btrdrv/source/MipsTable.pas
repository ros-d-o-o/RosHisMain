unit MipsTable;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TMipsTable = class(TFDTable)
  private
    { Private declarations }
    FRangeFields : string;
    FRangeValues : Variant;
    FRangeValuesString : string;
    FRangeValuesDim : Integer;
    procedure SetRangeFields(Value:string);
    procedure SetRangeValues(Value:string);
  protected
    { Protected declarations }
    function Locate(const KeyFields: string;
        const KeyValues: Variant; Options: TLocateOptions): Boolean;override;
  public
    { Public declarations }
  published
    { Published declarations }
    property RangeFields : string read FRangeFields write SetRangeFields;
    property RangeValues : string read FRangeValuesString write SetRangeValues;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Mips', [TMipsTable]);
end;

function TMipsTable.Locate(const KeyFields: string;
  const KeyValues: Variant; Options: TLocateOptions): Boolean;
var
  NewKeyFields : string;
  NewKeyValues : Variant;
  KeyValuesDim,I : Integer;
begin
  if FRangeValuesDim<0 then
    Result := inherited Locate(KeyFields,KeyValues,Options)
  else
    begin
      NewKeyFields := FRangeFields+';'+KeyFields;
      if VarIsArray(KeyValues) then
        begin
          KeyValuesDim := VarArrayHighBound(KeyValues,1);
          NewKeyValues := VarArrayCreate([0,FRangeValuesDim+KeyValuesDim+1],varVariant);
          for I:=0 to KeyValuesDim do
            NewKeyValues[I+FRangeValuesDim+1] := KeyValues[I];
        end
      else
        begin
          NewKeyValues := VarArrayCreate([0,FRangeValuesDim+1],varVariant);
          NewKeyValues[FRangeValuesDim+1] := KeyValues;
        end;
      for I:=0 to FRangeValuesDim do
        NewKeyValues[I] := FRangeValues[I];
      Result := inherited Locate(NewKeyFields,NewKeyValues,Options);
    end;
end;

procedure TMipsTable.SetRangeFields(Value:string);
begin
  if (Value<>'') and (Value[Length(Value)]=';') then
    SetLength(Value,Length(Value)-1);
  FRangeFields := Value;
end;

procedure TMipsTable.SetRangeValues(Value:string);
var
  Pos,I: Integer;
  List : TStringList;
begin
  if Value<>FRangeValuesString then
    begin
      FRangeValuesString := Value;
      if Value='' then
        begin
          FRangeValuesDim := -1;
          Exit;
        end;
      Pos := 1;
      List := TStringList.Create;
      while Pos <= Length(Value) do
        List.Add(ExtractFieldName(Value, Pos));
      FRangeValuesDim := List.Count-1;
      FRangeValues := VarArrayCreate([0,FRangeValuesDim],varVariant);
      for I:=0 to FRangeValuesDim do
        FRangeValues[I] := List[I];
      List.Free;
    end;
end;

end.
