unit MyDialog;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons;
Function DaNe(Sporocilo : String):Integer;
Function NeDa(Sporocilo : String):Integer;
Function DaNeCancel(Sporocilo : String):Integer;
Function VRedu(Sporocilo : String):Integer;
implementation
Function DaNe(Sporocilo : String):Integer;
 Begin
  Result := MessageDlg(Sporocilo,mtConfirmation	 , [mbYes, mbNo], 0);


 End;
Function NeDa(Sporocilo : String):Integer;
 Begin
  Result := MessageDlg(Sporocilo,mtConfirmation	 , [mbNo, mbYes], 0);
 End;
Function DaNeCancel(Sporocilo : String):Integer;
 Begin
  Result := MessageDlg(Sporocilo,mtConfirmation	 , [mbNo, mbYes,MbCancel], 0);
  //
 End;

Function VRedu(Sporocilo : String):Integer;
 Begin
  Result := MessageDlg(Sporocilo,mtConfirmation	 , [MbOK], 0);
 End;

end.
