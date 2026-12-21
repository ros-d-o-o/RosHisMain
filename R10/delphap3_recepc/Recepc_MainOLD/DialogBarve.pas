unit DialogBarve;
// Plahta .. skupna  = 1
// Hotel  .. skupina = 2

interface

uses
  Windows, Dialogs, //BazeROS, DBClient,
  ExtCtrls;


const TableNastavitveName='RecepcijaNastavitve';
      database_ime='DBRECEPC';


      penwidth=2; //ŠIRINA OBROBE
(*
      POLJA TABELE EVENTNASTAVITVE
        SKUPINA
        ZAP_ST
        N15_1            FONT_SIZE
        N15_2            FONT_COLOR
        S255_1           FONT_STYLE
        S255_2           FONT_NAME
        N15_3            BARVA_FILL
        N15_4            BARVA_ROB
        KOMENTAR
        IZPIS
*)


type TLastnosti = record
        Opis:string[100];
        Komentar:string[100];
        Font:TFont;
        FillRectC:Tcolor;
        RectangleC:TColor;
end;

const ZapisovBarv=25; {24;}
      ZapisovBarvHotel=11;


type TVseBarve =record
       Barve:array[0..ZapisovBarv+1] of TLastnosti;
       BarveHotel:array[0..ZapisovBarvHotel+1] of TLastnosti;
       Aktivno:TColor;//okvir
  //1..opis
  //2..barva celice
  //3..barva obrobe
  //4..font
  //5..style


end;



type
  TdlgBarveTabela = class(TForm)
    grdB: TDrawGrid;
    ColorDialog1: TColorDialog;
    PopupMenu1: TPopupMenu;
    Obroba1: TMenuItem;
    FillRect1: TMenuItem;
    Font1: TMenuItem;
    Aktivno1: TMenuItem;
    pnlGumbi: TPanel;
    btnShraniFile: TBitBtn;
    dlgSaveFile: TSaveDialog;
    btnShraniVBazo: TButton;
    dlgOpen: TOpenDialog;
    btnOdpriFile: TBitBtn;
    btnPonastavi: TButton;
    btnBeriIzBaze: TButton;
    clr: TColorDialog;
    procedure grdBDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);


    procedure Obroba1Click(Sender: TObject);
    procedure FillRect1Click(Sender: TObject);
    procedure Font1Click(Sender: TObject);
    procedure grdBMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure grdBKeyPress(Sender: TObject; var Key: Char);
    procedure btnShraniFileClick(Sender: TObject);
    procedure btnOdpriFileClick(Sender: TObject);
    procedure Aktivno1Click(Sender: TObject);
    procedure grdBClick(Sender: TObject);
    procedure btnShraniVBazoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnPonastaviClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure btnBeriIzBazeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    ti_Skupina:Integer;
    ti_Barv:Integer;
    Function Beri_TabelaNastavitve(var pBarve:array of TLastnosti):boolean;
//    Function Beri_Z_DEFINICIJE2VseBarve:boolean;
//    Function NarediTabeloZ_DEFINICIJE:boolean;

    Procedure InicializirajHotel;
    Procedure InicializirajPlahta;
//    Procedure ZapisiVBazo(pVseBarve:TVseBarve);
    Procedure ZapisiVTabeloNastavitve(pBarve: array of TLastnosti; piSkupina:Integer);
    { Private declarations }
  Protected
      Procedure Inicializiraj;
  public
    { Public declarations }
    Property SkupinaTabela:Integer Read ti_Skupina write ti_Skupina;
    Property VrsticTabela:Integer Read ti_Barv;
    procedure RefreshBarve;
  end;



var
  DlgBarveTabela: TDlgBarveTabela;
  VseBarve: TVseBarve;


implementation

uses
  APPGlob, DataSQL, UnitPrevod, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

{$R *.dfm}

