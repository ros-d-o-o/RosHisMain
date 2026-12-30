unit QRPageInfo;
{ :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
  :: QuickReport 6.0 for Delphi and C++Builder               ::
  ::                                                         ::
  :: QRPageInfo.PAS - page link classes                      ::
  ::                                                         ::
  :: Copyright (c) 2016 QBS Software                         ::
  :: All Rights Reserved                                     ::
  ::                                                         ::
  :: web: http://www.quickreport.co.uk                       ::
  :: 
  :: 15/08/2016 added TQRPageInfoList.Initialise             ::
  :: 14/20/2016 fixed crashes in TQRPageInfoList.Initialise  ::
  ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: }

interface
uses Windows, Classes, Controls, StdCtrls, Sysutils, Graphics, Buttons,
  Forms, ExtCtrls, Dialogs;

type

TPageItemRec = class(TObject)
  public
    controlname : string;
    controlclass : string;
    recordnumber : integer;
    left, top, width, height : double;
    textcontent : string;
    destructor Destroy;override;
end;

TQRLinkPage = class(TObject)
  private
     linkitems : TList;
  public
     pagenumber : integer;
     constructor Create;
     destructor Destroy;override;
     function getItemRec( n : integer ):  TPageItemRec;
     procedure addItemRec( nirec : TPageItemRec);
     function HitTest( px,py : integer) : TPageItemRec;
     function FindItemByControlandRecord( contname : string; recnum : integer): TPageItemRec;
end;

TQRPageInfoList = class(TObject)
  private
     pilist : TList;
  public
     constructor Create;
     destructor Destroy;override;
     function getPageRec( n : integer ):  TQRLinkPage;
     procedure addPageRec( nirec : TQRLinkPage);
     procedure Initialise;
end;

implementation

{------------------------------------------------------------------
 There is misnumbering of pageunfo objects so there is an extra
 unused one in the plist. Not causing a problem.
-------------------------------------------------------------------}

{TPageItemRec}
destructor TPageItemRec.Destroy;
begin
     inherited Destroy;
end;

{TQRLinkPage}
constructor TQRLinkPage.Create;
begin
    linkItems := TList.Create;
end;

destructor TQRLinkPage.Destroy;
var
    n : integer;
begin
    for n := 0 to linkitems.Count-1 do
            TPageItemRec(linkitems[n]).destroy;
    linkitems.Free;
    inherited Destroy
end;

function TQRLinkPage.getItemRec( n : integer ):  TPageItemRec;
begin
      result := TPageItemRec(linkitems[n]);
end;

procedure TQRLinkPage.addItemRec( nirec : TPageItemRec);
begin
      linkitems.Add(nirec);
end;

function TQRLinkPage.FindItemByControlandRecord( contname : string; recnum : integer): TPageItemRec;
var
    n : integer;
    pirec : TPageItemRec;
begin
    result := nil;
    for n := 0 to linkitems.Count - 1 do
    begin
        pirec := self.getItemRec(n);
        if (pirec.controlname=contname) and (pirec.recordnumber = recnum) then
        begin
          result := pirec;
          break;
        end;
    end;
end;

function TQRLinkPage.HitTest( px,py : integer) : TPageItemRec;
var
     n : integer;
     pirec : TPageItemRec;
begin
    result := nil;
    for n := 0 to linkitems.Count - 1 do
    begin
        pirec := self.getItemRec(n);
        if (pirec.left < px) and(pirec.top < py) and( (pirec.left+pirec.width) > px)
           and ((pirec.top+pirec.height) > py)  then
        begin
            result := pirec;
            break;
        end;
    end;
end;

{ TQRPageInfoList}
constructor TQRPageInfoList.Create;
begin
     pilist := TList.Create;
end;

destructor TQRPageInfoList.Destroy;
var
    n : integer;
begin
    for n := 0 to pilist.Count-1 do
            TQRLinkPage(pilist[n]).destroy;
     pilist.Clear;
     pilist.Free;
     //inherited Destroy;
end;

// don't free phantom extra pageinfo !
procedure TQRPageInfoList.Initialise;
var
    n : integer;
begin
    for n := 0 to pilist.Count-2 do
          if assigned(TQRLinkPage(pilist[n])) then
                      TQRLinkPage(pilist[n]).destroy;
    pilist.Clear;
end;

function TQRPageInfoList.getPageRec( n : integer ):  TQRLinkPage;
begin
      result := nil;
      if n < pilist.Count then
         result := TQRLinkPage(pilist[n]);
end;

procedure TQRPageInfoList.addPageRec( nirec : TQRLinkPage);
begin
      pilist.Add(nirec);
end;



end.
