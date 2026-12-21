{------------------------------------------------------------------------------}
{                                                                              }
{  Office Assistant                                                            }
{  by Kambiz R. Khojasteh                                                      }
{                                                                              }
{  kambiz@delphiarea.com                                                       }
{  http://www.delphiarea.com                                                   }
{                                                                              }
{------------------------------------------------------------------------------}

{$I DELPHIAREA.INC}

unit oaConst;

interface

uses
  Dialogs, oaTypes;

const

  { Message Balloon Buttons }
  DefMsgDlgBtns: array[TMsgDlgBtn] of String =
    ('&DA', '&NE', '&Vredu', 'Preklièi', '&Prekini', '&Ponovi',
     '&Ignoriraj', 'Vse', 'Ne za vse', 'Da za vse', '&Pomoè');

  { Tips Balloon Buttons }
  DefTipsDlgBtns: array[TTipsDlgBtn] of String =
    ('Zapri', '&Naprej', '&Nazaj');

  { Guide Balloon Buttons }
  DefGuideDlgBtns: array[TGuideDlgBtn] of String =
    ('Zapri', '&Nastavitve', '&Namigi', '&Iskanje', 'Poglej prejšnje...', 'Poglej veè...');

  { Hint Balloon Buttons }
  DefHintDlgBtns: array[THintDlgBtn] of String =
    ('&Vredu', 'Poglej prejšnjega...', 'Pokaži veè...');

  { Input Query Balloon Buttons }
  DefQueryDlgBtns: array[TQueryDlgBtn] of String =
    ('&Vredu', 'Prerklièi');

implementation

end.
