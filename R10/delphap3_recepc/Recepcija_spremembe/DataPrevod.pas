unit DataPrevod;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Provider, BdeProv, DBClient, StrFunc, dbgrids, wwquery, wwtable, extctrls, 
  Wwdbcomb, Wwdbgrid, wwidlg, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPrevod = class(TDataModule)
    QueryPrevod: TFDQuery;
    tblPrevod: TClientDataSet;
    ProviderPrevod: TProvider;
    Query1: TFDQuery;
    tblPrevodPROFIL_ID: TFloatField;
    tblPrevodC_OWNER: TStringField;
    tblPrevodC_NAME: TStringField;
    tblPrevodC_CAPTION: TStringField;
    tblPrevodC_PREVOD: TStringField;
    tblPrevodDATUM_SPREMEMBE: TDateTimeField;
    tblPrevodC_FONT_SIZE: TFloatField;
    tblPrevodC_HINT: TStringField;
    tblPrevodC_HINT_PREVOD: TStringField;
    sqlMsg: TFDQuery;
    ProviderMsg: TProvider;
    tblMsg: TClientDataSet;
    tblMsgPROFIL_ID: TFloatField;
    tblMsgC_NAME: TStringField;
    tblMsgC_CAPTION: TStringField;
    tblMsgC_PREVOD: TStringField;
    tblMsgC_HINT: TStringField;
    tblMsgC_HINT_PREVOD: TStringField;
    tblMsgDATUM_SPREMEMBE: TDateTimeField;
    procedure dmPrevodCreate(Sender: TObject);
  private
    FShowMessage : boolean;
    procedure InsertARecord(AComponent:TComponent;CCaption:string;FontSize:integer;CHint:string);
    procedure InsertAComponent(AComponent:TComponent);
    procedure InsertAMsgRecord(m1, m2:string);
  public
    procedure PostaviProfilID(const ProfilID:integer);
    procedure UpdateAComponent(AComponent:TComponent);
    function PrevedenMsg(Msg:string):string;
    property ShowMessage:boolean read FShowMessage write FShowMessage;
  end;

var
  dmPrevod: TdmPrevod;

implementation

uses
  BazeROS, Quickrpt, QRCtrls, stdctrls, menus, buttons, dbctrls;

{$R *.DFM}

procedure TdmPrevod.dmPrevodCreate(Sender: TObject);
begin
  QueryPrevod.ParamByName('ProfilID').AsInteger := 0;
  if dmBazeROS.dbRecepcija.DriverName <> 'ORACLE' then exit;  //malo fuša, glavno, da dela :)

  Query1.Close;
  Query1.SQL.Text := 'SELECT * FROM CAT WHERE TABLE_TYPE = ''TABLE'' AND TABLE_NAME = ''PREVODPIKAEXE''';
  Query1.Open;
  if Query1.RecordCount = 0 then
  begin
    Query1.SQL.Text :=
    ' CREATE TABLE PREVODPIKAEXE ('+
      ' PROFIL_ID        NUMBER          NOT NULL,'+
      ' C_OWNER          VARCHAR2 (120),'+
      ' C_NAME           VARCHAR2 (120)  NOT NULL,'+
      ' C_CAPTION        VARCHAR2 (240),'+
      ' C_PREVOD         VARCHAR2 (240),'+
      ' C_FONT_SIZE      NUMBER,'+
      ' C_HINT           VARCHAR2 (240),'+
      ' C_HINT_PREVOD    VARCHAR2 (240),'+
      ' DATUM_SPREMEMBE  DATE)';
    Query1.ExecSQL;
  end;

  Query1.Close;
  Query1.SQL.Text := 'SELECT * FROM ALL_TAB_COLUMNS WHERE TABLE_NAME = ''PREVODPIKAEXE'' AND COLUMN_NAME = ''C_FONT_SIZE''';
  Query1.Open;
  if Query1.RecordCount = 0 then
  begin
    Query1.SQL.Text :=' ALTER TABLE PREVODPIKAEXE ADD (C_FONT_SIZE NUMBER)';
    Query1.ExecSQL;
  end;

  Query1.Close;
  Query1.SQL.Text := 'SELECT * FROM ALL_TAB_COLUMNS WHERE TABLE_NAME = ''PREVODPIKAEXE'' AND COLUMN_NAME = ''C_HINT''';
  Query1.Open;
  if Query1.RecordCount = 0 then
  begin
    Query1.SQL.Text :=' ALTER TABLE PREVODPIKAEXE ADD (C_HINT VARCHAR2(240),C_HINT_PREVOD VARCHAR2(240))';
    Query1.ExecSQL;
  end;
{
  Query1.Close;
  Query1.SQL.Text := 'SELECT * FROM CAT WHERE TABLE_TYPE = ''TABLE'' AND TABLE_NAME = ''PREVODTEKST''';
  Query1.Open;
  if Query1.RecordCount = 0 then
  begin
    Query1.SQL.Text :=
    ' CREATE TABLE PREVODTEXT ('+
      ' PROFIL_ID        NUMBER          NOT NULL,'+
      ' OWNER            VARCHAR2 (120),'+
      ' TEKST            VARCHAR2 (240)    NOT NULL,'+
      ' PREVOD           VARCHAR2 (240),'+
      ' DATUM_SPREMEMBE  DATE)';
    Query1.ExecSQL;
  end;
}

  dmPrevod.ShowMessage := false;  //po defaultu se naj message-i prevajajo
