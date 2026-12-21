unit FormSQL;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, FormPrazna, StdCtrls, Buttons, Grids, DBGrids, ExtCtrls, ComCtrls, 
  Db, Mask, DBClient, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmSQL = class(TfrmPrazna)
    SQL: TFDQuery;
    lblPrikaz: TLabel;
    DataSource: TDataSource;
    btnSpremembaPrikaza: TSpeedButton;
    edSearch: TMaskEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSpremembaPrikazaClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure grdKeyPress(Sender: TObject; var Key: Char);
    procedure SQLAfterOpen(DataSet: TDataSet);
    procedure SQLGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure grdDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  protected
    { Pritected declarations }
    FPrikazi : TStringList;
    FSekcije : TStringList;
    FSteviloPrikazov : Integer;
    FTekociPrikaz : Integer;
    FIzbraniSearch : Boolean;

    procedure NastaviSirinoNaXKolon(X:Integer);
    procedure NastaviSirinoMEMO;
    procedure NastaviDolzinoNaStZapisov;
    procedure PripraviGrid;

    procedure PripraviZaslon;virtual;
    procedure PripraviPrikaz;virtual;
    procedure PostaviDimenzijeOkna;virtual;
    procedure Search;virtual;
    procedure SearchSproti;virtual;
    
  public
    { Public declarations }
    msFrmSql: TfrmSQL;
    function Izbira(const Glava,PoljaRezultata,ConnectionName:string;
                    const Selekti:array of string;var Rezultat:Variant):Boolean;
    function IzbiraSifre(const Glava,PoljeRezultata,ConnectionName:string;
                         const Selekti:array of string;var Rezultat:Integer):Boolean;
    function Prikaz(const Glava,PoljaRezultata,ConnectionName:string;
                    const Selekti:array of string;var Rezultat:Variant):Boolean;
    function Osvezi : Boolean;
  end;

{ Opis sekcije: Ime=SELECT stavek;WHERE in ORDER BY stavek;WHERE in ORDER BY za iskanje }

var
  frmSQL: TfrmSQL;
  OmejiIzbor : boolean;
  OmejiIzborNaX : integer;
  MultiSel : boolean;
  Pozor_Iti, Crm_Iti, UJP_Iti : integer;

function Izbira(const Glava,PoljaRezultata,ConnectionName:string;
                const Selekti:array of string;var Rezultat:Variant):Boolean;
function IzbiraSifre(const Glava,PoljeRezultata,ConnectionName:string;
                     const Selekti:array of string;var Rezultat:Integer):Boolean;
function Prikaz(const Glava,PoljaRezultata,ConnectionName:string;
                const Selekti:array of string;var Rezultat:Variant):Boolean;

implementation

uses
  AppGlob, UnitKonvertSQL, Global_params, StrFunc, UnitPrevod;

{$R *.DFM}

function Izbira(const Glava,PoljaRezultata,ConnectionName:string;
                const Selekti:array of string;var Rezultat:Variant):Boolean;
begin
  if MultiSel then begin
    frmSQL.msFrmSql := TFrmSQL.Create(Application);
    with frmSQL.msFrmSql do begin
      Result := Izbira(Glava,PoljaRezultata,ConnectionName,Selekti,Rezultat);
      Release;
    end;
  end
  else begin
    with TFrmSQL.Create(Application) do
      begin
        Result := Izbira(Glava,PoljaRezultata,ConnectionName,Selekti,Rezultat);
        Release;
      end;
  end;
end;

function IzbiraSifre(const Glava,PoljeRezultata,ConnectionName:string;
                     const Selekti:array of string;var Rezultat:Integer):Boolean;
begin
  with TFrmSQL.Create(Application) do
    begin
      Result := IzbiraSifre(Glava,PoljeRezultata,ConnectionName,Selekti,Rezultat);
      Release;
    end;
end;

function Prikaz(const Glava,PoljaRezultata,ConnectionName:string;
                const Selekti:array of string;var Rezultat:Variant):Boolean;
