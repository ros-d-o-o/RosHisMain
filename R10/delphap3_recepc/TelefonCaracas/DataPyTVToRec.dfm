object dmPyTVToRec: TdmPyTVToRec
  OnCreate = dmPyTVToRecCreate
  Left = 178
  Top = 136
  Height = 275
  Width = 343
  object sqlNoviGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select P.PROSTOR_ID, P.PRIHOD,'
      
        '       Decode(GOST.PRIIMEK, '#39#39', GOST.NAZIV, GOST.PRIIMEK) PRIIME' +
        'K, GOST.IME,'
      '       Decode(JEZIKOVNA_SKUPINA.NAZIV,'#39'ITALIJAN`INA'#39','#39'ITA'#39','
      '                                       '#39'ANGLE`INA'#39','#39'ENG'#39','
      '                                       '#39'FRANCO`INA'#39','#39'FRA'#39','
      '                                       '#39'NEM`INA'#39','#39'GER'#39','
      
        '                                       '#39'`PAN`INA'#39','#39'SPA'#39', '#39'SLO'#39')' +
        ' JEZIK,'
      '       DRZAVA.OZNAKA, GOST.TITULA,'
      
        '       Decode(Sign(Trunc(SysDate) - P.ROJEN - (:Otrok * 365)),-1' +
        ','#39'B'#39','#39'A'#39') STATUS'
      'from ('
      
        'select PROSTOR_ID, Min(PRIJAVA_ID) PRIJAVA, Max(DAT_ROJSTVA) ROJ' +
        'EN, Max(DATUM_PRIHODA) PRIHOD'
      'from ('
      
        'select PRIJAVA.PRIJAVA_ID, GOST.DAT_ROJSTVA, PREMESTITEV.PROSTOR' +
        '_ID,PRIJAVA.DATUM_PRIHODA'
      'from PRIJAVA,PREMESTITEV,GOST'
      'where PRIJAVA.GOST_ID = GOST.GOST_ID and'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and'
      '      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.STATUS = '#39'A'#39' and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39' and'
      '      PRIJAVA.DATUM_PRIHODA >= :Datum and'
      '      PRIJAVA.OBRAT_ID = :Obrat'
      #9'  )'
      'group by PROSTOR_ID) P, PRIJAVA,GOST,DRZAVA, JEZIKOVNA_SKUPINA'
      'where PRIJAVA.PRIJAVA_ID = P.PRIJAVA and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID and'
      
        '      DRZAVA.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUP' +
        'INA'
      'order by PRIHOD')
    Params.Data = {
      01000300054F74726F6B0003040000000000000005446174756D000B08000000
      2C845D40CB420000054F6272617400030400000000000000}
    Left = 46
    Top = 26
    object sqlNoviGostiPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlNoviGostiPRIHOD: TDateTimeField
      FieldName = 'PRIHOD'
    end
    object sqlNoviGostiPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 50
    end
    object sqlNoviGostiIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object sqlNoviGostiJEZIK: TStringField
      FieldName = 'JEZIK'
      Size = 3
    end
    object sqlNoviGostiTITULA: TStringField
      FieldName = 'TITULA'
    end
    object sqlNoviGostiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlNoviGostiOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
  end
  object sqlTelPrij: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '')
    Left = 116
    Top = 8
    object sqlTelPrijTELPRIJ_AI: TFloatField
      FieldName = 'TELPRIJ_AI'

    end
    object sqlTelPrijTEL: TFloatField
      FieldName = 'TEL'

    end
    object sqlTelPrijOPERACIJA: TStringField
      FieldName = 'OPERACIJA'

      Size = 10
    end
    object sqlTelPrijDATUM_URA: TDateTimeField
      FieldName = 'DATUM_URA'

    end
    object sqlTelPrijOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlTelPrijGOST_ID: TFloatField
      FieldName = 'GOST_ID'

    end
    object sqlTelPrijPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'

    end
    object sqlTelPrijPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlTelPrijIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'

      Size = 50
    end
    object sqlTelPrijPRIIMEK: TStringField
      FieldName = 'PRIIMEK'

      Size = 50
    end
    object sqlTelPrijIME: TStringField
      FieldName = 'IME'

      Size = 50
    end
    object sqlTelPrijJEZIK: TStringField
      FieldName = 'JEZIK'

      Size = 5
    end
    object sqlTelPrijTITULA: TStringField
      FieldName = 'TITULA'

      Size = 10
    end
    object sqlTelPrijSTATUS: TStringField
      FieldName = 'STATUS'

      Size = 5
    end
    object sqlTelPrijDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'

    end
    object sqlTelPrijDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'

    end
    object sqlTelPrijPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'

      Size = 2
    end
    object sqlTelPrijSPOROCILO: TStringField
      FieldName = 'SPOROCILO'

      Size = 200
    end
  end
  object sqlRezSob: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select REZERV_PROSTORI.PROSTOR_ID '
      'from REZERV_DOLOCILA,REZERV_PROSTORI'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID=REZERV_PROSTORI.REZERVACIJA' +
        '_ID and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID=REZERV_PROSTORI.DOLOCILO_ID an' +
        'd'
      '      REZERV_PROSTORI.KORISTI_OSEB=0 and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39')<>'#39'S'#39' and'
      '      REZERV_DOLOCILA.DATUM_ZAC = :Datum')
    Params.Data = {0100010005446174756D000B080000002C845D40CB420000}
    Left = 274
    Top = 16
    object sqlRezSobPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
  object sqlRacun: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID,DATUM_RACUNA,HOTEL_PROST,'
      '       ZNESEK_RACUNA,DOLG_RACUNA,'
      
        '       VR_PROC_POPUST_1,VR_PROC_POPUST_2,VR_PROC_POPUST_3,VR_PRO' +
        'C_POPUST_4,'
      
        '       ZNESEK_POPUST_1,ZNESEK_POPUST_2,ZNESEK_POPUST_3,ZNESEK_PO' +
        'PUST_4'
      'from RACUNI'
      'where (STATUS = 1 or STATUS = 2) and'
      '      PRIJAVA_ID = :Prijava')
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 196
    Top = 104
    object sqlRacunRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacunDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacunZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacunDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacunVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacunVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacunVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacunVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacunZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacunZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacunZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacunZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacunHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'

    end
  end
  object sqlRacunPrij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID'
      'from RACUN_PRIJAVE'
      'where STATUS <> 3 and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 276
    Top = 104
  end
  object sqlPrijava: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select VRSTA_STORITVE,PRIJAVLJEN,STATUS,NAC_OBR_STORITEV,'
      '       DAT_ZAC,DAT_KON,OBLIKA_STORITVE,'
      '       CENA_SIT,CENA_VLT,VALUTA_ID,KOLICINA'
      'from PREMESTITEV'
      'where PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 122
    Top = 104
    object sqlPrijavaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrijavaPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlPrijavaSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPrijavaNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlPrijavaDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlPrijavaDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPrijavaCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object sqlPrijavaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrijavaCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'

    end
    object sqlPrijavaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlPrijavaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'

    end
  end
  object sqlPrijave_v_sobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA_ID'
      'from PREMESTITEV'
      'where OBRAT_ID = :Obrat AND'
      '      VRSTA_STORITVE = 3 AND'
      '      PRIJAVLJEN = '#39'D'#39' AND'
      '      STATUS = '#39'A'#39' AND'
      '      PROSTOR_ID = :Soba')
    Params.Data = {
      01000200054F627261740003040000000000000004536F626100030400000000
      000000}
    Left = 38
    Top = 104
    object sqlPrijave_v_sobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
  end
  object sqlGosti_v_sobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select IMEGOSTA,PROSTOR_ID,PRIJAVA_ID'
      'from KARTPRIJ'
      'where TIP_KART = '#39'R'#39
      '  and OBRAT_ID = :Obrat'
      '  and PROSTOR_ID = :Soba')
    Params.Data = {
      01000200054F627261740003040000000000000004536F626100030400000000
      000000}
    Left = 40
    Top = 166
    object sqlGosti_v_sobiIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'

      Size = 50
    end
    object sqlGosti_v_sobiPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlGosti_v_sobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'

    end
  end
  object sqlPrijSobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select S.PROSTOR_ID, P.PRIJAVA, P.IMEGOSTA, P.PRIIMEK, P.IME, P.' +
        'JEZIK, P.TITULA, P.STATUS from'
      '(select PROSTOR.PROSTOR_ID from PROSTOR'
      ' where PROSTOR.VRSTA_PROSTORA=0 and OBRAT_ID = :Obrat) S,'
      '('
      '  select PREMESTITEV.PROSTOR_ID,PRIJAVA.PRIJAVA_ID PRIJAVA, '
      '         GOST.NAZIV IMEGOSTA, '
      
        '         Decode(GOST.PRIIMEK, '#39#39', GOST.NAZIV, GOST.PRIIMEK) PRII' +
        'MEK, GOST.IME,'
      
        #9#9' Decode(DRZAVA.OZNAKA,'#39'IT'#39','#39'Sig/Sigra'#39','#39'SI'#39','#39'G./Ga.'#39','#39'YU'#39','#39'G-d' +
        'in/G-a'#39','#39'SCG'#39','#39'G-din/G-a'#39','#39'HR'#39','#39'G-din/G-a'#39','#39'Mr/Mrs'#39') TITULA,'
      
        #9#9' Decode(DRZAVA.OZNAKA,'#39'IT'#39','#39'ITA'#39','#39'SI'#39','#39'SLO'#39','#39'YU'#39','#39'SRB'#39','#39'SCG'#39','#39 +
        'SRB'#39','#39'HR'#39','#39'HR'#39','#39'ENG'#39') JEZIK,'
      
        '         Decode(Sign(Trunc(SysDate) - GOST.DAT_ROJSTVA - (12 * 3' +
        '65)),-1,'#39'B'#39','#39'A'#39') STATUS '
      '  from PRIJAVA,PREMESTITEV,GOST,DRZAVA,JEZIKOVNA_SKUPINA'
      '  where PRIJAVA.GOST_ID=GOST.GOST_ID'
      '    and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID '
      
        '    and DRZAVA.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SK' +
        'UPINA '
      '    and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '    and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID'
      '    and PREMESTITEV.VRSTA_STORITVE = 3 '
      '    and PREMESTITEV.STATUS = '#39'A'#39' '
      '    and PREMESTITEV.PRIJAVLJEN = '#39'D'#39' '
      '    and PREMESTITEV.OBRAT_ID = :Obrat'
      ') P where S.PROSTOR_ID=P.PROSTOR_ID(+)')
    Params.Data = {
      01000200054F6272617400030400000000000000054F62726174000304000000
      00000000}
    Left = 160
    Top = 170
    object sqlPrijSobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlPrijSobePRIJAVA: TFloatField
      FieldName = 'PRIJAVA'
    end
    object sqlPrijSobeIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlPrijSobePRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 50
    end
    object sqlPrijSobeIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object sqlPrijSobeJEZIK: TStringField
      FieldName = 'JEZIK'
      Size = 3
    end
    object sqlPrijSobeTITULA: TStringField
      FieldName = 'TITULA'
      Size = 10
    end
    object sqlPrijSobeSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
  end
  object sqlPyTvGuestStat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT TELPRIJ_AI, OPERACIJA, IMEGOSTA, STATUS, JEZIK'
      'FROM TELPRIJ'
      'WHERE :prostorId = PROSTOR_ID'
      'AND :operacija = OPERACIJA'
      'AND (:obratId = OBRAT_ID OR :obratId = 0)')
    Params.Data = {
      010004000970726F73746F72496400030400000000000000096F706572616369
      6A6100030400000000000000076F62726174496400030400000000000000076F
      62726174496400030400000000000000}
    Left = 236
    Top = 176
    object sqlPyTvGuestStatTELPRIJ_AI: TFloatField
      FieldName = 'TELPRIJ_AI'

    end
    object sqlPyTvGuestStatOPERACIJA: TStringField
      FieldName = 'OPERACIJA'

      Size = 10
    end
    object sqlPyTvGuestStatIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'

      Size = 50
    end
    object sqlPyTvGuestStatSTATUS: TStringField
      FieldName = 'STATUS'

      Size = 5
    end
    object sqlPyTvGuestStatJEZIK: TStringField
      FieldName = 'JEZIK'

      Size = 5
    end
  end
end