end;


procedure TdmPrevod.PostaviProfilID(const ProfilID:integer);
begin
  if dmBazeROS.dbRecepcija.DriverName <> 'ORACLE' then exit;
  if ProfilID = dmPrevod.QueryPrevod.ParamByName('ProfilID').AsInteger then exit;  //ni treba, ker je že
  dmPrevod.tblPrevod.Close;
  dmPrevod.tblMsg.Close;
  dmPrevod.QueryPrevod.ParamByName('ProfilID').AsInteger := ProfilID;
  dmPrevod.sqlMsg.ParamByName('ProfilID').AsInteger := ProfilID;
  if ProfilID>0 then
  begin
    dmPrevod.tblPrevod.Open;                                      //tabele bomo odpirali samo tukaj
    if ShowMessage then dmPrevod.tblMsg.Open;
  end;
end;


procedure TdmPrevod.UpdateAComponent(AComponent:TComponent);
//ta procedura prevede komponento
var cOwner:string;
 s : string;
 i : integer;
 s1,s2 :String;
begin
TRY //èe je kaj readonly ali pa kakšni dataset nagaja
  if AComponent.Name = '' then exit;  //komponenta mora imeti ime
  if AComponent.Owner=nil then cOwner := '' else cOwner := AComponent.Owner.Name; //nekateri nimajo owner-ja, pa jih vseeno rabimo
  if cowner = '' then cOwner := '0-app';  //zaradi iskanja! v SELECTU JE NVL -> '0-app'

  if not ((AComponent is TDataSet) or (AComponent is TComboBox) or (AComponent is TwwDBComboBox) or (Acomponent is TDBgrid) or (Acomponent is TwwDBLookupCombo) or
          (AComponent is TRadioGroup) or (AComponent is TDBRadioGroup) or (AComponent is TFDQuery) or (AComponent is TwwTable) or (AComponent is TwwLookupDialog) or (AComponent is TwwDBGrid)) then begin
    if not tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name]), []) then
    begin
      InsertAComponent(AComponent);   //naj shrani
      exit;                           //prevajati pa v tem primeru ni treba
    end;

    if (tblPrevodC_PREVOD.AsString = '') and (tblPrevodC_HINT_PREVOD.AsString = '') then exit; //èe je prevod prazen tudi nima smisla nadaljevati
  end;

//zdaj p aglede na tip komponente ustrezno nastavim poperty-je
  if AComponent is TLabel then begin
    (AComponent as TLabel).Caption := tblPrevodC_PREVOD.AsString;
//    (AComponent as TLabel).Font.Size := tblPrevod.FieldByName('C_FONT_SIZE').AsInteger;
    (AComponent as TLabel).Hint := tblPrevodC_HINT_PREVOD.AsString;
  end else
  if AComponent is TButton then begin
    (AComponent as TButton).Caption := tblPrevodC_PREVOD.AsString;