begin
  with TFrmSQL.Create(Application) do
    begin
      Result := Prikaz(Glava,PoljaRezultata,ConnectionName,Selekti,Rezultat);
      Release;
    end;
end;

function TFrmSQL.Izbira(const Glava,PoljaRezultata,ConnectionName:string;
                        const Selekti:array of string;var Rezultat:Variant):Boolean;
var
  I : Integer;
  Fields : TList;

  function GetValue(Field:TField):Variant;
  begin
    with Field do
      begin
        Result := Value;
        if VarIsNull(Result) then
          if DataType = ftString then
            Result := ''
          else
            Result := 0;
      end;
  end;

begin
  Caption := PrevedenTekst(Glava);
  SQL.ConnectionName := ConnectionName;
  FPrikazi.Clear;
  for I:=0 to High(Selekti) do
    FPrikazi.Add(Selekti[I]);
  FSteviloPrikazov := FPrikazi.Count;
  FTekociPrikaz := 0;
  PripraviPrikaz;
  Result := False;
  if inherited Izbira then
    begin
      Result := not (SQL.BOF and SQL.EOF); { ni prazna lista }
      if Result then
        begin
          if Pos(';', PoljaRezultata) <> 0 then
            begin
              Fields := TList.Create;
              try
                SQL.GetFieldList(Fields, PoljaRezultata);
                Rezultat := VarArrayCreate([0, Fields.Count - 1], varVariant);
                for I := 0 to Fields.Count - 1 do
                  Rezultat[I] := GetValue(TField(Fields[I]));
              finally
                Fields.Free;
              end;
            end
          else
            Rezultat := GetValue(SQL.FieldByName(PoljaRezultata));
        end;
    end;
end;

function TFrmSQL.IzbiraSifre(const Glava,PoljeRezultata,ConnectionName:string;
                             const Selekti:array of string;var Rezultat:Integer):Boolean;
var
  RezVar : Variant;
begin
  Result := Self.Izbira(Glava,PoljeRezultata,ConnectionName,Selekti,RezVar);
  if Result then
    begin
      if VarIsArray(RezVar) or VarIsNull(RezVar) then
        Rezultat := 0
      else
        Rezultat := RezVar;
    end;
end;

function TFrmSQL.Prikaz(const Glava,PoljaRezultata,ConnectionName:string;
                        const Selekti:array of string;var Rezultat:Variant):Boolean;
var
  I : Integer;
  Fields : TList;
begin
  Caption := PrevedenTekst(Glava);
  SQL.ConnectionName := ConnectionName;
  FPrikazi.Clear;
  for I:=0 to High(Selekti) do
    FPrikazi.Add(Selekti[I]);
  FSteviloPrikazov := FPrikazi.Count;
  FTekociPrikaz := 0;
  PripraviPrikaz;
  Result := False;
  inherited Prikaz;
end;

function TFrmSQL.Osvezi : Boolean;
begin
//  Prevedi_SQL(SQL);
  SQL.Close;
  SQL.Open;
  PripraviGrid;
end;

procedure TFrmSQL.NastaviSirinoNaXKolon(X:Integer);
var
  Sirina,I,Vseh : Integer;
begin
  if (X<=0) or (X>grd.Columns.Count) then
    Vseh := grd.Columns.Count
  else
    Vseh := X;
  Sirina := Width-ClientWidth+37;
  for I:=0 to Vseh-1 do
    begin
      Sirina := Sirina+grd.Columns[I].Width;
      if Sirina>Screen.Width then
        begin
          Sirina := Screen.Width;
          Break;
        end;
    end;
  FMinWidth := Sirina;
  if FMaxWidth<FMinWidth then
    FMaxWidth := FMinWidth;
  Width := Sirina;
end;

procedure TFrmSQL.NastaviDolzinoNaStZapisov;

  function Ima6zapisov : boolean;
  var
    I : integer;
  begin
    Result := true;

    for I:=1 to 6 do begin
      grd.Datasource.DataSet.Next;
      if grd.Datasource.DataSet.EOF then begin
        Result := false;
        Break;
      end;
    end;

    grd.Datasource.DataSet.First;
  end;

