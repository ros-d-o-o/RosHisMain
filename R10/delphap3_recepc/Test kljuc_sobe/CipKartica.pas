unit CipKartica;

interface
//35F738C52A3160B34D
Const LCCR_EXT_OK                 =  0;
      LCCR_EXT_ERROR_PORT         =  1;
      LCCR_EXT_ERROR_COMM         =  2;
      LCCR_EXT_ERROR_PARAMETER    =  3;
      LCCR_EXT_ERROR_INI_FILE     =  4;
      LCCR_EXT_ERROR_CARD         =  5;
      LCCR_EXT_CARD_NOT_INSERTED  =  6;

   Function Gemplus_Odpri(Com_Port : Integer) : Integer;
   Function Gemplus_Zapri(Com_Port : Integer) : Integer;
   Function Gemplus_St_Kartice(Com_Port : Integer;Var CardNumber: Cardinal ) : Integer;


   Function LCC_Open(Com_Port : Integer):Integer;StdCall;
   external 'lcc_ext.dll';
   Function LCC_Close(Com_Port : Integer):Integer;StdCall;
   external 'lcc_ext.dll';
   Function LCC_GetCard(Com_Port:Integer;Var St_Kartice : Cardinal ):Integer;Stdcall;
   external 'lcc_ext.dll';

implementation
 Uses Dialogs;
   Function Gemplus_Odpri(Com_Port : Integer) : Integer;
   Var Err : Integer;
    Begin
     Try

       Case  lcc_open(Com_Port) Of
        LCCR_EXT_OK              : Err := 0; //ok
        LCCR_EXT_ERROR_PORT      : ShowMessage('Èitalec - Porta ni mogoèe odpreti');
        LCCR_EXT_ERROR_COMM      : ShowMessage('Èitalec - Napaka pri komunikaciji - preveri èe je èitalec prikljuèen');
        LCCR_EXT_ERROR_INI_FILE  : ShowMessage('Èitalec - Inicializacijske datoteke ni mogoèe odpreti ali pa vsebina ni prava');
        LCCR_EXT_ERROR_PARAMETER : ShowMessage('Èitalec - Napaèni parametri - številka COM porta');
       End;
     Except
      Err := 0;
     End;
     Result := Err;
    End;
    
   Function Gemplus_Zapri(Com_Port : Integer) : Integer;
    Begin
     Result := LCC_Close(Com_Port);
     Case  Result Of
      LCCR_EXT_OK                 : ; // ok
      LCCR_EXT_ERROR_PORT	  : ShowMessage('Èitalec - Porta ni mogoèe zapreti - ni bil predhodno odprt');
      LCCR_EXT_ERROR_PARAMETER    : ShowMessage('Èitalec - Napaèni parametri - številka COM porta');
     End;

    End;
   Function Gemplus_St_Kartice(Com_Port : Integer;Var CardNumber: Cardinal ) : Integer;
    Begin
     Result := LCC_GetCard(Com_Port, CardNumber);
      Case Result Of
         LCCR_EXT_OK                 : ;
         LCCR_EXT_ERROR_PORT	        : ;//ShowMessage('Port ni bil predhodno odprt');
         LCCR_EXT_ERROR_COMM	        : ;//ShowMessage('Napaka pri komunikaciji - preveri èe je èitalec prikljuèen');
         LCCR_EXT_ERROR_PARAMETER    : ;//ShowMessage('Napaèni vhodni parametri - številka porta');
         LCCR_EXT_ERROR_CARD	        : ;//ShowMessage('Vstavljena kartica ni prepoznavna');
         LCCR_EXT_CARD_NOT_INSERTED  : ;//ShowMessage('Kartica ni vstavljena');
       End;
    End;

end.