Procedure TDlgBarveTabela.InicializirajPlahta;
var i,j,x,y:integer;
          Function StatusOpis(piStatus:Integer):String;
          Begin
            try
              result:='Status='+inttostr(piStatus)
          {  i:=pos(#9,frmEventShort.cbfaza.Items[piStatus]);
            Result:=copy(frmEventShort.cbfaza.Items[piStatus],1,i-1);}
            except
              Result:='';
            end;
          End;

Begin
  with VseBarve  do
  begin



(*

Barva:  1  - prijava
        2  - potrjena rezervacija - fizièna
        3  - nepotrjena rezervacija - fizièna
        4  - potrjena rezervacija
        5  - nepotrjena rezervacija
        6  - blokirana soba
        7  - zakup sobe
        8  - zakup
        14 - ponudbena rezervacija - U
        15 - informativna rezervacija - I
        12 - ponudbena rezervacija - fizièna - U
        13 - informativna rezervacija - fizièna - I
        16 - pogodbena rezervacija - fizièna - A
        18 - opcija - rezervacija - fizièna - O
        17 - pogodbena rezervacija - A
        19 - opcija rezervacija - O
        20 - fiksirana soba
        99 - neuporabna
*)




(*        if statussobe=2 then
          Barva := clLime{clGreen}
        else if statussobe=3 then
          Barva := clWhite
        else if statussobe=4 then
          Barva := clGreen
        else if statussobe=6 then
          Barva := clOlive
        else if statussobe=7 then
          Barva := clBlue
        else if statussobe=8 then
          Barva := clBlue
        else if (statussobe=12) OR (statussobe=14) then
          Barva := clSilver
        else if (statussobe=13) OR (statussobe=15) then
          Barva := $000080FF
        else if (statussobe=99) then
          Barva := clSilver{clGray}
        else if (statussobe=18) OR (statussobe=19) then
          Barva := $008000FF
        else if (statussobe=20) then
          Barva := $009B0EE7  {-$000DA2F2}
        else if (statussobe=16) OR (statussobe=17) then begin
          if Recepcija_prm='LARIX' then
            Barva := $00FF8080
          else begin
            if statussobe=16 then
              Barva := clWhite
            else
              Barva := clYellow;
          end;
        end
        else
          Barva := clYellow;

          Barva:  1  - prijava

*)

   i:=-1;   Aktivno:=clBlack;

//0
    inc(i);
    Barve[i].Font:=TFont.Create;
    Barve[i].Opis:='Aktivna celica';
    Barve[i].Komentar:='BARVE';
    Barve[i].Font.color:=clBlack;
    Barve[i].FillRectC:=clAqua;
    Barve[i].RectangleC:=clBlue;

    //2  - potrjena rezervacija - fizièna
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='1  - prijavljena soba';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clRed;
   Barve[i].RectangleC:=clGreen;


//1
    //2  - potrjena rezervacija - fizièna
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='2  - potrjena rezervacija - fizièna';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clLime;
   Barve[i].RectangleC:=clGreen;


//2
    //16 - pogodbena rezervacija - fizièna - A
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='16 - pogodbena rezervacija - fizièna - A';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clYellow;
   Barve[i].RectangleC:=clGreen;

//3
    //18 - opcija - rezervacija - fizièna - O
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='18 - opcija - rezervacija - fizièna - O';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=$008000FF;
   Barve[i].RectangleC:=clGreen;

//4
    //3  - nepotrjena rezervacija - fizièna
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='3  - nepotrjena rezervacija - fizièna';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clWhite;
   Barve[i].RectangleC:=clGreen;

//5
    //12 - ponudbena rezervacija - fizièna - U
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='12 - ponudbena rezervacija - fizièna - U';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver;
   Barve[i].RectangleC:=clGreen;


//6
   //13 - informativna rezervacija - fizièna - I
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='13 - informativna rezervacija - fizièna - I';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=$000080FF;
   Barve[i].RectangleC:=clGreen;

//7
    //4  - potrjena rezervacija
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='4  - potrjena rezervacija';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clGreen;
   Barve[i].RectangleC:=clGreen;

//8
    //17 - pogodbena rezervacija - A
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='17 - pogodbena rezervacija - A';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=$00FF8080;
   Barve[i].RectangleC:=clGreen;

//9
    //19 - opcija rezervacija - O
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='19 - opcija rezervacija - O';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=$008000FF;
   Barve[i].RectangleC:=clGreen;

//10
   //5  - nepotrjena rezervacija
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='5  - nepotrjena rezervacija';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clYellow;
   Barve[i].RectangleC:=clGreen;

//11
    //14 - ponudbena rezervacija - U
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='14 - ponudbena rezervacija - U';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver;
   Barve[i].RectangleC:=clGreen;


//12
    //15 - informativna rezervacija - I
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='15 - informativna rezervacija - I';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=$000080FF;
   Barve[i].RectangleC:=clGreen;

//13
   //6  - blokirana soba
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='6  - blokirana soba';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clOlive;
   Barve[i].RectangleC:=clGreen;


//14
   //7  - zakup sobe
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='7  - zakup sobe';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clBlue;
   Barve[i].RectangleC:=clGreen;
//15
   //8  - zakup
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='8  - zakup';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clBlue;
   Barve[i].RectangleC:=clGreen;

   //8  - fiksirana
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='20  - fiksirana';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clBlue;
   Barve[i].RectangleC:=clGreen;


//16
   //99 - neuporabna
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='99 - neuporabna';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver{clGray};
   Barve[i].RectangleC:=clGreen;

//11
    //21 - S - ponudba - V
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='21 - S - ponudba - V';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver;
   Barve[i].RectangleC:=clGreen;

//11
    //22 - S - ponudba - fizièna - V
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='22 - S - ponudba - fizièna - V';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver;
   Barve[i].RectangleC:=clGreen;

//11
    //23 - V teku  - T
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='23 - V teku  - T';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver;
   Barve[i].RectangleC:=clGreen;

//11
    //24 - V teku - fizièna - T
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='24 - V teku - fizièna - T';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver;
   Barve[i].RectangleC:=clGreen;

//11
    //25 - Napotnica - Z
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='25 - Napotnica - Z';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver;
   Barve[i].RectangleC:=clGreen;

//11
    //26 - Napotnica - fizièna - Z
   inc(i);
   Barve[i].Font:=TFont.Create;
   Barve[i].Opis:='26 - Napotnica - fizièna - Z';
   Barve[i].Komentar:='BARVE';
   Barve[i].Font.color:=clBlack;
   Barve[i].FillRectC:=clSilver;
   Barve[i].RectangleC:=clGreen;


  end;

End;//Procedure TDlgBarveTabela.InicializirajPlahta;

Procedure TDlgBarveTabela.InicializirajHotel;
var
  i,j,x,y:integer;
Begin
   i:=-1;
  with VseBarve do
  begin
//0
    inc(i);
    BarveHotel[i].Font:=TFont.Create;
    BarveHotel[i].Opis:='Aktivna celica';
    BarveHotel[i].Komentar:='BARVE';
    BarveHotel[i].Font.color:=clBlack;
    BarveHotel[i].FillRectC:=clAqua;
    BarveHotel[i].RectangleC:=clBlue;

//1
   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Opis:='0  - Prostor';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clSilver;
   BarveHotel[i].RectangleC:=clSilver;


//2
   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Opis:='0  - Prosta soba';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clGreen;
   BarveHotel[i].RectangleC:=clSilver;


//3
   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Opis:='1  - Zasedena soba';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clRed;
   BarveHotel[i].RectangleC:=clSilver;


//4

   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Opis:='2  - Neoèišèena soba';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clYellow;
   BarveHotel[i].RectangleC:=clSilver;

//5

   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Opis:='5 - Rezervirana soba';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clTeal;
   BarveHotel[i].RectangleC:=clSilver;

//6

   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Opis:='6 - Blokirana soba';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clOlive;
   BarveHotel[i].RectangleC:=clSilver;

//7

   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Opis:='Neuporabna';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clGray;
   BarveHotel[i].RectangleC:=clSilver;

//8

   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Font.Style:=[fsUnderline,fsItalic];
   BarveHotel[i].Opis:='V Odhodu';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clRed;
   BarveHotel[i].RectangleC:=clSilver;

//9
   inc(i);
   BarveHotel[i].Font:=TFont.Create;
//   BarveHotel[i].Font.Style:=[fsUnderline];
   BarveHotel[i].Opis:='V Odhodu + rezervacija';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clFuchsia;
   BarveHotel[i].RectangleC:=clSilver;



//10
   inc(i);
   BarveHotel[i].Font:=TFont.Create;
   BarveHotel[i].Font.Style:=[fsUnderline];
   BarveHotel[i].Opis:='konflikt - zasedena in rezervacija';
   BarveHotel[i].Komentar:='BARVE';
   BarveHotel[i].Font.color:=clBlack;
   BarveHotel[i].FillRectC:=clWhite;
   BarveHotel[i].RectangleC:=clSilver;



  end;//with vsebarve
End;//Procedure TDlgBarveTabela.InicializirajHotel;


Procedure TDlgBarveTabela.Inicializiraj;

Begin
  case SkupinaTabela of
    1,11:begin InicializirajPlahta; ti_Barv:=ZapisovBarv;end;
    2   :begin InicializirajHotel; ti_Barv:=ZapisovBarvHotel;end;
  end;

End;


procedure TDlgBarveTabela.grdBDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);

       Procedure Barvaj(pBarve:array of TLastnosti);
       Begin
         try
          with grdB.canvas do
          begin
            Pen.Width:=penwidth;
            Font.Name:=pBarve[ARow].Font.Name;
            Font.Style:=pBarve[ARow].Font.Style;
            Font.Color:=pBarve[ARow].Font.Color;
            Font.Size:=pBarve[ARow].Font.Size;


        //    if Barve[ARow].barvaRect<>nil then
            begin
              Brush.Color:=pBarve[ARow].FillRectC  ;
              if ARow=grdB.Row then Pen.Color:=pBarve[0].RectangleC
                               else Pen.Color:=pBarve[ARow].RectangleC ;
              FillRect(rect);
              Rectangle(rect.Left,rect.Top,rect.Right,rect.Bottom );
            end;

            TextOut(Rect.Left+2 ,Rect.Top+2 ,pBarve[Arow].Opis );

          end;
         except
         end;

       End;