begin
  if OmejiIzbor then
    Height := 390
  else if Ima6zapisov then
    Height := 390
  else
    Height := 265;
end;

procedure TFrmSQL.PostaviDimenzijeOkna;
begin
  NastaviSirinoMEMO;
  NastaviSirinoNaXKolon(0);
  NastaviDolzinoNaStZapisov;
end;

procedure TFrmSQL.PripraviGrid;
var
  I : Integer;
begin
  Pozor_Iti := -1;
  Crm_Iti := -1;
  UJP_Iti := -1;

  if MultiSel then
    grd.Options := grd.Options + [dgMultiSelect] - [dgRowSelect]
  else
    grd.Options := grd.Options - [dgMultiSelect] + [dgRowSelect];

  for I:=0 to grd.Columns.Count-1 do begin
    if (UpperCase(grd.Columns.Items[I].Title.Caption) = 'ZNESEK') and (grd.DataSource.DataSet.Fields[i] is TFloatField) then begin
      TFloatField(grd.DataSource.DataSet.Fields[i]).DisplayFormat:= '##,###,##0.00';
      grd.Columns[i].Width:=90;
    end;

    if (UpperCase(grd.Columns.Items[I].Title.Caption) = 'POZOR') then
      Pozor_Iti := I;

    if (UpperCase(grd.Columns.Items[I].Title.Caption) = 'UJP') then
      UJP_Iti := I;

    if (UpperCase(grd.Columns.Items[I].Title.Caption) = 'PZ') then
      Crm_Iti := I;


    if (UpperCase(grd.Columns.Items[I].Title.Caption) <> 'PZ') then
      grd.Columns.Items[I].Title.Caption := PrevedenTekst(
                                            UpperCase(Copy(grd.Columns.Items[I].Title.Caption,1,1)) +
                                            AnsiLowerCase(Copy(grd.Columns.Items[I].Title.Caption,2,Length(grd.Columns.Items[I].Title.Caption)-1)));
  end;
end;

procedure TFrmSQL.PripraviZaslon;
var
  I,MaxWidth : Integer;
begin
  btnSpremembaPrikaza.Visible := FSteviloPrikazov>1;
  MaxWidth := 0;
  for I:=0 to FPrikazi.Count-1 do
    begin
      lblPrikaz.Caption := PrevedenTekst(Trim(FPrikazi.Names[FTekociPrikaz]));
      if lblPrikaz.Width>MaxWidth then MaxWidth := lblPrikaz.Width;
    end;
  lblPrikaz.Caption := PrevedenTekst(Trim(FPrikazi.Names[FTekociPrikaz]));
  if btnSpremembaPrikaza.Visible then
    lblPrikaz.Left := btnSpremembaPrikaza.Left+btnSpremembaPrikaza.Width+8
  else
    lblPrikaz.Left := btnSpremembaPrikaza.Left;
//  edSearch.Left := lblPrikaz.Left+MaxWidth+14;
  PostaviDimenzijeOkna;
  edSearch.Clear;
end;

procedure TFrmSQL.PripraviPrikaz;
var
  Ime : string;

  procedure PripraviInitZapis;
  var
    Iskani,Osnova : string;
    I : Integer;
  begin
    Iskani := '1111111';
    Osnova := FSekcije[2];
    I := Pos('$',Osnova);
    if I>=0 then
      begin
        System.Delete(Osnova,I,1);
        System.Insert(Iskani,Osnova,I);
        SQL.SQL.Text := FSekcije[0]+' '+Osnova; { select, where in order by za iskanje }
      end
    else
      SQL.SQL.Text := FSekcije[0]+' '+FSekcije[1]; { select, where in order by za vse }
  end;

begin
  Ime := FPrikazi.Names[FTekociPrikaz];
  FSekcije.Free;
  FSekcije := ParseSemiColonString(Fprikazi.Values[Ime]);

  if OmejiIzbor then
    PripraviInitZapis
  else
    SQL.SQL.Text := FSekcije[0]+' '+FSekcije[1]; { select, where in order by }

  Prevedi_SQL(SQL);
  SQL.Open;
  PripraviGrid;
  PripraviZaslon;
  if (not AutoSearch_prm) AND OmejiIzbor then
    ActiveControl := edSearch
  else
    ActiveControl := grd;
