unit DataOsnovaM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Wwquery, Wwtable, Db, Wwdatsrc;

type
  TdmOsnovaM = class(TDataModule)
  private
    { Private declarations }
  public
    { Public declarations }
  procedure Data(DataSet: TDataSet;vo: Integer);
    {vo : 1-insert;2-edit;3-delete;4-post;5-cancel;6-open;7-close}
  end;

var
  dmOsnovaM: TdmOsnovaM;

implementation

{$R *.DFM}


procedure TdmOsnovaM.Data(DataSet: TDataSet;vo: Integer);
{vo : 1-insert;2-edit;3-delete;4-post;5-cancel;6-open;7-close}
Begin
if (DataSet.Active) or (vo > 5) then Begin
case vo of
  1: if (DataSet.State in [dsBrowse]) and (DataSet.State<>dsInactive) then
         DataSet.Insert;
  2: if (DataSet.State in [dsBrowse]) and (DataSet.State<>dsInactive) then
         DataSet.Edit;
  3: if (DataSet.State in [dsBrowse,dsEdit, dsInsert]) and (DataSet.State<>dsInactive) then
         DataSet.Delete;
  4: if (DataSet.State in [dsEdit, dsInsert]) and (DataSet.State<>dsInactive) then
         DataSet.post;
  5: if (DataSet.State in [dsEdit, dsInsert]) and (DataSet.State<>dsInactive) then
         DataSet.Cancel;
  6: Begin
      if DataSet.active then DataSet.close;
         if not (DataSet as TFDQuery).Prepared then
            (DataSet as TFDQuery).Prepare;
         DataSet.Open;
      end;
  7: if DataSet.active then DataSet.close;
  end;    //case
end; //if active
end;

end.