begin
  case SkupinaTabela of
    1,11:Barvaj(VseBarve.Barve);
    2   :Barvaj(VseBarve.BarveHotel);
  end;
end;




procedure TDlgBarveTabela.Obroba1Click(Sender: TObject);
begin
  clr.Color := vsebarve.Barve[grdB.Row].RectangleC;
  if clr.Execute then
  case SkupinaTabela of
    1,11: vsebarve.Barve[grdB.Row].RectangleC := clr.Color;
    2   : vsebarve.BarveHotel[grdB.Row].RectangleC := clr.Color;
  end
end;

procedure TDlgBarveTabela.FillRect1Click(Sender: TObject);
begin
  clr.Color := vsebarve.Barve[grdB.Row].FillRectC;
  if clr.Execute then
  case SkupinaTabela of
   1,11: vsebarve.Barve[grdB.Row].FillRectC := clr.Color;
   2   : vsebarve.BarveHotel[grdB.Row].FillRectC := clr.Color;
  end;
end;

procedure TDlgBarveTabela.Font1Click(Sender: TObject);
var
  fontDlg:TFontDialog;
  lFont:TFont;
begin
  fontDlg:=TFontDialog.Create(self);
  case SkupinaTabela of
    1,11:  fontDlg.Font.assign(vsebarve.Barve[grdB.Row].Font);
    2   :  fontDlg.Font.assign(vsebarve.BarveHotel[grdB.Row].Font);
  end;

  if fontDlg.Execute then
  try
    lFont:=TFont.Create;
    lFont.Assign(fontDlg.font);
    case SkupinaTabela of
      1,11:begin
          vsebarve.Barve[grdB.Row].Font.Free;
          vsebarve.Barve[grdB.Row].Font:=NIL;
        end;
      2:begin
          vsebarve.BarveHotel[grdB.Row].Font.Free;
          vsebarve.BarveHotel[grdB.Row].Font:=NIL;
        end;
    end;//case
  finally
    case SkupinaTabela of
      1,11: vsebarve.Barve[grdB.Row].Font :=lFont;
      2   : vsebarve.BarveHotel[grdB.Row].Font :=lFont;
    end;
  end;