end;

procedure TfrmSQL.Search;
var
  Iskani,Osnova : string;
  I : Integer;
begin
  FIzbraniSearch := False;
  Iskani := DvaApostrofa(AnsiUpperCase(Trim(edSearch.Text)));
  if Iskani<>'' then
    begin
      Osnova := FSekcije[2];
      I := Pos('$',Osnova);
      if I>=0 then
        begin
          System.Delete(Osnova,I,1);
          System.Insert(Iskani,Osnova,I);
          SQL.SQL.Text := FSekcije[0]+' '+Osnova; { select, where in order by za iskanje }
          FIzbraniSearch := True;
        end
      else
        SQL.SQL.Text := FSekcije[0]+' '+FSekcije[1]; { select, where in order by za vse }
    end
  else
    SQL.SQL.Text := FSekcije[0]+' '+FSekcije[1]; { select, where in order by za vse }

  if (not OmejiIzbor) OR
     (OmejiIzbor AND (Length(Iskani) >= OmejiIzborNaX)) then begin
    Prevedi_SQL(SQL);
    SQL.Open;
    PripraviGrid;
    ActiveControl := grd;
    edSearch.Clear;
  end;
end;

procedure TfrmSQL.SearchSproti;
var
  Iskani,Osnova : string;
  I : Integer;
begin
  FIzbraniSearch := False;
  Iskani := DvaApostrofa(AnsiUpperCase(Trim(edSearch.Text)));

  if (not OmejiIzbor) OR
     (OmejiIzbor AND (Length(Iskani) >= OmejiIzborNaX)) then begin

    if Iskani<>'' then
      begin
        Osnova := FSekcije[2];
        I := Pos('$',Osnova);
        if I>=0 then
          begin
            System.Delete(Osnova,I,1);
            System.Insert(Iskani,Osnova,I);
            SQL.SQL.Text := FSekcije[0]+' '+Osnova; { select, where in order by za iskanje }
            FIzbraniSearch := True;
          end
        else
          SQL.SQL.Text := FSekcije[0]+' '+FSekcije[1]; { select, where in order by za vse }
      end
    else
      SQL.SQL.Text := FSekcije[0]+' '+FSekcije[1]; { select, where in order by za vse }

    Prevedi_SQL(SQL);
    SQL.Open;
    PripraviGrid;
  end;
end;

procedure TfrmSQL.FormCreate(Sender: TObject);
begin
  inherited;
  FPrikazi := TStringList.Create;
  FSekcije := TStringList.Create;
end;

procedure TfrmSQL.FormDestroy(Sender: TObject);
begin
  FPrikazi.Free;
  FSekcije.Free;
  inherited;
end;

procedure TfrmSQL.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Shift=[]) and (Key=VK_F2) then
    begin
      btnSpremembaPrikazaClick(Self);
      Key := 0;
      Exit;
    end
  else if ActiveControl=edSearch then
    begin
      if Shift=[] then
        begin
          if (Key=VK_RETURN) and (FIzbraniSearch or (Trim(edSearch.Text)<>'')) then
            begin
              Key := 0;
              Search;
              Exit;
            end
          else if Key=VK_DOWN then
            begin
              Key := 0;
              grd.Datasource.DataSet.Next;
              Exit;
            end
          else if Key=VK_UP then
            begin
              Key := 0;
              grd.Datasource.DataSet.Prior;
              Exit;
            end;
        end;
    end
  else if (Shift=[]) and (Key=VK_F3) then
    begin
      ActiveControl := edSearch;
      Key := 0;
      Exit;
    end;
  inherited;
end;

procedure TfrmSQL.btnSpremembaPrikazaClick(Sender: TObject);
var
  Ime : string;
