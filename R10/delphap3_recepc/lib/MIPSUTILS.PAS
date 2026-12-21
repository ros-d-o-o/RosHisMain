unit MipsUtils;

interface
uses
  SysUtils, Classes, Forms;

procedure IzpisiVseTabele(Ime:string);

implementation

procedure IzpisiVseTabele(Ime:string);
var
  I,J : Integer;
  Seznam : TStringList;
begin
  if Ime='' then
    Ime := 'Tabele.txt';
  Seznam := TStringList.Create;
  Seznam.Clear;
  for I:=0 to Screen.DataModuleCount-1 do
    with Screen.DataModules[I] do
      begin
        for J:=0 to ComponentCount-1 do
          if Components[J] is TFDTable then
            with Components[J] as TFDTable do
              Seznam.Append(Screen.DataModules[I].Name+#9+Name+#9+
                            ConnectionName+#9+TableName);
      end;
  Seznam.Add('----');
  for I:=0 to Screen.FormCount-1 do
    with Screen.Forms[I] do
      begin
        for J:=0 to ComponentCount-1 do
          if Components[J] is TFDTable then
            with Components[J] as TFDTable do
              Seznam.Append(Screen.Forms[I].Name+#9+Name+#9+
                            ConnectionName+#9+TableName);
      end;
  Seznam.SaveToFile(Ime);
  Seznam.Free;
end;

end.
