unit ROS_Interceptor_TCategoryPanel;

interface

uses Vcl.Graphics,Vcl.ExtCtrls,Vcl.StdCtrls,System.Classes,Vcl.Controls,System.Types,
    Vcl.Forms,System.AnsiStrings,Vcl.Imaging.pngimage,Vcl.Themes,Vcl.GraphUtil;

type TCategoryType = (PodatkiRezervacije,NosilecRezervacije,CRM,Kontakt,Pogodbe,Popusti,Placila,Dolocila,Dokumenti,Dragon,Fakture,Provizije,Napotnice);

type TCategoryPanel = class(Vcl.ExtCtrls.TCategoryPanel)
protected
   CategoryHasData : boolean;
   Image_DataPresent : TGraphic;
   Image_DataNotPresent : TGraphic;
   procedure DrawHeaderBackground(ACanvas: TCanvas); override;
   procedure DrawCollapsedPanel(ACanvas: TCanvas); override;
   procedure Paint; override;
   function GetCollapsedHeight: Integer; override;
public
   var
    DefaultCaption : string;
    CategoryType : TCategoryType;
   constructor Create(AOwner: TComponent); override;
   function GetCategoryHasData() : boolean;
   procedure SetCategoryHasData(newValue : boolean);
end;

implementation

function TCategoryPanel.GetCategoryHasData() : boolean;
begin
  Result := CategoryHasData;
end;

procedure TCategoryPanel.SetCategoryHasData(newValue : boolean);
begin
  CategoryHasData := newValue;
  self.Repaint;
end;

procedure TCategoryPanel.DrawHeaderBackground(ACanvas: TCanvas);
var
LRect: TRect;
LColor: TColor;
LDetails: TThemedElementDetails;
LStyle: TCustomStyleServices;

  procedure DrawGradientHeader;
    var
    LBaseColor, LGradientColor: TColor;
  begin
    LBaseColor := PanelGroup.GradientBaseColor;
    LGradientColor := PanelGroup.GradientColor;
    if LStyle.Enabled then
    begin
      LDetails := LStyle.GetElementDetails(tcpGradientHeader);
      if LStyle.GetElementColor(LDetails, ecGradientColor1, LColor) and (LColor <> clNone) then
        LBaseColor := LColor;
      if LStyle.GetElementColor(LDetails, ecGradientColor2, LColor) and (LColor <> clNone) then
        LGradientColor := LColor;
    end;
    GradientFillCanvas(ACanvas, LBaseColor, LGradientColor, LRect,PanelGroup.GradientDirection);

    //LRect := ClientRect;
    if(CategoryHasData)
    then ACanvas.StretchDraw(LRect, Image_DataPresent)
    else ACanvas.StretchDraw(LRect, Image_DataNotPresent);
  end;

begin
  //inherited;
  LRect := ClientRect;
  LRect.Bottom := self.HeaderHeight;
  LStyle := StyleServices;

  case PanelGroup.HeaderStyle of
    hsGradient:
      DrawGradientHeader;
    hsThemed:
      if LStyle.Enabled then
      begin
        LDetails := LStyle.GetElementDetails(tcpBackground);
        if LStyle.GetElementColor(LDetails, ecFillColor, LColor) and (LColor <> clNone) then
          ACanvas.Brush.Color := LColor
        else
          ACanvas.Brush.Color := Color;
        ACanvas.FillRect(LRect);
        if not LStyle.DrawElement(ACanvas.Handle,
               LStyle.GetElementDetails(tcpThemedHeader), LRect) then
          DrawGradientHeader;
      end
      else
        DrawGradientHeader;
    hsImage:
      if PanelGroup.HeaderImage.Graphic <> nil then
        ACanvas.StretchDraw(LRect, PanelGroup.HeaderImage.Graphic)
      else
        DrawGradientHeader;
  end;
{
  LRect := ClientRect;
  if(CategoryHasData)
  then ACanvas.StretchDraw(LRect, Image_DataPresent)
  else ACanvas.StretchDraw(LRect, Image_DataNotPresent);
}
end;

procedure TCategoryPanel.Paint;
begin
  //
end;

procedure TCategoryPanel.DrawCollapsedPanel(ACanvas: TCanvas);
begin
  //noèemo da riše vmes dividere. tako da more ostat prazno, overridana funkcija. Glej v ExtCtrls za osnovo. (TCategoryPanel)
end;

function TCategoryPanel.GetCollapsedHeight;
begin
  Result := HeaderHeight; //odstranimo extra višino ki je fiksno navedena v oèetu.
end;

constructor TCategoryPanel.Create(AOwner: TComponent);
var curImage_NP,curImage_P : TPNGImage;
var curStream : TMemoryStream;
begin
 inherited;
 CategoryHasData := false;
 curStream := TMemoryStream.Create;
 curImage_NP := TPNGImage.Create;
 curImage_P := TPNGImage.Create;

 curImage_P.LoadFromResourceName(HInstance, 'ROS_GREEN');
 Image_DataPresent := curImage_P;

 curImage_NP.LoadFromResourceName(HInstance, 'ROS_RED');
 Image_DataNotPresent := curImage_NP;
end;

end.