begin
  if not btnSpremembaPrikaza.Visible then Exit;
  Inc(FTekociPrikaz);
  if FTekociPrikaz>=Fprikazi.Count then
    FTekociPrikaz := 0;
  Ime := FPrikazi.Names[FTekociPrikaz];
  lblPrikaz.Caption := PrevedenTekst(Trim(Ime));
  FSekcije.Free;
  FSekcije := ParseSemiColonString(Fprikazi.Values[Ime]);
  SQL.SQL.Text := FSekcije[0]+' '+FSekcije[1]; { select, where in order by }
  Prevedi_SQL(SQL);

  if not OmejiIzbor then begin
    SQL.Open;
    PripraviGrid;
  end;

  edSearch.Clear;
  {ActiveControl := edSearch;}
end;

procedure TfrmSQL.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    begin
      Key := #0;
      exit;
    end;
  inherited;
end;

procedure TfrmSQL.grdKeyPress(Sender: TObject; var Key: Char);
var
  S : string;
begin
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
    S := '';
    S := S + Key;
    S := AnsiUpperCase(S);
    edSearch.Text := edSearch.Text+S{Key};
    edSearch.SelStart := Length(edSearch.Text)+1;

    SearchSproti;
    {if not SearchSQL(edSearch.Text) then
      edSearch.Text := '';}
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    edSearch.Text := Copy(edSearch.Text,1,Length(edSearch.Text)-1);
    edSearch.SelStart := Length(edSearch.Text)-1;

    SearchSproti;

    {if edSearch.Text<>'' then begin
      edSearch.Text := '';}
    Key := #0;
  end;
end;

procedure TfrmSQL.SQLAfterOpen(DataSet: TDataSet);
var i:Integer;
begin
  inherited;
  for i:=0 to sql.FieldCount-1 do begin
      if (sql.Fields[i] is TBlobField) or (sql.Fields[i] is TMemoField) then
      sql.Fields[i].OnGetText:=SQLGetText;
  end;
end;

procedure TfrmSQL.SQLGetText(Sender: TField; var Text: String;
  DisplayText: Boolean);
begin
  inherited;
  Text:=Sender.AsString;
end;

procedure TfrmSQL.NastaviSirinoMEMO;
var i:Integer;
begin
  for i:=0 to grd.Columns.Count-1 do begin
    if (grd.DataSource.DataSet.Fields[i] is TBlobField) or (grd.DataSource.DataSet.Fields[i] is TMemoField) then begin
     // if grd.DataSource.DataSet.Fields[i].DisplayWidth>100 then
     //   grd.Columns[i].Width:=grd.DataSource.DataSet.Fields[i].DisplayWidth*100;
    //  else
      grd.Columns[i].Width:=1000;
    end;
  end;
end;

procedure TfrmSQL.grdDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  inherited;

  try
    if (Pozor_Iti<>-1) AND
       (grd.DataSource.DataSet.Fields[Pozor_Iti].AsString = '2') then

      with Sender as TDBGrid do begin
     //   Canvas.Brush.Color:= clRed;
        Canvas.Font.Color:= clRed;
        Canvas.Font.Style := [fsBold];
        DefaultDrawColumnCell(Rect,DataCol,Column,State);
      end;
  except
    Pozor_Iti := -1;
  end;

  try
    if (UJP_Iti<>-1) AND
       (grd.DataSource.DataSet.Fields[UJP_Iti].AsString <> '') then

      with Sender as TDBGrid do begin
     //   Canvas.Brush.Color:= clRed;
        Canvas.Font.Color:= clRed;
        Canvas.Font.Style := [fsBold,fsItalic];
        DefaultDrawColumnCell(Rect,DataCol,Column,State);
      end;
  except
    UJP_Iti := -1;
  end;

  try
    if (Crm_Iti<>-1) AND
       (grd.DataSource.DataSet.Fields[Crm_Iti].AsString <> '') then

      with Sender as TDBGrid do begin
     //   Canvas.Brush.Color:= clRed;
        Canvas.Font.Color:= clGreen;
    //    Canvas.Font.Color:= clBlue;
        Canvas.Font.Style := [fsBold];
        DefaultDrawColumnCell(Rect,DataCol,Column,State);
      end;
  except
    Crm_Iti := -1;
  end;

end;

end.


