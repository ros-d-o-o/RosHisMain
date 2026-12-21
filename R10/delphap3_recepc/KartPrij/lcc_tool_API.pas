unit lcc_tool_API;

interface

const
  lcc_tool_dll_name = 'lcc_tool.dll';

function LCC_DEI_SaleAndBill : Integer; stdcall; external lcc_tool_dll_name;
function LCC_DEI_InfoAndDone : Integer; stdcall; external lcc_tool_dll_name;
function LCC_DEI_GetFileName( buffer : PChar; var size : Integer ) : Integer; stdcall; external lcc_tool_dll_name;

implementation

end.
