procedure RegionalSettings;
//podroène nastavitve za aplikacijo
begin
  Application.UpdateFormatSettings:=True;
  ShortDateFormat := 'dd.MM.yyyy';
  LongDateFormat := 'd. MMMM yyyy';
  DateSeparator := '.';
  ShortTimeFormat := 'h:mm';
  LongTimeFormat := 'h:mm:ss';
  CurrencyString := 'SIT';
  CurrencyFormat := 3;
  NegCurrFormat	:= 8;
  CurrencyDecimals := 2;
  ThousandSeparator :='.';
  DecimalSeparator := ',';
  Application.UpdateFormatSettings:=False;
end;
