unit Metra_dll;

interface

const
  LCC_Tool_Name = 'lcc_tool.dll';

(* Return value 0 = OK *)
function LCC_DEI_SaleAndBill : Integer; stdcall; external LCC_Tool_Name;
(* Return value 0 = OK *)
function LCC_DEI_InfoAndDone : Integer; stdcall; external LCC_Tool_Name;



implementation
 Uses Dialogs, Windows,SysUtils;

(* Return value 0 = OK *)
function Execute( const s : String ) : Integer;
begin
  if AnsiCompareText( s , 'SALEANDBILL' ) = 0
    then Result := LCC_DEI_SaleAndBill
    else
  if AnsiCompareText( s , 'INFOANDDONE' ) = 0
    then Result := LCC_DEI_InfoAndDone
    else
  Result := 1;
end;

end.