//    (AComponent as TButton).Font.Size := tblPrevod.FieldByName('C_FONT_SIZE').AsInteger;
    (AComponent as TButton).Hint := tblPrevodC_HINT_PREVOD.AsString;
  end else
  if AComponent is TSpeedButton then begin
    if (tblPrevodC_PREVOD.AsString <>'' ) then
      (AComponent as TSpeedButton).Caption := tblPrevodC_PREVOD.AsString;
    (AComponent as TSpeedButton).Hint := tblPrevodC_HINT_PREVOD.AsString;
  end else
  if AComponent is TCheckBox then begin
    (AComponent as TCheckBox).Caption := tblPrevodC_PREVOD.AsString;
//    (AComponent as TCheckBox).Font.Size := tblPrevod.FieldByName('C_FONT_SIZE').AsInteger;
    (AComponent as TCheckBox).Hint := tblPrevodC_HINT_PREVOD.AsString;
  end else
  if AComponent is TQRLabel then begin
    (AComponent as TQRLabel).Caption := tblPrevodC_PREVOD.AsString;
//    (AComponent as TQRLabel).Font.Size := tblPrevod.FieldByName('C_FONT_SIZE').AsInteger;
  end else
  if AComponent is TForm then begin
    (AComponent as TForm).Caption := tblPrevodC_PREVOD.AsString;
  end else
  if AComponent is TQuickRep then begin
    (AComponent as TQuickRep).ReportTitle := tblPrevodC_PREVOD.AsString;
  end else
  if AComponent is TMenuItem then begin
    (AComponent as TMenuItem).Caption := tblPrevodC_PREVOD.AsString;
  end else
  if AComponent is TEdit then begin
    (AComponent as TEdit).Text := tblPrevodC_PREVOD.AsString;
    (AComponent as TEdit).Hint := tblPrevodC_HINT_PREVOD.AsString;
  end else
  if AComponent is TRadioButton then begin
    if (tblPrevodC_PREVOD.AsString <>'' ) then
      (AComponent as TRadioButton).Caption := tblPrevodC_PREVOD.AsString;
