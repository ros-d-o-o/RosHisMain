{**$D-,L-}
{$S-,R-,G+}
{F+}
{**********************************************************************}
{*  PROJEKT : DELPHI                                                  *}
{*  MODUL   : BTRERR                                                  *}
{*  OPIS    : Modul za javljanje napak                                *}
{*  AVTOR   : DV                                                      *}
{**********************************************************************}
{*  SPREMEMBE                                                         *}
{**********************************************************************}
{*  DV   | avg   1995   | nova verzija za Delphi                      *}
{**********************************************************************}

unit BtrErr;

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, BtrConst, BtrTypes, BtrAPIW;

type
{  Izjema za javljanje napak }
  EBtrError = class(Exception);

  EBtrieveError = class(EBtrError)
  private
  public
    constructor Create(ErrorCode: Integer);
    constructor CreateMsg(Msg: string);
    destructor Destroy; override;
  end;

Procedure BtrError(ErrorCode: Integer);
Procedure BtrErrorMsg(ErrorCode: Integer; const Msg : string);
Procedure BtrCheck(ErrorCode: Integer);
Procedure BtrCheckMsg(ErrorCode: Integer; const Msg : string);

IMPLEMENTATION

{ EBtrieveError }

constructor EBtrieveError.Create(ErrorCode: Integer);
begin
  inherited Create(Format('Btrieve error #%d !',[ErrorCode]));
end;

constructor EBtrieveError.CreateMsg(Msg: string);
begin
  inherited Create(Msg);
end;

destructor EBtrieveError.Destroy;
begin
  inherited Destroy;
end;

Procedure BtrError(ErrorCode: Integer);
begin
  raise EBtrieveError.Create(ErrorCode);
end;

Procedure BtrErrorMsg(ErrorCode: Integer; const Msg : string);
begin
  raise EBtrieveError.CreateMsg(Format('Btr error #%d ! (%s)',[ErrorCode,Msg]));
end;

Procedure BtrCheck(ErrorCode: Integer);
begin
  if ErrorCode<>0 then BtrError(ErrorCode);
end;

Procedure BtrCheckMsg(ErrorCode: Integer; const Msg : string);
begin
  if ErrorCode<>0 then BtrErrorMsg(ErrorCode,Msg);
end;


END.
