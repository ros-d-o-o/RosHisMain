unit DateRg97;

(******************************************************************************
TDateEdit97
TDbDateEdit97
TDateFromTo97

Author name=BOURMAD Mehdi
Author E-mail=bourmad@mygale.org
Author URL=www.mygale.org/~bourmad
******************************************************************************)

interface

uses
   Classes;

Procedure Register;

implementation

uses
  DateEd97,
  DateFT97,
  DateDB97;

procedure Register;

begin
  RegisterComponents('Dodatno', [TDateEdit97]);
  RegisterComponents('Dodatno', [TDateFromTo97]);
  RegisterComponents('Dodatno', [TDbDateEdit97]);
end;

end.