end;

(*
Function TDlgBarveTabela.NarediTabeloZ_DEFINICIJE:boolean;
var lSQL:TFDQuery;
Begin
  result:=false;
  lSQL:=TFDQuery.Create(self);

  TRY
    with lSQL do
    begin
      ConnectionName:=ImeBaze;
      SQL.Clear;

      SQL.Add('CREATE TABLE '+ImeTabeleBarve);
      SQL.Add('(');
      SQL.Add('  IZPIS       VARCHAR2(100),');
      SQL.Add('  FONT_SIZE   NUMBER(2),');
      SQL.Add('  FONT_COLOR  NUMBER(11),');
      SQL.Add('  FONT_STYLE  VARCHAR2(255),');
      SQL.Add('  BARVA_FILL  NUMBER(11),');
      SQL.Add('  BARVA_ROB   NUMBER(11),');
      SQL.Add('  KOMENTAR    VARCHAR2(100),');
      SQL.Add('  ZAP_ST      NUMBER(7)');
      SQL.Add(')');
      ExecSQL;

      result:=true;
    end;

  except
    result:=false;
  end;

    lsql.Free;
end;
*)


procedure TDlgBarveTabela.grdBMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var c,r:integer;
begin

  grdB.MouseToCell(x,y,c,r);
  grdB.Row:=R;
end;

procedure TDlgBarveTabela.grdBKeyPress(Sender: TObject; var Key: Char);
begin
  if ord(key)=27 then close;
end;

