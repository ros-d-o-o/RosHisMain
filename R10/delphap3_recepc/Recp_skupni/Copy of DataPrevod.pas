unit DataPrevod;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Provider, BdeProv, DBClient, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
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
    procedure dmPrevodCreate(Sender: TObject);
    procedure tblPrevodAfterPost(DataSet: TDataSet);
  private
    procedure InsertARecord(AComponent:TComponent;CCaption:string;FontSize:integer;CHint:string);
    function Najdi(cowner,cname:string):boolean;
  public
    procedure PostaviProfilID(const ProfilID:integer);
    procedure InsertAComponent(AComponent:TComponent);
    procedure UpdateAComponent(AComponent:TComponent);
  end;

var
  dmPrevod: TdmPrevod;

implementation

uses
  BazeROS, AppGlob, Quickrpt, QRCtrls, extctrls, stdctrls, menus, buttons, 
  dbctrls, wwdbcomb, dbgrids;

{$R *.DFM}

procedure TdmPrevod.dmPrevodCreate(Sender: TObject);
begin
  if MsSql then EXIT;

  QueryPrevod.ParamByName('ProfilID').AsInteger := 0;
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
end;


procedure TdmPrevod.PostaviProfilID(const ProfilID:integer);
begin
  if ProfilID = dmPrevod.QueryPrevod.ParamByName('ProfilID').AsInteger then exit;  //ni treba, ker je že
  dmPrevod.tblPrevod.Close;                                                        //
  dmPrevod.QueryPrevod.ParamByName('ProfilID').AsInteger := ProfilID;              //
  if ProfilID>0 then
  begin
    dmPrevod.tblPrevod.Open;                                      //tabelo bomo odpirali samo tukaj
    dmPrevod.tblPrevod.Filter := 'C_PREVOD <> '''' OR C_HINT_PREVOD <> ''''';
  end;

end;

function TdmPrevod.Najdi(cowner,cname:string):boolean;  //fajn bi bilo, èe bi to zadevo malo pohitril
var //tblPos:TBookmark;
  distance:integer;
  doBreak:boolean;
begin
  //to je zdaj z bisekcijo
  //v SELECTU mora biti ORDER BY C_NAME, C_OWNER
  doBreak := false;   //zastavica za izhod
  distance := tblPrevod.RecordCount;
  tblPrevod.First;
  repeat
    distance := (distance+1) div 2;  //razpolovim, zaokroženo navzgor
    if (cname = tblPrevodC_NAME.AsString)    //èe je ime komponente enako iskanemu imenu
    then
      if (cowner = tblPrevodC_OWNER.AsString) then  //preveri, èe je tudi lastnik pravi
      begin
        result := true;  //èe sta bila oba prava smo na prvem recordu, vrnem true
        exit;             //in grem ven iz metode
      end
      else                      //èe pa lastnik ni bil pravi pa
        if (cowner > tblPrevodC_OWNER.AsString) //ustrezno  skoèi
        then tblPrevod.MoveBy(distance)         //gor ali
        else tblPrevod.MoveBy(-distance)        //dol po tabeli
    else        //èe ime komponente ni enako iskanemu
      if (cname > tblPrevodC_NAME.AsString)   //ustrezno skoèi
      then tblPrevod.MoveBy(distance)         //gor ali
      else tblPrevod.MoveBy(-distance);       //dol po tabeli
    if distance = 1 then   //1x je treba delati z distance = 1, potem pa grem ven
      if doBreak then
      begin
        result := false;    //nisem našel
        break;              //in zapustim zanko
      end else doBreak := true;
  until false;




(* delujoèe! probam pohitriti.
  Result := False;
  tblPos := tblPrevod.GetBookmark;
  tblPrevod.First;
  while not tblPrevod.EOF do
  begin
     if cname = tblPrevod.FieldByName('C_NAME').AsString then
       if cowner = tblPrevod.FieldByName('C_OWNER').AsString then
       begin
         Result := True;
         Break;
       end;
     tblPrevod.Next;
  end;
  if Result = False then tblPrevod.GotoBookmark(tblPos);
*)
end;

procedure TdmPrevod.InsertAComponent(AComponent:TComponent);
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
  end {else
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
begin
  if AComponent.Name = '' then exit; //brez imena bi bilo brezveze :-)
  tblPrevod.Filtered := false;  //iskal bom tudi še neprevedene componente
  if Najdi(AComponent.Owner.Name,AComponent.Name) then exit; //èe je že med prevodi je ne dodajam!
  tblPrevod.Insert;
    tblPrevodPROFIL_ID.AsInteger := QueryPrevod.ParamByName('ProfilID').AsInteger;
    tblPrevodC_OWNER.AsString := AComponent.Owner.Name;
    tblPrevodC_NAME.AsString := AComponent.Name;
    tblPrevodC_CAPTION.AsString := CCaption;
    if FontSize>0 then tblPrevodC_FONT_SIZE.AsInteger := FontSize;
    tblPrevodDATUM_SPREMEMBE.AsDateTime := Now;
    tblPrevodC_HINT.AsString := CHint;
  tblPrevod.Post;
end;

procedure TdmPrevod.UpdateAComponent(AComponent:TComponent);
var COwner,CName,s:string;
    i:integer;
begin
TRY //èe je kaj readonly ali pa kakšni dataset nagaja
  if AComponent.Name = '' then exit;
  CName := AComponent.Name;
  if AComponent.Owner=nil then COwner := '' else COwner := AComponent.Owner.Name;
  tblPrevod.Filtered := true; //išèem samo prevedene componente
  if not Najdi(COwner,CName) then exit;
//zdaj je to v SELECTU
  //if (tblPrevodC_PREVOD.AsString = '')and(tblPrevodC_HINT_PREVOD.AsString = '') then exit;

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
    (AComponent as TRadioButton).Caption := tblPrevodC_PREVOD.AsString;
//    (AComponent as TRadioButton).Font.Size := tblPrevod.FieldByName('C_FONT_SIZE').AsInteger;
    (AComponent as TRadioButton).Hint := tblPrevodC_HINT_PREVOD.AsString;
  end else
  if AComponent is TPanel then begin
    (AComponent as TPanel).Caption := tblPrevodC_PREVOD.AsString;
  end else
  if AComponent is TGroupBox then begin
    (AComponent as TGroupBox).Caption := tblPrevodC_PREVOD.AsString;
  end {else
  if AComponent is TDataSet then begin
    s:=tblPrevod.FieldByName('C_PREVOD').AsString+tblPrevod.FieldByName('C_HINT_PREVOD').AsString; //razdeljeno v dve koloni da podalšam na 480 znakov
    for i := 0 to (AComponent as TDataSet).FieldCount-1 do
    begin
      (AComponent as TDataSet).Fields[i].DisplayLabel := copy(s,2,Pos(']',s)-2);
      s:=copy(s,Pos(']',s)+1,500);
    end;
  end }

EXCEPT
END;
end;

procedure TdmPrevod.tblPrevodAfterPost(DataSet: TDataSet);
begin
  tblPrevod.ApplyUpdates(-1);
end;

end.