//    (AComponent as TRadioButton).Font.Size := tblPrevod.FieldByName('C_FONT_SIZE').AsInteger;
    (AComponent as TRadioButton).Hint := tblPrevodC_HINT_PREVOD.AsString;
  end else
  if AComponent is TRadioGroup then begin
    for i := 0 to (AComponent as TRadioGroup).Items.Count -1 do begin
      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
          (AComponent as TRadioGroup).Items[i]:=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,(AComponent as TRadioGroup).Items[i],i,'');
    end;
  end else
  if AComponent is TDBRadioGroup then begin
    for i := 0 to (AComponent as TDBRadioGroup).Items.Count -1 do begin
      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
        (AComponent as TDBRadioGroup).Items[i]:=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,(AComponent as TDBRadioGroup).Items[i],i,'');
    end;
  end else
  if AComponent is TComboBox then begin
    for i := 0 to (AComponent as TComboBox).Items.Count -1 do begin
      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
          (AComponent as TComboBox).Items[i]:=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,(AComponent as TComboBox).Items[i],i,'');
    end;
  end else
  if AComponent is TwwDBComboBox then begin
    for i := 0 to (AComponent as TwwDBComboBox).Items.Count -1 do begin
      s1:=rightStr((AComponent as TwwDBComboBox).Items.Strings[i],
                   length((AComponent as TwwDBComboBox).Items.strings[i])-pos(#9,(AComponent as TwwDBComboBox).Items.strings[i]));

      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
          (AComponent as TwwDBComboBox).Items.Strings[i]:=tblPrevod.FieldByName('C_PREVOD').AsString+#9+s1 //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,LeftStr((AComponent as TwwDBComboBox).Items.strings[i],pos(#9,(AComponent as TwwDBComboBox).Items.strings[i])-1
        )
        ,i,'');
    end;
  end  else
  if AComponent is TwwDBGrid then begin
    for i:=0 to (AComponent as TwwDBGrid).Selected.Count -1 do begin
      s1:=LeftStr((AComponent as TwwDBGrid).Selected[i],PosEx(#9,(AComponent as TwwDBGrid).Selected[i],
                 Pos(#9,(AComponent as TwwDBGrid).Selected[i])+1));
      s2:=Rightstr((AComponent as TwwDBGrid).Selected[i],length((AComponent as TwwDBGrid).Selected[i])-length(s1));

      if Pos(#9,s2)<>0 then
        s2 := LeftStr(s2, Pos(#9,s2)-1);

      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
          (AComponent as TwwDBGrid).Selected[i]:=s1+tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,s2,i,'');
    end;
  end  else

  if AComponent is TwwDBLookupCombo then begin
   if loTitles in (AComponent as TwwDBLookupCombo).Options then
    for i:=0 to (AComponent as TwwDBLookupCombo).Selected.Count -1 do begin
      s1:=LeftStr((AComponent as TwwDBLookupCombo).Selected[i],PosEx(#9,(AComponent as TwwDBLookupCombo).Selected[i],
                 Pos(#9,(AComponent as TwwDBLookupCombo).Selected[i])+1));
      s2:=Rightstr((AComponent as TwwDBLookupCombo).Selected[i],length((AComponent as TwwDBLookupCombo).Selected[i])-length(s1));

      if Pos(#9,s2)<>0 then
        s2 := LeftStr(s2, Pos(#9,s2)-1);

      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
          (AComponent as TwwDBLookupCombo).Selected[i]:=s1+tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,s2,i,'');
    end;
  end  else

  if AComponent is TwwLookupDialog then begin
    for i:=0 to (AComponent as TwwLookupDialog).Selected.Count -1 do begin
      s1:=LeftStr((AComponent as TwwLookupDialog).Selected[i],PosEx(#9,(AComponent as TwwLookupDialog).Selected[i],
                 Pos(#9,(AComponent as TwwLookupDialog).Selected[i])+1));
      s2:=Rightstr((AComponent as TwwLookupDialog).Selected[i],length((AComponent as TwwLookupDialog).Selected[i])-length(s1));

      if Pos(#9,s2)<>0 then
        s2 := LeftStr(s2, Pos(#9,s2)-1);

      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
          (AComponent as TwwLookupDialog).Selected[i]:=s1+tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,s2,i,'');
    end;
  end  else
  if AComponent is TPanel then begin
    (AComponent as TPanel).Caption := tblPrevodC_PREVOD.AsString;
  end else
  if AComponent is TGroupBox then begin
    (AComponent as TGroupBox).Caption := tblPrevodC_PREVOD.AsString;
  end  else
  if AComponent is TFDQuery then begin
    for i := 0 to (AComponent as TFDQuery).FieldCount -1 do begin
      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
        (AComponent as TFDQuery).Fields[i].DisplayLabel :=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,(AComponent as TFDQuery).Fields[i].DisplayLabel,i,'');
    end;
  end
{  else
  if AComponent is TFDTable then begin
          for i := 0 to (AComponent as TFDTable).FieldCount -1 do
    begin
    if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then
      (AComponent as TFDTable).Fields[i].DisplayLabel :=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
    else
     InsertARecord(AComponent,(AComponent as TFDTable).Fields[i].DisplayLabel,i,'');
   end;

  end
  else
    if AComponent is TFDQuery then begin
          for i := 0 to (AComponent as TFDQuery).FieldCount -1 do
    begin
    if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then
      (AComponent as TFDQuery).Fields[i].DisplayLabel :=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
    else
     InsertARecord(AComponent,(AComponent as TFDQuery).Fields[i].DisplayLabel,i,'');
   end;

   end}
  else
  if AComponent is TwwTable then begin
    for i := 0 to (AComponent as TwwTable).FieldCount -1 do begin
      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
          (AComponent as TwwTable).Fields[i].DisplayLabel :=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,(AComponent as TwwTable).Fields[i].DisplayLabel,i,'');
    end;
  end
  else
  if AComponent is TDataSet  then begin
    for i := 0 to (AComponent as TDataSet).FieldCount-1 do begin
      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
          (AComponent as TDataSet).Fields[i].DisplayLabel :=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,(AComponent as TDataSet).Fields[i].DisplayLabel,i,'');
    end;
  end else
  if AComponent is TDBGrid then begin
   // s:=tblPrevod.FieldByName('C_PREVOD').AsString+tblPrevod.FieldByName('C_HINT_PREVOD').AsString; //razdeljeno v dve koloni da podalšam na 480 znakov
    for i:=0 to (AComponent as Tdbgrid).Columns.Count-1 do begin
      if tblPrevod.Locate('C_OWNER;C_NAME',VarArrayOf([cOwner,AComponent.Name+'.'+IntToStr(i)]), []) then begin
        if (tblPrevodC_PREVOD.AsString <>'' ) then
         (AComponent as Tdbgrid).Columns[i].Title.Caption:=tblPrevod.FieldByName('C_PREVOD').AsString //copy(s,2,Pos(']',s)-2);
      end
      else
        InsertARecord(AComponent,(AComponent as TDBGrid).Columns[i].Title.Caption,i,'');
    end;
  end;

EXCEPT
END;
end;


procedure TdmPrevod.InsertAComponent(AComponent:TComponent);
//ta procedura doda komponento iz programa v bazo
var i:integer;
    s:string;
begin
  if (AComponent is TDBEdit)
  or (AComponent is TwwDBComboBox)
  then exit;
TRY
  if AComponent is TLabel then begin
    InsertARecord(AComponent,(AComponent as TLabel).Caption,(AComponent as TLabel).Font.Size,(AComponent as TLabel).Hint);
  end else
  if AComponent is TButton then begin
    InsertARecord(AComponent,(AComponent as TButton).Caption,(AComponent as TButton).Font.Size,(AComponent as TButton).Hint);
  end else
  if AComponent is TSpeedButton then begin
    InsertARecord(AComponent,(AComponent as TSpeedButton).Caption,0,(AComponent as TSpeedButton).Hint);
  end else
  if AComponent is TQRLabel then begin
    InsertARecord(AComponent,(AComponent as TQRLabel).Caption,(AComponent as TQRLabel).Font.Size,'');
  end else
  if AComponent is TCheckBox then begin
    InsertARecord(AComponent,(AComponent as TCheckBox).Caption,(AComponent as TCheckBox).Font.Size,(AComponent as TCheckBox).Hint);
  end else
  if AComponent is TForm then begin
    InsertARecord(AComponent,(AComponent as TForm).Caption,0,'');
  end else
  if AComponent is TQuickRep then begin
    InsertARecord(AComponent,(AComponent as TQuickRep).ReportTitle,0,'');
  end else
  if AComponent is TMenuItem then begin
    InsertARecord(AComponent,(AComponent as TMenuItem).Caption,0,'');
  end else
  if AComponent is TEdit then begin
    InsertARecord(AComponent,(AComponent as TEdit).Text,0,(AComponent as TEdit).Hint);
  end else
  if AComponent is TRadioButton then begin
    InsertARecord(AComponent,(AComponent as TRadioButton).Caption,(AComponent as TradioButton).Font.Size,(AComponent as TRadioButton).Hint);
  end else
  if AComponent is TPanel then begin
    InsertARecord(AComponent,(AComponent as TPanel).Caption,0,'');
  end else
  if AComponent is TGroupBox then begin
    InsertARecord(AComponent,(AComponent as TGroupBox).Caption,0,'');
  end else
  if AComponent is TDataSet then begin
  //  s:=tblPrevod.FieldByName('C_PREVOD').AsString+tblPrevod.FieldByName('C_HINT_PREVOD').AsString; //razdeljeno v dve koloni da podalšam na 480 znakov
    for i := 0 to (AComponent as TDataSet).FieldCount-1 do
    begin
    InsertARecord(AComponent,(AComponent as TDataSet).Fields[i].DisplayLabel,i,'');
     // (AComponent as TDataSet).Fields[i].DisplayLabel := tblPrevod.FieldByName('C_PREVOD').AsString;//copy(s,2,Pos(']',s)-2);
     // s:=copy(s,Pos(']',s)+1,500);
    end;
  end else
  if AComponent is TDBGrid then begin
 // s:=tblPrevod.FieldByName('C_PREVOD').AsString+tblPrevod.FieldByName('C_HINT_PREVOD').AsString; //razdeljeno v dve koloni da podalšam na 480 znakov
   for i:=0 to (AComponent as Tdbgrid).Columns.Count-1 do begin
    InsertARecord(AComponent,(AComponent as TDBGrid).Columns[i].Title.Caption,i,'');
       // (AComponent as Tdbgrid).Columns[i].Title.Caption:=tblPrevod.FieldByName('C_PREVOD').AsString; //copy(s,2,Pos(']',s)-2);
    //  s:=copy(s,Pos(']',s)+1,500); //text iz prevoda

   // (AComponent as TRadioButton).Caption := tblPrevodC_PREVOD.AsString;
//    (AComponent as TRadioButton).Font.Size := tblPrevod.FieldByName('C_FONT_SIZE').AsInteger;
   // (AComponent as TRadioButton).Hint := tblPrevodC_HINT_PREVOD.AsString;
   end;
  end;

  {else
  if AComponent is TDataSet then begin
    s:='';
    for i := 0 to (AComponent as TDataSet).FieldCount-1 do
    begin
      s:=s+'['+(AComponent as TDataSet).Fields[i].DisplayLabel+']';
    end;
    if s>'' then InsertARecord(AComponent,copy(s,1,240),0,copy(s,241,240));//razdeljeno v dve koloni da podalšam na 480 znakov
  end  }
EXCEPT
END;
end;

procedure TdmPrevod.InsertARecord(AComponent:TComponent;CCaption:string;FontSize:integer;CHint:string);
//doda record v tabelo in naredi INSERT v bazo
var fSize:string;
begin
  if AComponent.Name = '' then exit; //brez imena bi bilo brezveze :-)
  tblPrevod.Insert;
    tblPrevodPROFIL_ID.AsInteger := QueryPrevod.ParamByName('ProfilID').AsInteger;
    tblPrevodC_OWNER.AsString := AComponent.Owner.Name;

    //spremenjeno.......  èe je komponenta dbgrid ali dataset potem v fontsize vpišem št. polja

    if (Acomponent is TdbGrid) or (Acomponent is TdataSet) or (Acomponent is TFDQuery) or (Acomponent is TComboBox) or (Acomponent is TwwDBComboBox) or (Acomponent is TwwLookupDialog) or (Acomponent is TwwDBGrid)
    or (Acomponent is TwwTable) or (Acomponent is TFDQuery) or (AComponent is TFDTable) or (Acomponent is TRadioGroup) or (Acomponent is TDBRadioGroup) or (Acomponent is TwwDBLookupCombo) 
     then
    tblPrevodC_NAME.AsString := AComponent.Name+'.'+IntToStr(FontSize)
    else
    tblPrevodC_NAME.AsString := AComponent.Name;
   //-----------------------------------------
    tblPrevodC_CAPTION.AsString := CCaption;
    if FontSize>0 then
    begin
      tblPrevodC_FONT_SIZE.AsInteger := FontSize;
      fSize := IntToStr(FontSize);
    end else fSize := 'NULL';
    tblPrevodDATUM_SPREMEMBE.AsDateTime := Now;
    tblPrevodC_HINT.AsString := CHint;
  tblPrevod.Post;
  Query1.SQL.Text :=
    ' INSERT INTO PREVODPIKAEXE'+
    ' (PROFIL_ID,C_OWNER,C_NAME,C_CAPTION,DATUM_SPREMEMBE,C_FONT_SIZE,C_HINT)'+
    ' VALUES('+
    QueryPrevod.ParamByName('ProfilID').AsString+','+
    apo2(AComponent.Owner.Name)+',';

      //spremenjeno.......  èe je komponenta dbgrid ali dataset potem v fontsize vpišem št. polja

    if (Acomponent is TdbGrid) or (Acomponent is TdataSet) or (Acomponent is TFDQuery) or (Acomponent is TComboBox) or (Acomponent is TwwDBComboBox) or (Acomponent is TwwLookupDialog) or (Acomponent is TwwDBGrid)
    or (Acomponent is TwwTable) or (Acomponent is TFDQuery) or (AComponent is TFDTable) or (Acomponent is TRadioGroup) or (Acomponent is TDBRadioGroup) or (Acomponent is TwwDBLookupCombo)
    then
    Query1.SQL.Text:=Query1.SQL.Text+apo2(AComponent.Name+'.'+IntToStr(FontSize))+','
    else
    Query1.SQL.Text:=Query1.SQL.Text+apo2(AComponent.Name)+',';
    //------------------------------
    Query1.SQL.Text:=Query1.SQL.Text+apo2(CCaption)+','+
    'SYSDATE,'+
    fSize+','+
    apo2(CHint)+')';
  Query1.ExecSQL;
end;

procedure TdmPrevod.InsertAMsgRecord(m1,m2:string);
//doda record v tabelo in naredi INSERT v bazo
begin
  tblMsg.Insert;
    tblMsgPROFIL_ID.AsInteger := sqlMsg.ParamByName('ProfilID').AsInteger;
    tblMsgC_NAME.AsString := '0-msg';
    tblMsgC_CAPTION.AsString := m1;
    tblMsgC_HINT.AsString := m2;
    tblMsgDATUM_SPREMEMBE.AsDateTime := Now;
  tblMsg.Post;
  Query1.SQL.Text :=
    ' INSERT INTO PREVODPIKAEXE'+
    ' (PROFIL_ID,C_NAME,C_CAPTION,C_HINT,DATUM_SPREMEMBE)'+
    ' VALUES('+
    QueryPrevod.ParamByName('ProfilID').AsString+','+
    '''0-msg'','+
    apo2(m1)+','+
    apo2(m2)+','+
    'SYSDATE)';
  Query1.ExecSQL;
end;

function TdmPrevod.PrevedenMsg(Msg:string):string;
var m1,m2:string;
    nasel : boolean;
    shrmssh:String;

    function zamenjaj_presledke(str:String):String;
    var i,j,zac,kon:Integer;
    vm,vm1:String;
    begin
    zac:=0;
    kon:=0;

    for i:=0 to length(str)-1 do begin
       if str[i]<>' ' then begin
          zac:=i-1;
          if str[i]<>#0 then
          break;
          end;
   end;
   vm:=rightstr(str,length(str)-zac);

   for j:=length(vm) downto 0 do
    begin
       if vm[j]<>' ' then begin
          kon:=length(vm)-j;
          if str[i]<>#0 then
          break;
          end;
   end;
   vm1:=leftstr(vm,length(vm)-kon);     //string

  
   result:=vm1+rpads('',kon,'_');
   result:=lpads('',zac,'_')+result;
   end;

begin
   shrmssh:=Msg;
//zamenjamo blanke
 // Msg:=Replace(Msg,' ','_',false);
   Msg:=zamenjaj_presledke(Msg);
  m1 := copy(Msg,1,240);
  m2 := copy(Msg,241,240);
  //rešuje problem z newline
  m1:=Replace(m1,#13,'&',false);
  m2:=Replace(m2,#13,'&',false);

  if m2 = ''
  then nasel := tblMsg.Locate('C_NAME;C_CAPTION',VarArrayOf(['0-msg',m1]), [])
  else nasel := tblMsg.Locate('C_NAME;C_CAPTION;C_HINT',VarArrayOf(['0-msg',m1,m2]), []);
  if nasel  //èe prevod obstaja
  then result := tblMsg.FieldByName('C_PREVOD').AsString + tblMsg.FieldByName('C_HINT').AsString    //ga vrni
  else begin
                                 //drugaèe
    InsertAMsgRecord(m1,m2);                                          //shrani v bazo
    result := Msg;                                                    //in vrni original
  end;
  if result = '' then result := shrmssh
  else begin
       result:=Replace(result,'&',#13,false);
       result:=Replace(result,'_',' ',false);
  end;
                                   //nepreveden oz. na novo dodan message iz baze
end;

end.