(*
Procedure TDlgBarveTabela.ZapisiVBazo(pVseBarve:TVseBarve);
var i,j:integer;
    lSQL:TFDQuery;
    lsFontStyle:string;
Begin
  lSQL:=TFDQuery.create(self);
  try
    lSQL.ConnectionName:=ImeBaze;

    for i:=0 to ZapisovBarv do
    with LSQL do
    with Vsebarve do
    begin
      SQL.Clear;

      SQL.Add('update '+ImeTabeleBarve+' set');
      SQL.Add(' IZPIS='''+Barve[i].Opis+''', ');
      SQL.Add(' FONT_SIZE='''+inttostr(Barve[i].Font.Size)+''', ');
      SQL.Add(' FONT_COLOR='''+inttostr(Barve[i].Font.Color)+''', ');

      lsFontStyle:='';

      if fsBold in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsBold,';
      if fsItalic	 in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsItalic,';
      if fsUnderline in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsUnderline,';
      if fsStrikeOut	 in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsStrikeOut,';

      if length(lsFontStyle)=0 then lsFontStyle:=' ';
      SQL.Add(' FONT_STYLE='''+lsFontStyle+''', ');
      SQL.Add(' BARVA_FILL='''+inttostr(Barve[i].FillRectC)+''', ');
      SQL.Add(' BARVA_ROB='''+inttostr(Barve[i].RectangleC)+'''');
      SQL.Add(' where ZAP_ST='''+inttostr(i+1)+'''');


      LSQL.ExecSQL;
      if lsql.RowsAffected=0 then
      begin
        SQL.Clear;
        if lsFontStyle='' then lsFontStyle:=' ';
        SQL.Add('insert into '+ImeTabeleBarve+' (ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR)');
        SQL.Add('VALUES (' +inttostr(i+1)+','''+ Barve[i].Opis+''','+inttostr(Barve[i].Font.Size)+','+inttostr(Barve[i].Font.Color)+','''+lsFontStyle+''','+inttostr(Barve[i].FillRectC)+','+inttostr(Barve[i].RectangleC)  +','+ '''Komentar'''+ '  ) ');
        ExecSQL;
      end;


    end;//for i with

    with LSQL do   //aktivna celica
    with Vsebarve do
    begin
      SQL.Clear;
      SQL.Add('update '+ImeTabeleBarve+' set');
      SQL.Add(' BARVA_ROB='''+inttostr(Aktivno)+'''');
      SQL.Add(' where ZAP_ST='''+inttostr(99)+'''');
      ExecSQL;
      if lsql.RowsAffected=0 then
      begin
        SQL.Clear;
        SQL.Add('insert into '+ImeTabeleBarve+' (ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR)');
        SQL.Add('VALUES (' +inttostr(99)+','''+ 'Aktivna obroba'+''','+inttostr(0)+','+inttostr(0)+','+''' prazno '''+','+inttostr(0)+','+inttostr(aktivno)  +','+ '''Komentar'''+ '  ) ');
        ExecSQL;
      end;
    end;

    btnShraniVBazo.Tag:=1;//ZAPIS V BAZO JE BIL
  finally
    lsql.free;
  end;
End;
*)
procedure TDlgBarveTabela.btnShraniFileClick(Sender: TObject);
var f:file of TVseBarve;
begin
 try
  dlgSaveFile.Filter:='*.dat';
  dlgSaveFile.Execute;
  if length(dlgSaveFile.FileName)=0 then exit;
  assignFile(f,dlgSaveFile.FileName+'.dat');
  rewrite(f);

  Write(f,vsebarve);
  closefile(f);
 finally
  grdb.SetFocus;
 end;
end;

procedure TDlgBarveTabela.btnOdpriFileClick(Sender: TObject);
var f:file of TVseBarve;
   x1:TVseBarve;
begin
 try
  dlgSaveFile.Filter:='*.dat';
  dlgOpen.Execute;
  if length(dlgOpen.FileName)=0 then exit;
  assignFile(f,dlgOpen.FileName);
  reset(f);
  Read(f,x1);
  closefile(f);
  vseBarve:=x1;
 finally
  grdb.SetFocus;
  grdB.Repaint;
 end;
end;


procedure TDlgBarveTabela.Aktivno1Click(Sender: TObject);
begin
  clr.Color := VseBarve.Aktivno;
  if clr.Execute then
    VseBarve.Aktivno := clr.Color;
end;

procedure TDlgBarveTabela.grdBClick(Sender: TObject);
begin
  grdB.Repaint ;
end;

procedure TDlgBarveTabela.btnShraniVBazoClick(Sender: TObject);
begin
  case SkupinaTabela of
    1,11:ZapisiVTabeloNastavitve(VseBarve.Barve,1);
    2   :ZapisiVTabeloNastavitve(VseBarve.BarveHotel,1);
  end;
//  ZapisiVBazo(VseBarve);


end;


Function PretvoriBarve2Nastavitve:Integer;
//result: -1..napaka,0..že obstajala,1..uspešno tabela, 2 uspešno tabela in prepis podatkov
//result: 3  ..uspešno dodano novo polje
var
//  lTabela:TFDTable;
  lSQL,lSQL1:TFDQuery;
  LOK:boolean;
Begin
  result:=0;

(*
  lSQL:=TFDQuery.Create(NIL);
  lSQL1:=TFDQuery.Create(NIL);


  lSQL.ConnectionName:=database_ime;
  lSQL1.ConnectionName:=database_ime;


  try   //pogleda èe obstaja tabela
    lsql.sql.clear;
    lSQL.SQL.text:='select * from '+TableNastavitveName;
    lsql.open;
  except
    result:=-1;
  end;

  if (result=-1) then
  with lSQL do
  try
    Close;
    SQL.Clear;
    if ORACLE then
      sql.Text:='    CREATE TABLE '+TableNastavitveName+#13+
                '('+#13+
                '  SKUPINA   NUMBER(7)                           NOT NULL,'+#13+
                '  ZAP_ST    NUMBER(15),'+#13+
                '  N15_1     NUMBER(15,2),'+#13+
                '  N15_2     NUMBER(15),'+#13+
                '  N15_3     NUMBER(15),'+#13+
                '  N15_4     NUMBER(15),'+#13+
                '  S255_1    VARCHAR2(255 ),'+#13+
                '  S255_2    VARCHAR2(255 ),'+#13+
                '  KOMENTAR  VARCHAR2(100 ),'+#13+
                '  IZPIS     VARCHAR2(100 )'+#13+
                ')'
    else
      sql.Text:='    CREATE TABLE '+TableNastavitveName+#13+
                '('+#13+
                '  SKUPINA   float(7)                           NOT NULL,'+#13+
                '  ZAP_ST    float(15),'+#13+
                '  N15_1     float(15),'+#13+
                '  N15_2     float(15),'+#13+
                '  N15_3     float(15),'+#13+
                '  N15_4     float(15),'+#13+
                '  S255_1    varchar(255),'+#13+
                '  S255_2    VARCHAR(255 ),'+#13+
                '  KOMENTAR  varchar(100),'+#13+
                '  IZPIS     varchar(100)'+#13+
                ')';
    ExecSQL;
    result:=1;
    try CommitUpdates; except end;
  except
    result:=-1;
  end;


  if result=0 then //novo polje!!
  begin
    try   //pogleda èe obstaja tabela
      lsql.sql.clear;
      lSQL.SQL.text:='select S255_2 from '+TableNastavitveName;
      lsql.open;
    except
      lsql.sql.clear;

      try
        if oracle
        then
          lSQL.SQL.text:='alter table '+TableNastavitveName+ ' add ( S255_2 varchar2(255) )'
        else
          lSQL.SQL.text:='alter table '+TableNastavitveName+ ' add S255_2 varchar(255) )';

        lsql.ExecSQL;
        result:=0;
       except
         result:=-1;
       end;

       result:=3;
    end;
  end;


(*
     //kreirana    že obstajala
  if (result=1) or (result=0) then
  try//potrebno je prepisati podatke iz Barve v Nastavitve

    lSQL.Close;
    lSQL.SQL.Clear;
    lSQL.SQL.Add(' select ''1'' SKUPINA, ZAP_ST, FONT_SIZE N15_1,FONT_COLOR N15_2, '+#13+
             '            FONT_STYLE S255_1,  BARVA_FILL N15_3, BARVA_ROB N15_4,' +#13+
             '            IZPIS, KOMENTAR '+#13+
             '      from '+TableNastavitveName);
    lSQL.Open;   lsql.first;
    while not LSQL.Eof do
    begin
      lSQl1.close;      lsql1.sql.clear;
      LSQL1.SQL.Text:='SELECT * FROM '+TableNastavitveName+
                      ' WHERE SKUPINA=1 '+
                      ' AND ZAP_ST='+Lsql.FIEldbyname('ZAP_ST').AsString;
      lSQL1.Open;

      if (lSQL1.RecordCount<1) then//ni še te vrstice
      begin
        lSQL1.close;
        lSQL1.sqL.Text:='insert into '+TableNastavitveName+
                    '       (ZAP_ST,SKUPINA,KOMENTAR,IZPIS,'+
                    '         N15_1,N15_2,N15_3,N15_4,S255_1)'+
                    '   values('+
                            AnsiQuotedStr(lSQl.FieldByName('ZAP_ST').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('SKUPINA').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('KOMENTAR').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('IZPIS').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('N15_1').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('N15_2').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('N15_3').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('N15_4').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('S255_1').AsString,#39)+') ';
        lSQL1.ExecSQL;
      end
      else begin
        //èe vrstica obstaja ne spreminja
      end;

      lsqL.Next;
    end;

    lSQL1.Close;
    lSQL.Close;

    result:=2;
  except
    result:=result;
  end;

  lSQL.free;
  lSQL1.free;
*)
End;

procedure TDlgBarveTabela.FormCreate(Sender: TObject);
var x:TFDTable;
    lok:boolean;
    liOdg:INteger;
begin

    liOdg:=PretvoriBarve2Nastavitve;
    case liOdg of
      1,3:begin
          ti_Skupina:=1; Inicializiraj;//ni bilo tabele zato zaèetne nastavitve
          ti_Skupina:=2; Inicializiraj;//ni bilo tabele zato zaèetne nastavitve

        end;
      0,-1:Begin //tabela je že obstajala zato beri nastavitve
             ti_Skupina:=1;
             if not Beri_TabelaNastavitve(VseBarve.Barve)  then
               Inicializiraj;

             ti_Skupina:=2;
             if not Beri_TabelaNastavitve(VseBarve.BarveHotel) then
               Inicializiraj;
           end;
    end;//case

    grdb.RowCount:=VrsticTabela;


(*
  if liOdg<0 then //beri iz stare tabele
  try
    try
      lok:=Beri_Z_DEFINICIJE2VseBarve;
      if not LOK then
      begin
        NarediTabeloZ_DEFINICIJE;
        Inicializiraj;
        ZapisiVBazo(vseBarve);
      end;
    except
        NarediTabeloZ_DEFINICIJE;
        Inicializiraj;
        ZapisiVBazo(vseBarve);
    end;
  finally
    grdB.RowCount :=ZapisovBarv+1;
  end;
*)
end;

procedure TDlgBarveTabela.btnPonastaviClick(Sender: TObject);
begin
  Inicializiraj;
  GRDb.Repaint;
end;
(*
function TDlgBarveTabela.Beri_Z_DEFINICIJE2VseBarve: boolean;
var lSQL:TFDQuery;
    lvseBarve:TVseBarve;
    i,j:integer;
    ls,ls1:string;
begin
  lSQL:=TFDQuery.Create(self);
  result:=false;


  try
    with lSQL do
    begin
      ConnectionName:=ImeBaze;
      SQL.Clear;
      SQL.Add('select ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR from '+ImeTabeleBarve);
      SQL.Add(' order by ZAP_ST asc');
      Open;
      First;
      i:=0;
      if lSQL.RecordCount<ZapisovBarv+2 then
      begin Inicializiraj; exit; end;


      while not Eof do //prepiši v record vsebarve
      with lvseBarve do
      begin

        Barve[i].Opis:=FieldByName('IZPIS').AsString;
        Barve[i].Font:=TFont.Create;
        Barve[i].Font.Color:=FieldByName('FONT_COLOR').AsInteger;
        Barve[i].Font.Size:=FieldByName('FONT_SIZE').AsInteger;

        ls:=FieldByName('FONT_STYLE').AsString;
        IF length(ls)>0 then
          begin
            if (POS('fsBold',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsBold];
            if (POS('fsItalic',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsItalic];
            if (POS('fsUnderline',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsUnderline];
            if (POS('fsStrikeOut',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsStrikeOut];
          end;



        Barve[i].FillRectC:=FieldByName('BARVA_FILL').AsInteger;
        Barve[i].RectangleC:=FieldByName('BARVA_ROB').AsInteger;

        Next;  inc(i);
        if i> length(vseBarve.Barve)  then break;
      end;//while
    end;//with
    vseBarve:=lvseBarve;
    vseBarve.Aktivno:=lVseBarve.barve[0].RectangleC;

    result:=true;
  finally
    lSQL.Free;
  end;
end;
*)
procedure TDlgBarveTabela.PopupMenu1Popup(Sender: TObject);
begin
(*
  case grdB.Row of
    0:  begin
          PopupMenu1.Items[3].Enabled:=true;
          PopupMenu1.Items[0].Enabled:=true;
        end;

    9:  begin //zaklenjeno
          PopupMenu1.Items[0].Enabled:=false;
          PopupMenu1.Items[3].Enabled:=true;
        end;

    else begin
          PopupMenu1.Items[0].Enabled:=false;
          PopupMenu1.Items[3].Enabled:=false;
    end;
  end;
*)
end;

procedure TDlgBarveTabela.btnBeriIzBazeClick(Sender: TObject);
VAR
  LOK:boolean;
begin
  case SkupinaTabela of
    1,11:lok:=Beri_TabelaNastavitve(vseBarve.barve);
    2   :lok:=Beri_TabelaNastavitve(vseBarve.barveHotel);
  end;

//  if not Beri_Z_DEFINICIJE2VseBarve then
  if not LOK then
    MessageDlg(PrevedenTekst('Napaka pri branju podatkov iz baze! Uporabite ponastavitev!'), mtConfirmation, [mbOK], 0)
                                    else
    grdB.Repaint;
end;

function TDlgBarveTabela.Beri_TabelaNastavitve(var pBarve:array of TLastnosti): boolean;
      Procedure Prepisi;
      var
        i:Integer;
      begin
        for i:= 0 to VrsticTabela do
        begin
          case SkupinaTabela of
            1,11:VseBarve.Barve[i]:=pBarve[i];
            2   :VseBarve.BarveHotel[i]:=pBarve[i];
          end;
        end;

      end;
var lSQL:TFDQuery;
//    lvseBarve:TVseBarve;
    i,j:integer;
    ls,ls1:string;
    liZapisovBarv:Integer;
begin
  lSQL:=TFDQuery.Create(self);
  result:=false;

  case SkupinaTabela Of
    1,11:liZapisovBarv:=ZapisovBarv;
    2   :liZapisovBarv:=ZapisovBarvHotel;
  end;


  try

    begin
      LSQL.ConnectionName:=database_ime;
      LSQL.Close;
      LSQL.SQL.Clear;
//      SQL.Add('select ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR from '+ImeTabeleBarve);
      LSQL.SQL.Add('select ZAP_ST, IZPIS, N15_1 FONT_SIZE, N15_2 FONT_COLOR,'+#13+
              '       S255_1 FONT_STYLE, S255_1 FONT_NAME, N15_3 BARVA_FILL,N15_4 BARVA_ROB, KOMENTAR '+#13+
              ' from '+TableNastavitveName+#13+
              ' WHERE SKUPINA='+inttostr(SkupinaTabela)+#13+
              ' order by ZAP_ST asc');
      LSQL.Open;
      LSQL.First;
      i:=0;
      if lSQL.RecordCount<liZapisovBarv+2 then
      begin Inicializiraj; exit; end;

      with LSQL do
      while not Eof do //prepiši v record vsebarve
//      with lvseBarve do
      begin

        pBarve[i].Opis:=FieldByName('IZPIS').AsString;
        pBarve[i].Font:=TFont.Create;
        pBarve[i].Font.Color:=FieldByName('FONT_COLOR').AsInteger;
        pBarve[i].Font.Size:=FieldByName('FONT_SIZE').AsInteger;
        if length(FieldByName('FONT_NAME').asString)>0 then
          pBarve[i].Font.Name:=FieldByName('FONT_NAME').asString;


        ls:=FieldByName('FONT_STYLE').AsString;
        IF length(ls)>0 then
          begin
            if (POS('fsBold',LS)>0) then pBarve[i].Font.Style:=pBarve[i].Font.Style+[fsBold];
            if (POS('fsItalic',LS)>0) then pBarve[i].Font.Style:=pBarve[i].Font.Style+[fsItalic];
            if (POS('fsUnderline',LS)>0) then pBarve[i].Font.Style:=pBarve[i].Font.Style+[fsUnderline];
            if (POS('fsStrikeOut',LS)>0) then pBarve[i].Font.Style:=pBarve[i].Font.Style+[fsStrikeOut];
          end;



        pBarve[i].FillRectC:=FieldByName('BARVA_FILL').AsInteger;
        pBarve[i].RectangleC:=FieldByName('BARVA_ROB').AsInteger;

        Next;  inc(i);
        if i> liZapisovBarv+1 then break;
      end;//while
    end;//with
//    vseBarve:=lvseBarve;
    vseBarve.Aktivno:=pBarve[0].RectangleC;
    ti_Barv:=liZapisovBarv;
    result:=(I=liZapisovBarv+2);
  finally
    lSQL.Free;
//    Prepisi;
  end;



end;

procedure TDlgBarveTabela.ZapisiVTabeloNastavitve(pBarve: array of TLastnosti; piSkupina:Integer );
var i,j:integer;
    lSQL:TFDQuery;
    lsFontStyle:string;
    lFont:TFont;
Begin
  lSQL:=TFDQuery.create(self);
  try
    lSQL.ConnectionName:=database_ime;

    for i:=0 to high(pBarve) do//ZapisovBarv do
    with LSQL do
//    with Vsebarve do
    begin
      SQL.Clear;
      lFont:=pBarve[i].Font;
      SQL.Add('update '+TableNastavitveName+' set');
      SQL.Add(' IZPIS='''+pBarve[i].Opis+''', ');
      SQL.Add(' N15_1='''+inttostr(lFont.Size)+''', ');//FONT_SIZE
      SQL.Add(' N15_2='''+inttostr(lFont.Color)+''', ');//FONT_COLOR

      lsFontStyle:='';

      if fsBold in lFont.Style then lsFontStyle:=lsFontStyle+'fsBold,';
      if fsItalic	 in lFont.Style then lsFontStyle:=lsFontStyle+'fsItalic,';
      if fsUnderline in lFont.Style then lsFontStyle:=lsFontStyle+'fsUnderline,';
      if fsStrikeOut	 in lFont.Style then lsFontStyle:=lsFontStyle+'fsStrikeOut,';

      if length(lsFontStyle)=0 then lsFontStyle:=' ';
      SQL.Add(' S255_1='''+lsFontStyle+''', ');//FONT_STYLE
      SQL.Add(' S255_2='''+lFont.name+''', ');//FONT_NAME
      SQL.Add(' N15_3='''+inttostr(pBarve[i].FillRectC)+''', ');//BARVA_FILL
      SQL.Add(' N15_4='''+inttostr(pBarve[i].RectangleC)+'''');//BARVA_ROB
      SQL.Add(' where ZAP_ST='''+inttostr(i+1)+'''');
      SQL.Add(' and SKUPINA='+inttostr(SkupinaTabela));



      LSQL.ExecSQL;
      pBarve[i].Font:=lFont;
      if lsql.RowsAffected=0 then
      begin
        SQL.Clear;
        if lsFontStyle='' then lsFontStyle:=' ';
        SQL.Add('insert into '+TableNastavitveName+
                ' (ZAP_ST, IZPIS, N15_1, N15_2, '+
                '  S255_1,S255_2, N15_3,N15_4, '+
                '  KOMENTAR, SKUPINA)');
        SQL.Add('VALUES (' +inttostr(i+1)+','+ AnsiQuotedStr(pBarve[i].Opis,#39)+','+inttostr(pBarve[i].Font.Size)+','+inttostr(pBarve[i].Font.Color)+','+
                 AnsiQuotedStr(lsFontStyle,#39)+','+AnsiQuotedStr(pBarve[i].font.name,#39)+', '+inttostr(pBarve[i].FillRectC)+','+inttostr(pBarve[i].RectangleC)  +','+
                 AnsiQuotedStr(pBarve[i].Komentar,#39)+ ' ,'+inttostr(SkupinaTabela)+' ) ');
        ExecSQL;
      end;


    end;//for i with

    with LSQL do   //aktivna celica
    with Vsebarve do
    begin
      SQL.Clear;
      SQL.Add('update '+TableNastavitveName+' set');
      SQL.Add(' N15_4='''+inttostr(Aktivno)+'''');
      SQL.Add(' where ZAP_ST='''+inttostr(99)+'''');
      ExecSQL;
      if lsql.RowsAffected=0 then
      begin
        SQL.Clear;
        SQL.Add('insert into '+TableNastavitveName+' (ZAP_ST, IZPIS, N15_1, N15_2, S255_1, N15_3,N15_4, KOMENTAR, SKUPINA)');
//        SQL.Add('insert into '+TableNastavitveName+' (ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR)');
        SQL.Add('VALUES (' +inttostr(99)+','''+ 'Aktivna obroba'+''','+inttostr(0)+','+inttostr(0)+','+''' prazno '''+','+inttostr(0)+','+inttostr(aktivno)  +','+ '''Komentar'''+ ', '+inttostr(SkupinaTabela)+'  ) ');
        ExecSQL;
      end;
    end;

    btnShraniVBazo.Tag:=1;//ZAPIS V BAZO JE BIL
  finally
    lsql.free;
  end;


end;

procedure TdlgBarveTabela.FormShow(Sender: TObject);
begin

  case SkupinaTabela of
    1,11:if not Beri_TabelaNastavitve(vsebarve.barve) then Inicializiraj;
    2   :if not Beri_TabelaNastavitve(vsebarve.barveHotel) then Inicializiraj;
  end;

  grdB.RowCount:=VrsticTabela;

end;

procedure TdlgBarveTabela.RefreshBarve;
begin
  case SkupinaTabela of
    1,11:if not Beri_TabelaNastavitve(vsebarve.barve) then Inicializiraj;
    2   :if not Beri_TabelaNastavitve(vsebarve.barveHotel) then Inicializiraj;
  end;
end;

initialization

finalization

end.

