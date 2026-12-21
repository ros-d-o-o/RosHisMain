unit DataTipPartnerjiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmTipPartnerjiOsnova = class(TdmOsnova)
    tblTipPartnerji: TwwTable;
    tblTipPartnerjiTIP_PARTNER: TFloatField;
    tblTipPartnerjiNAZIV: TStringField;
    tblTipPartnerjiOPOMBA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipPartnerjiOsnova: TdmTipPartnerjiOsnova;

implementation

{$R *.DFM}

end.
