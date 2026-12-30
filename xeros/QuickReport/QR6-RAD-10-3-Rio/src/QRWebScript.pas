unit QRWebScript;

interface
uses windows, classes, controls, stdctrls,sysutils, graphics, buttons, dialogs,
     forms, extctrls, qrwebfilt, printers, db, ComCtrls, qrexport, qrwebcontrols,
     QRPrntr, Quickrpt, QR6Const, qrctrls, grimgctrl, jpeg{$ifndef DXE}, system.UITypes{$endif};

  var
  pageExtFuncDone : boolean;
  procedure writeButtonActionCode( GControl : TQRPrintable; javalist:TStringlist; pgID : string);
  procedure MakeFinderScripts( wf : TQRWebFinder; jlist : TStringlist);
  procedure MakeHorizSplitterScript( hs : TQRWebSplitter; jlist : TStringlist; tmpband : TQRCustomBand);
  function getTextHeightInt( afont : TFont) : integer;
  procedure writeMenuButtonCode( GControl : TQRWebLabel; jlist:TStringlist; pgID : string; tmpband : TQRCustomband; loadlist : TStringlist);
  function pointsToPix( pp : integer) : integer;
  function ColTrans( ct : TColor ) : string;
  //function makeFlashColor( bg : TColor): TColor;
  procedure writeWebDataCode( GControl : TQRWebLabel; jlist:TStringlist; pgID : string);
  procedure writeWebTabsCode( wtab : TQRWebTabs; jlist, loadlist : TStringlist; tmpband : TQRCustomBand);
  procedure writeDroplistCode( wlab : TQRWebLabel; jlist :TStringlist);
  procedure MakeVerticalDragSplitter( hs : TQRWebSplitter; jlist : TStringlist; tmpband : TQRCustomBand);
  procedure WriteIndexCode( windx : TQRWebIndex; jlist, loadlist : TStringlist);
  procedure WritePageExtractorCode( pext : TControl;javalist :TStringlist);

implementation

function ColTrans( ct : TColor ) : string;
var
   RGBColour: longint;
begin
   RGBColour := ColorToRGB(ct);
   result := Format('#%2.2x%2.2x%2.2x',[GetRValue(RGBColour),GetGValue(RGBColour),GetBValue(RGBColour)]);
end;

function makeFlashColorx( bg : TColor): TColor;
var
  r,g,b : byte;
begin
    R := ($000000FF and bg);
    G := ($0000FF00 and bg) Shr 8;
    B := ($00FF0000 and bg) Shr 16;
   if(r>0) then r := r + trunc((255-r)/2);
   if(g>0) then g := g + trunc((255-g)/2);
   if(b>0) then b := b + trunc((255-b)/2);
   result := RGB(R,g,b);
end;

function pointsToPix( pp : integer) : integer;
begin
    result := round( pp*2.0/3.0);
end;

function getTextHeightInt( afont : TFont) : integer;
var
   mb : TBitmap;
begin
    mb := TBitmap.Create;
    mb.Width := 100;
    mb.Height := 100;
    mb.Canvas.Font.Assign(afont);
    result := mb.Canvas.TextHeight('TQ');
    mb.Free;
end;

procedure WritePageExtractorCode( pext : TControl;javalist :TStringlist);
var
    pscon : TQRWebPageExtractor;
begin
    pscon := TQRWebPageExtractor(pext);
    if not pageExtFuncDone then
    begin
    javalist.add('function extractPage(plabel, pinput, srcframe, targframe)');
    javalist.add('{');
    javalist.add('  if(Target_num_pages==0) {Target_Control=srcframe;getDivContents(); }');
    javalist.add('  if(Target_num_pages==0) {setStatus(plabel,"No pages loaded"); return;}');
    javalist.add('  var pagestr = document.getElementById(pinput).value;');
    javalist.add('  CurrentPage = parseInt(pagestr);');
    javalist.add('  if(isNaN(CurrentPage)){setInputValue(pinput,"1");pagestr="1";CurrentPage=1;};');
    javalist.add('  if(CurrentPage<1) {CurrentPage=1;setInputValue(pinput,"1");};');
    javalist.add('  if(CurrentPage>Target_num_pages) {CurrentPage=Target_num_pages;setInputValue(pinput,Target_num_pages.toString());};');
    javalist.add('  var pagetop = numericStyleVal(plist[CurrentPage-1].style.top.toString());');
    javalist.add('  var pagebot = numericStyleVal(plist[CurrentPage].style.top.toString());');
    javalist.add('  var rf = document.getElementById(srcframe);');
    javalist.add('  var tf = document.getElementById(targframe);');
    javalist.add('  if( ! tf || ! rf) return false;');
    javalist.add('  tf.innerHTML="";');
    javalist.add('  var alld = rf.getElementsByTagName("DIV");');
    javalist.add('  var ctop = 0;');
    javalist.add('  var nelem;');
    javalist.add('  for( var n = 0;n<alld.length;++n)');
    javalist.add('  {');
    javalist.add('    ctop=numericStyleVal(alld[n].style.top.toString());');
    javalist.add('    if( ctop>=pagetop && ctop<pagebot)');
    javalist.add('    {');
    javalist.add('       ctop=ctop-pagetop;');
    javalist.add('       nelem=alld[n].cloneNode(true);');
    javalist.add('       nelem.style.top=ctop.toString()+"px";');
    javalist.add('       tf.appendChild(nelem);');
    javalist.add('    }');
    javalist.add('');
    javalist.add('  }');
    javalist.add('');
    javalist.add('  setStatus(plabel,"Page "+CurrentPage.toString());');
    javalist.add('}');
    pageExtFuncDone := true;
    end;
    // button code
    javalist.add('function '+pscon.SelectButton+'Click()');
    javalist.add('{');
    javalist.add('   extractPage("'+pscon.PageLabel+'", "'+pscon.PageInput+'", "'+pscon.ContentFrame+'", "'+pscon.DisplayFrame+'");');
    javalist.add('}');

end;

procedure WriteIndexCode( windx : TQRWebIndex; jlist, loadlist : TStringlist);
var
     lstr : string;
begin
          jlist.Add('function '+windx.IndexButton+'Click(){makeIndex("'+windx.ContentFrame+'", "'+windx.IndexFrame+'", "'+windx.IndexControl+'", false);}');
          lstr := 'document.getElementById("'+windx.IndexFrame+'").addEventListener("click", '+windx.IndexFrame+'Click);';
          if loadlist.IndexOf(lstr) = -1 then
          begin
            loadlist.Add(lstr);
            jlist.Add('function '+windx.IndexFrame+'Click(e)');
            jlist.Add('{');
            jlist.Add('    if (!e) {var e = window.event;}');
            jlist.Add('    var indf = document.getElementById("'+windx.IndexFrame+'");');
            jlist.Add('    indexElems=indf.getElementsByTagName("DIV");');
            jlist.Add('    var parentop = numericStyleVal(indf.style.top.toString());');
            jlist.Add('    var yPos = e.clientY-parentop+indf.scrollTop;');

            jlist.Add('    var hitnode=getHits(indf, yPos);');
            jlist.Add('    var sind = selIndex;');
            jlist.Add('    var hitname = sindNames[sind];');
            jlist.Add('    var iord = indNames.indexOf(hitname);');
            jlist.Add('    document.getElementById("'+windx.ContentFrame+'").scrollTop=(numericStyleVal(indYs[iord].toString()))-25;');
            jlist.Add('    hitnode.style.backgroundColor="#F0C0C0";');
            jlist.Add('    if(selIndexobj) selIndexobj.style.backgroundColor="transparent";');
            jlist.Add('    selIndexobj=hitnode;');
            jlist.Add('    return 0;');
            jlist.Add('}');
          end;
          jlist.Add('   ');
{$ifdef OINX}
          lstr := 'document.getElementById("'+windx.ContentFrame+'").addEventListener("scroll", '+windx.ContentFrame+'Scroll);';
          if loadlist.IndexOf(lstr) = -1 then
                     loadlist.Add(lstr);
          jlist.Add('var indexElems=[];');
          jlist.Add('var selIndex=0;');
          jlist.Add('var selIndexobj=0;');
          jlist.Add('function getHits( tnode, yval)');
          jlist.Add('{');
          jlist.Add('  var nc=indexElems.length;');
          jlist.Add('  var etop=0;');
          jlist.Add('  for( var i=0;i<nc;++i)');
          jlist.Add('  {');
          jlist.Add('         etop=indexElems[i].offsetTop;');
          jlist.Add('         if(! etop) continue;');
          jlist.Add('         if( etop>yval){selIndex=i-1;return indexElems[i-1];}');
          jlist.Add('  }');
          jlist.Add('  selIndex=nc-1;');
          jlist.Add('  return indexElems[nc-1];');
          jlist.Add('}');

          jlist.Add('function '+windx.ContentFrame+'Scroll(event)');
          jlist.Add('{');

          jlist.Add('  var rf=document.getElementById("'+windx.ContentFrame+'");');
          jlist.Add('  var indf=document.getElementById("'+windx.IndexFrame+'");');
          jlist.Add('  var rfht=numericStyleVal(rf.style.height);');
          jlist.Add('  var rftop=numericStyleVal(rf.style.top.toString());');
          jlist.Add('  var st=rf.scrollTop;');
          jlist.Add('  var cp=-1;');
          jlist.Add('  var cy=0;');
          jlist.Add('  for(var k=0;k<indYs.length;++k)');
          jlist.Add('  {');
          jlist.Add('    cy=numericStyleVal(indYs[k].toString())-st;');
          jlist.Add('    if(cy>0 && cy<(rfht/2)){cp=k;break;}');
          jlist.Add('  }');
          jlist.Add('  if(cp==-1) return 0;');

          jlist.Add('  if(selIndexobj){selIndexobj.style.backgroundColor="transparent";}');
          jlist.Add('  selIndexobj=indexElems[cp];');
          jlist.Add('  selIndexobj.style.backgroundColor="#F0C0C0";');
          jlist.Add('}');
{$endif}

end;


procedure writeDroplistCode( wlab : TQRWebLabel; jlist : TStringlist);
var
  ddlist : TQRWebDroplist;
  n : integer;
begin
     ddlist := TQRWebDroplist(wlab);
     jlist.Add('function '+wlab.name+'Click(){');
     jlist.Add('  '+wlab.name+'Reset("visible");');
     jlist.Add('}');

     jlist.Add('var seltxt="";');
     jlist.Add('function '+wlab.name+'ItemClick(inum){');
     jlist.Add('  var sit= document.getElementById("'+wlab.Name+'i'+'"+inum);');
     jlist.Add('  if(sit){seltxt=getContText(sit);}');
     jlist.Add('  setText("'+wlab.Name+'", seltxt);');
     jlist.Add('  '+wlab.name+'Reset("hidden");');
     jlist.Add('}');

     jlist.Add('function '+wlab.name+'Reset(vval){');
     jlist.Add('    if( vval!="hidden" && vval != "visible") vval="hidden";');
     for n := 0 to ddlist.Items.Count-1 do
     begin
       jlist.Add('  it = document.getElementById("'+wlab.Name+'i'+inttostr(n)+'");');
       jlist.Add('  if( it){it.style.visibility=vval;}');
     end;
     jlist.Add('}');

     jlist.Add('function '+wlab.name+'mousemove(event){');
     jlist.Add('  event=event || window.event; event.stopPropagation();}');

     jlist.Add('function '+wlab.name+'ItemMouseEnter(n){ document.getElementById("'+wlab.name+'i"+n.toString()).style.backgroundColor="'
                          +coltrans(TQRWebDroplist(wlab).ContentFlashColor)+'";');
     //if trim(wlab.Hint) <> '' then
     //                  jlist.Add(' showHint("'+wlab.name+'","'+wlab.Hint+'");');

     jlist.Add('}');


     jlist.Add('function '+wlab.name+'ItemMouseLeave(n){document.getElementById("'+wlab.name+'i"+n.toString()).style.backgroundColor="'
                          +coltrans(wlab.Color)+'";}');
end;

procedure writeWebTabsCode( wtab : TQRWebTabs; jlist, loadlist :TStringlist; tmpband : TQRCustomBand);
var
    bits, upimgs, overimgs : TStringlist;
    n, k : integer;
    usesImages : boolean;
begin
   bits := TStringlist.Create;
   upimgs := TStringlist.Create;
   overimgs := TStringlist.Create;
   try
      if pos(',',trim(wtab.TabButtons)) > 0 then
          splitstring(trim(wtab.TabButtons), ',', bits)
      else
          splitstring(trim(wtab.TabButtons), ' ', bits);

      if bits.count=0 then exit; // no buttons !

      usesImages := false;
      for k := 0 to bits.Count-1 do
      begin
         for n := 0 to tmpband.Controlcount-1 do
         begin
            if tmpband.Controls[n].Name=bits[k] then
            begin
                usesImages := (trim(TQRWebButton(tmpband.Controls[n]).URLUpImage) <> '')  and (trim(TQRWebButton(tmpband.Controls[n]).URLOverImage) <> '');
                if not usesImages then break;
                upimgs.add(trim(TQRWebButton(tmpband.Controls[n]).URLUpImage));
                overimgs.add(trim(TQRWebButton(tmpband.Controls[n]).URLOverImage));
            end;
         end;
         if not usesImages then break;
      end;

      jlist.Add('var tb;');
      jlist.Add('function '+wtab.name+'ResetTabs(){');
      for n := 0 to bits.Count-1 do
      begin
         jlist.Add('   tb=document.getElementById("'+bits[n]+'");');
         jlist.Add('   if(tb){ tb.onmouseenter='+bits[n]+'MouseEnter; tb.onmouseleave='+bits[n]+'MouseLeave;');
         if not usesImages then
             jlist.Add('       tb.style.backgroundColor='+bits[n]+'BC; tb.style.color="'+coltrans(wtab.font.color)+'";}')
         else
             jlist.Add('       tb.style.background="url( '+upimgs[n]+')";tb.style.color="'+coltrans(wtab.font.color)+'";}');
      end;
      jlist.Add('}');
      jlist.Add('function DoNil(){};');

      for n := 0 to bits.Count-1 do
      begin
           loadlist.Add('document.getElementById("'+bits[n]+'").onclick='+bits[n]+'TClick;');
           jlist.Add('function '+bits[n]+'TClick(){');
           jlist.Add('   ' + wtab.name+'ResetTabs();');
           jlist.Add('   ' + bits[n]+'Click();');
           jlist.Add('   tb=document.getElementById("'+bits[n]+'");');
           jlist.Add('   if(tb){');
           if not usesImages then
                jlist.Add('     tb.style.backgroundColor="'+wtab.SelectedColor+'";')
           else
                jlist.Add('     tb.style.background="url( '+overimgs[n]+')";');
           jlist.Add('     tb.style.color="'+wtab.SelectedFontColor+'";');
           jlist.Add('     tb.onmouseenter=DoNil;');
           jlist.Add('     tb.onmouseleave=DoNil;');
           jlist.Add('   }');
           jlist.Add('}');
      end;
      if  (wtab.InitialTab>=0) and (bits.Count>wtab.InitialTab) then
          loadlist.Add('   '+bits[wtab.InitialTab]+'TClick();');
  finally
      bits.Free;
      upimgs.Free;
      overimgs.Free;
   end;
end;

procedure writeWebDataCode( GControl : TQRWebLabel; jlist:TStringlist; pgID : string);
var
    wdata : TQRWebData;
begin
      wdata := TQRWebData( GControl);
      jlist.Add('var daynames=new Array("Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday")');
      jlist.Add('var monthnames=new Array("January","February","March","April","May","June","July","August","September","October","November","December")');
      jlist.Add('function '+wdata.Name+'setData()');
      jlist.Add('{');
      jlist.Add('     var currentdate = new Date();');
      if wdata.DataType=TQRWebDataType.wShortDate then
      begin
         jlist.Add('     var datetime = currentdate.getDate() + "/"');
         jlist.Add('                  + (currentdate.getMonth()+1)  + "/"');
         jlist.Add('                  + currentdate.getFullYear(); ');
      end
      else if wdata.DataType=TQRWebDataType.wLongDate then
      begin
         jlist.Add('     var datetime = daynames[currentdate.getDay()]+" "+currentdate.getDate() + " "');
         jlist.Add('                  + monthnames[currentdate.getMonth()]  + " "');
         jlist.Add('                  + currentdate.getFullYear(); ');
      end
      else if wdata.DataType=TQRWebDataType.wFullDateTime then
      begin
         jlist.Add('     var datetime = daynames[currentdate.getDay()]+" "+currentdate.getDate() + " "');
         jlist.Add('                  + monthnames[currentdate.getMonth()]  + " "');
         jlist.Add('                  + currentdate.getFullYear()+ " " + currentdate.getHours() + ":"+ currentdate.getMinutes(); ');
      end
      else if wdata.DataType=TQRWebDataType.wTimehhmm then
      begin
         jlist.Add('     var datetime = currentdate.getHours() + ":"+ currentdate.getMinutes();');
      end
      else if wdata.DataType=TQRWebDataType.wTimehhmmss then
      begin
         jlist.Add('     var datetime = currentdate.getHours() + ":"+ currentdate.getMinutes()+ ":"+ currentdate.getSeconds();');
      end
      else
      begin
         jlist.Add('                  + currentdate.getHours() + ":"');
         jlist.Add('                  + currentdate.getMinutes() ');
         jlist.Add('                  ;');
      end;
      jlist.Add('    setText("'+wdata.Name+'", datetime)');
      jlist.Add('}');

end;

procedure writeMenuButtonCode( GControl : TQRWebLabel; jlist:TStringlist; pgID : string; tmpband : TQRCustomband; loadlist : TStringlist);
var
   mmid, mmstatuslabel, mmstatusmess, opts : string;
   n, k : integer;
   inpbits : TStringlist;
   subms : TStringlist;
   mm : TQRWebMenu;
   mmColor : TColor;
   sibs : string;
begin
      mmid := GControl.Name;
      if (GControl is TQRWebMenuOption) then
      begin
            // done by button methods
            exit;
      end;
      mm := TQRWebMenu(GControl);
      mmstatuslabel := mm.WebStatusLabel;
      mmstatusmess := mm.WebStatusMessage;
      opts := mm.MenuOptions; // includes submenus
      mmcolor := mm.Color;
     // get my sibling list
      if mm.MenuMode=TQRWebMenumode.subMenu then
        for k := 0 to tmpBand.ControlCount-1 do
        begin
          if (tmpBand.Controls[k].name = mm.ParentMenu) then
          begin
               sibs := TQRWebMenu(tmpBand.Controls[k]).SubMenus;
          end;
        end;

      jlist.Add('var '+mmid+'Closed = true;');
      jlist.Add('var '+mmid+'Expanded = 0;');
      jlist.Add('var '+mmid+'Subs = [];');
      jlist.Add('var '+mmid+'Submnus = [];');

      jlist.Add('function '+mmid+'Click()');
      jlist.Add('{');

      jlist.Add('  if( !'+mmid+'Closed){'+mmid+'Close();return 0;}');
      jlist.Add('  var sub;');
      jlist.Add('  var mm=document.getElementById("'+mmid+'");');
      jlist.Add('  var mt=numericStyleVal(mm.style.top.toString());');
      jlist.Add('  var mh=numericStyleVal(mm.style.height.toString());');
      jlist.Add('  var ml=numericStyleVal(mm.style.left.toString());');
      jlist.Add('  var mw=numericStyleVal(mm.style.width.toString());');
      if mm.MenuMode=TQRWebMenumode.mainMenu  then
          jlist.Add('  var ch=mt+mh+1;')
      else
          jlist.Add('  var ch=mt;');

      subms := TStringlist.Create;
      splitString(sibs,',', subms);

      inpbits := TStringlist.Create;
      if pos(',', opts)>0 then
          splitString(opts,',', inpbits)
      else
          splitString(opts,' ', inpbits);
      jlist.Add('  '+mmid+'Subs.length=0;');
      jlist.Add('  '+mmid+'Submnus.length=0;');
      if mm.MenuMode=TQRWebMenumode.mainMenu  then
      begin
        for n := 0 to inpbits.Count-1 do
        begin
           jlist.Add('  sub=document.getElementById("'+inpbits[n]+'");');
           jlist.Add('  sub.style.top=ch.toString()+"px";');
           jlist.Add('  ch += numericStyleVal(sub.style.height.toString())+'+inttostr(mm.BorderPixelWidth)+';');
           jlist.Add('  sub.style.left=ml.toString()+"px";');
           jlist.Add('  sub.style.visibility="visible";');
           jlist.Add('  '+mmid+'Subs.push(sub);');
           if pos(inpbits[n],mm.SubMenus) > 0 then
           jlist.Add('  '+mmid+'Submnus.push("'+inpbits[n]+'");');
        end;
      end
      else
      begin
        // before opening a submenu, all its siblings must be closed. Siblings are in parentmenu.submenus list
        for n := 0 to subms.Count-1 do
         if subms[n]<>mmid then
                jlist.Add('  '+subms[n]+'Close();');

        for n := 0 to inpbits.Count-1 do
        begin
           jlist.Add('  sub=document.getElementById("'+inpbits[n]+'");');
           jlist.Add('  sub.style.top=ch.toString()+"px";');
           jlist.Add('  ch += numericStyleVal(sub.style.height.toString())+'+inttostr(mm.BorderPixelWidth)+';');
           jlist.Add('  sub.style.left=(ml+mw+'+inttostr(mm.BorderPixelWidth)+').toString()+"px";');
           jlist.Add('  sub.style.visibility="visible";');
           jlist.Add('  '+mmid+'Subs.push("'+inpbits[n]+'");');
           if pos(inpbits[n],mm.SubMenus) > 0 then
           jlist.Add('  '+mmid+'Submnus.push("'+inpbits[n]+'");');
        end;
      end;
      jlist.Add(mmid+'Closed = false;');
      jlist.Add('}');
      // mouseEnter
      jlist.Add('var '+mmid+'BC="'+coltrans(mmColor)+'";');
      jlist.Add('var '+mmid+'FC="'+coltrans(mm.FlashColor)+'";');
      jlist.Add('function ' +mmid+'MouseEnter(){');
      jlist.Add('  document.getElementById("' +mmid+'").style.backgroundColor=' +mmid+'FC;');
      if trim(mmStatusLabel)<>''  then
                  jlist.Add('  setStatus("'+mmStatusLabel+'","'+mmStatusMess+'");');
      if trim(mm.Hint)<>''  then
                  jlist.Add('  showHint("'+mm.name+'","'+mm.Hint+'");');

      jlist.Add('}');
      // mouseLeave
      jlist.Add('function ' +mmid+'MouseLeave(){');
      jlist.Add('  document.getElementById("'+mmid+'").style.backgroundColor=' +mmid+'BC;');
      if trim(mmStatusLabel)<>''  then
              jlist.Add('  setStatus("'+mmStatusLabel+'"," ");');
      if trim(mm.Hint)<>''  then
                  jlist.Add('  hideHint();');
      jlist.Add('}');
      jlist.Add('function ' +mmid+'Close(){');
      jlist.Add('  var sub;');

      for n := 0 to inpbits.Count-1 do
      begin
           jlist.Add('  sub=document.getElementById("'+inpbits[n]+'");');
           jlist.Add('  sub.style.visibility="hidden";');
           if pos(inpbits[n],mm.SubMenus) > 0 then
               jlist.Add('  '+inpbits[n]+'Close();');
      end;
      jlist.Add(mmid+'Closed = true;');
      jlist.Add('}');

      jlist.Add('function ' +mmid+'CloseParent(){');
      if mm.MenuMode=TQRWebMenumode.subMenu then
              jlist.Add('   '+mm.ParentMenu+'CloseParent();')
      else if mm.MenuMode=TQRWebMenumode.mainMenu then
              jlist.Add('   '+mmid+'Close();');
      jlist.Add('}');

      inpbits.free;
      subms.Free;
end;

procedure MakeVerticalDragSplitter( hs : TQRWebSplitter; jlist : TStringlist; tmpband : TQRCustomBand);
var
  k, tmp2, docHeight, splitmin, splitmax, dyl, dyu, cgap : integer;
  uppercs, lowercs : TStringlist;
begin
      // get all left and right frames and splitters
      uppercs := TStringlist.Create;
      lowercs := TStringlist.Create;
      docHeight := tmpband.height-tmpband.top;
      splitmin := 0;
      splitmax := docHeight;
      for k := 0 to tmpBand.ControlCount-1 do
      begin
        if (tmpBand.Controls[k].ClassName = 'TQRReportFrame') or (tmpBand.Controls[k].ClassName='TQRWebSplitter') then
        begin
             tmp2 := 20;
             if tmpBand.Controls[k].ClassName = 'TQRReportFrame' then
                  tmp2 := TQRReportFrame(tmpBand.Controls[k]).MinimumHeight;

             if ( ((tmpBand.Controls[k].left) > hs.left) ) and ((tmpBand.Controls[k].left+tmpBand.Controls[k].width) < (hs.left+hs.Width) ) then
             begin
                 dyu := hs.top - (tmpBand.Controls[k].top + tmpBand.Controls[k].height);
                 dyl := tmpBand.Controls[k].top - (hs.top+hs.Height);
                 if (dyu>0) and (dyu<15) then
                 begin
                     uppercs.Add(tmpBand.Controls[k].name);
                     if (tmp2+TQRReportFrame(tmpBand.Controls[k]).top)> splitmin then splitmin := tmp2+TQRReportFrame(tmpBand.Controls[k]).top;
                 end
                 else if (dyl>0) and (dyl<15) then
                 begin
                     lowercs.Add(tmpBand.Controls[k].name);
                     cgap := docHeight-(TQRReportFrame(tmpBand.Controls[k]).top+TQRReportFrame(tmpBand.Controls[k]).height);
                     if (docHeight-tmp2-cgap)< splitmax then splitmax := docHeight-tmp2-cgap;
                 end;
             end;
        end;
      end;
      if splitmin < hs.PositionMin then splitmin := hs.PositionMin;
      if hs.PositionMax > 0 then
        if splitmax > hs.PositionMax then splitmax := hs.PositionMax;
      if splitmin<100 then splitmin := 100;
      jlist.Add('var '+hs.name+'selected=null, '+hs.name+'x_pos=0, '+hs.name+'y_pos=0,'+hs.name+'x_elem=0, '+hs.name+'y_elem=0, '+hs.name+'origy=0, '+hs.name+'BC=0, '+hs.name+'moff=0;');
      jlist.Add('function '+hs.name+'startDrag(elem)');
      jlist.Add('{');
      jlist.Add('    '+hs.name+'selected = elem;');
      jlist.Add('    '+hs.name+'x_elem = '+hs.name+'x_pos - '+hs.name+'selected.offsetLeft;');
      jlist.Add('    '+hs.name+'y_elem = '+hs.name+'y_pos - '+hs.name+'selected.offsetTop;');
      jlist.Add('    '+hs.name+'origy=numericStyleVal(elem.style.top.toString());');
      jlist.Add('}');
      jlist.Add('');
      jlist.Add('function pauseEvent(e){');
      jlist.Add('    if(e.stopPropagation) e.stopPropagation();');
      jlist.Add('    if(e.preventDefault) e.preventDefault();');
      jlist.Add('    e.cancelBubble=true;');
      jlist.Add('    e.returnValue=false;');
      jlist.Add('    return false;');
      jlist.Add('}');
      jlist.Add('');
      jlist.Add('var '+hs.name+'mdone=0;');
      jlist.Add('function '+hs.name+'docmousemove(e)');
      jlist.Add('{');
      jlist.Add('    if(!e) e=window.event;');
      jlist.Add('    '+hs.name+'x_pos = document.all ? window.event.clientX : e.pageX;');
      jlist.Add('    '+hs.name+'y_pos = document.all ? window.event.clientY : e.pageY;');

      jlist.Add('    if ('+hs.name+'selected !== null)');
      jlist.Add('    {');

      //jlist.Add('        '+hs.name+'y_pos += '+hs.name+'moff;');
      jlist.Add('        if (('+hs.name+'y_pos+'+hs.name+'moff)<='+inttostr(splitmin)+')');
      jlist.Add('        { '+hs.name+'y_pos='+inttostr(splitmin+2)+'; '+hs.name+'mdone=1; }');
      jlist.Add('        if (('+hs.name+'y_pos-'+inttostr(hs.height)+'+'+hs.name+'moff)>='+inttostr(splitmax)+')');
      jlist.Add('        { '+hs.name+'y_pos='+inttostr(splitmax-2)+'; '+hs.name+'mdone=1; }');

      jlist.Add('        '+hs.name+'selected.style.top = ('+hs.name+'y_pos - '+hs.name+'y_elem) + "px";');
      jlist.Add('        var '+hs.name+'dy=('+hs.name+'y_pos - '+hs.name+'y_elem)-'+hs.name+'origy;');
      jlist.Add('');
      jlist.Add('        pauseEvent(e);');
      jlist.Add('        var ff, ow;');
      // repeat for leftcs
      for k := 0 to uppercs.count-1 do
      begin
        jlist.Add('        ff=document.getElementById("'+uppercs[k]+'");// upper frame');
        jlist.Add('        ow=numericStyleVal(ff.style.height.toString());');
        jlist.Add('        ow += '+hs.name+'dy;');
        jlist.Add('        ff.style.height=ow.toString()+"px";');
        jlist.Add('');
      end;
      // repeat for lowercs
      for k := 0 to lowercs.count-1 do
      begin
        jlist.Add('        ff=document.getElementById("'+lowercs[k]+'");// lower frame');
        jlist.Add('        ow=numericStyleVal(ff.style.height.toString());');
        jlist.Add('        ow -= '+hs.name+'dy;');
        jlist.Add('        ff.style.height=ow.toString()+"px";');
        jlist.Add('        ow=numericStyleVal(ff.style.top.toString());');
        jlist.Add('        ow += '+hs.name+'dy;');
        jlist.Add('        ff.style.top=ow.toString()+"px";');
      end;
      jlist.Add('        '+hs.name+'origy=('+hs.name+'y_pos - '+hs.name+'y_elem);');
      jlist.Add('        if('+hs.name+'mdone)'+hs.name+'mouseup(0);');
      jlist.Add('      }');
      jlist.Add(' }');
      jlist.Add('');

      jlist.Add('function '+hs.name+'mouseup(e)');
      jlist.Add('{');
      jlist.Add('    '+hs.name+'selected = null;');
      jlist.Add('    '+hs.name+'mdone=0;');
      jlist.Add('    document.getElementById("'+hs.name+'").style.borderColor='+hs.name+'BC;');
      jlist.Add('    window.getSelection().removeAllRanges();');
      jlist.Add('    return 0;');
      jlist.Add('}');

      jlist.Add('function '+hs.name+'mousedown(e)');
      jlist.Add('{');
      jlist.Add('    e=e || window.event;');
      jlist.Add('    '+hs.name+'moff=e.clientY-numericStyleVal(document.getElementById("'+hs.name+'").style.top.toString());');
      jlist.Add('    '+hs.name+'BC=document.getElementById("'+hs.name+'").style.borderColor;');
      jlist.Add('    document.getElementById("'+hs.name+'").style.borderColor="red";');
      jlist.Add('    '+hs.name+'startDrag(document.getElementById("'+hs.name+'"));');
      jlist.Add('    return false;');
      jlist.Add('}');
      uppercs.Free;
      lowercs.Free;
end;

procedure MakeHorizSplitterScript( hs : TQRWebSplitter; jlist : TStringlist; tmpband : TQRCustomBand);
var
  k, tmp1, docwidth, splitmin, splitmax, dxl, dxr, cgap : integer;
  leftcs, rightcs : TStringlist;
begin
    if hs.ActionMode <> TQRWebSplitterAction.drag then
    begin
      jlist.Add('var '+hs.name+'Closed = 0;');
      jlist.Add('var '+hs.name+'_oleft;');
      jlist.Add('var '+hs.name+'Hidden = [];');
      jlist.Add('var '+hs.name+'Moved = [];');
      jlist.Add('function '+hs.name+'Click()');
      jlist.Add('{');
      jlist.Add('     if('+hs.name+'Closed==1) { '+hs.name+'Reset(); return;}');
      //jlist.Add('     var all = document.getElementsByClassName("qrcontrol");');
      jlist.Add('     var all = document.body.childNodes;');
      jlist.Add('     var splitter = document.getElementById("'+hs.name+'");');
      jlist.Add('     var splitleft = numericStyleVal(splitter.style.left.toString());');
      jlist.Add('     var splittop = numericStyleVal(splitter.style.top.toString());');
      jlist.Add('     var '+hs.name+'ht = numericStyleVal(splitter.style.height.toString());');
      jlist.Add('     var splitbot = splittop + '+hs.name+'ht;');
      jlist.Add('');
      jlist.Add('     var cleft=0;');
      jlist.Add('     var ctop=0;');
      jlist.Add('     var newleft = 0;');
      jlist.Add('     var bleft=0;');
      jlist.Add('     var bwidth=0;');

      jlist.Add('     var cwidth=0;');
      jlist.Add('     var newwidth = 0;');


      jlist.Add('     '+hs.name+'_oleft = splitleft-bleft-bwidth;');
      jlist.Add('     for (var i=0, max=all.length; i < max; i++)');
      jlist.Add('     {');

      jlist.Add('       if(all[i].className!="qrcontrol") {continue;}');

      jlist.Add('       cleft = numericStyleVal(all[i].style.left.toString()) ;');
      jlist.Add('       cwidth = numericStyleVal(all[i].style.width.toString()) ;');
      jlist.Add('       ctop =  numericStyleVal(all[i].style.top.toString()) ;');
      jlist.Add('       var cname = all[i].getAttribute("data-cont");');
      jlist.Add('');
      jlist.Add('       if(cleft<splitleft && cleft>=(bleft+bwidth) && ctop>=splittop  && ctop<=splitbot)');
      jlist.Add('       {');
      jlist.Add('          if(all[i].style.visibility != "hidden")');
      jlist.Add('          {');
      jlist.Add('            all[i].style.visibility = "hidden";');
      jlist.Add('            '+hs.name+'Hidden.push(all[i].id);');
      jlist.Add('          }');
      jlist.Add('       }');
      jlist.Add('       else if(cleft>=splitleft && ctop>=splittop && all[i].style.visibility!="hidden" )');
      jlist.Add('       {');
      jlist.Add('          newleft = cleft-splitleft+bleft+bwidth+2;');
      jlist.Add('          newwidth = cwidth+splitleft-bleft-bwidth-2;');
      jlist.Add('          all[i].style.left = newleft.toString()+ "px";');

      jlist.Add('          if( all[i].id!=splitter.id && cname != "TQRWebButton"){');
      jlist.Add('             all[i].style.width = newwidth.toString()+ "px";}');

      jlist.Add('          '+hs.name+'Moved.push(all[i].id);');
      jlist.Add('       }');
      jlist.Add('     }');
      jlist.Add('     '+hs.name+'Closed=1;');
      jlist.Add('}');
      jlist.Add('');
      jlist.Add('function '+hs.name+'Reset()');
      jlist.Add('{');
      jlist.Add('  '+hs.name+'Closed=0;');
      jlist.Add('  var splitter = document.getElementById("splitH");');
      jlist.Add('  var cleft=1;');
      jlist.Add('  var newleft = 1;');
      jlist.Add('  var cwidth=0;');
      jlist.Add('  var newwidth = 0;');

      jlist.Add('  var tmp;');
      jlist.Add('  for (var i = 0, l = '+hs.name+'Moved.length; i < l; ++i)');
      jlist.Add('  {');
      jlist.Add('     tmp = document.getElementById('+hs.name+'Moved[i]);');
      jlist.Add('     cleft = numericStyleVal(tmp.style.left.toString());');
      jlist.Add('     cwidth = numericStyleVal(tmp.style.width.toString());');
      jlist.Add('     newleft = cleft + '+hs.name+'_oleft-2;');
      jlist.Add('     newwidth = cwidth - '+hs.name+'_oleft+2;');
      jlist.Add('     tmp.style.left = newleft.toString()+ "px";');

      jlist.Add('     if( tmp.id!=splitter.id){');
      jlist.Add('     tmp.style.width = newwidth.toString()+ "px";}');

      jlist.Add('  }');
      jlist.Add('  '+hs.name+'Moved.length = 0;');
      jlist.Add('');
      jlist.Add('  for (var i = 0, l = '+hs.name+'Hidden.length; i < l; ++i)');
      jlist.Add('  {');
      jlist.Add('     document.getElementById('+hs.name+'Hidden[i]).style.visibility = "visible";');
      jlist.Add('  }');
      jlist.Add('  '+hs.name+'Hidden.length = 0;');
      jlist.Add('}');
    end
    else if hs.ActionMode = TQRWebSplitterAction.drag then
    begin
      // get all left and right frames and splitters
      leftcs := TStringlist.Create;
      rightcs := TStringlist.Create;
      docwidth := tmpband.Width-tmpband.Left;
      splitmin := 0;
      splitmax := docwidth;
      for k := 0 to tmpBand.ControlCount-1 do
      begin
        if (tmpBand.Controls[k].ClassName = 'TQRReportFrame') or (tmpBand.Controls[k].ClassName='TQRWebSplitter') then
        begin
             tmp1 := 15;
             if tmpBand.Controls[k].ClassName = 'TQRReportFrame' then
                   tmp1 := TQRReportFrame(tmpBand.Controls[k]).MinimumWidth;

             if ( ((tmpBand.Controls[k].Top) > hs.Top) ) and ( (tmpBand.Controls[k].Top+tmpBand.Controls[k].Height) < (hs.Top+hs.Height) )then
             begin
                 //if ((tmpBand.Controls[k].Left > (hs.Left+hs.Width))) then
                 dxr := tmpBand.Controls[k].Left - (hs.Left+hs.Width);
                 dxl := hs.Left-(tmpBand.Controls[k].Left+tmpBand.Controls[k].width);
                 if (dxr>0) and (dxr<15) then
                 begin
                     rightcs.Add(tmpBand.Controls[k].name);
                     cgap := docwidth-(TQRReportFrame(tmpBand.Controls[k]).left+TQRReportFrame(tmpBand.Controls[k]).width);
                     if (docwidth-tmp1-cgap)< splitmax then splitmax := docwidth-tmp1-cgap;
                 end
                 else if (dxl>0) and (dxl<15) then
                 begin
                     leftcs.Add(tmpBand.Controls[k].name);
                     if (tmp1+TQRReportFrame(tmpBand.Controls[k]).left)> splitmin then splitmin := tmp1+TQRReportFrame(tmpBand.Controls[k]).left;
                 end;
             end;
        end;
      end;
      if splitmin < hs.PositionMin then splitmin := hs.PositionMin;
      if hs.PositionMax> 0 then
             if splitmax > hs.PositionMax then splitmax := hs.PositionMax;
      if splitmin<100 then splitmin := 100;
      jlist.Add('var '+hs.name+'selected=null, '+hs.name+'x_pos=0, '+hs.name+'y_pos=0,'+hs.name+'x_elem=0, '+hs.name+'y_elem=0, '+hs.name+'origx=0, '+hs.name+'BC=0;');
      jlist.Add('function '+hs.name+'startDrag(elem)');
      jlist.Add('{');
      jlist.Add('    '+hs.name+'selected = elem;');
      jlist.Add('    '+hs.name+'x_elem = '+hs.name+'x_pos - '+hs.name+'selected.offsetLeft;');
      jlist.Add('    '+hs.name+'y_elem = '+hs.name+'y_pos - '+hs.name+'selected.offsetTop;');
      jlist.Add('    '+hs.name+'origx=numericStyleVal(elem.style.left.toString());');
      jlist.Add('}');
      jlist.Add('');
      jlist.Add('function pauseEvent(e){');
      jlist.Add('    if(e.stopPropagation) e.stopPropagation();');
      jlist.Add('    if(e.preventDefault) e.preventDefault();');
      jlist.Add('    e.cancelBubble=true;');
      jlist.Add('    e.returnValue=false;');
      jlist.Add('    return false;');
      jlist.Add('}');
      jlist.Add('');
      jlist.Add('var '+hs.name+'mdone=0;');
      jlist.Add('function '+hs.name+'docmousemove(e)');
      jlist.Add('{');
      jlist.Add('    if(!e) e=window.event;');
      jlist.Add('    '+hs.name+'x_pos = document.all ? window.event.clientX : e.pageX;');
      jlist.Add('    '+hs.name+'y_pos = document.all ? window.event.clientY : e.pageY;');

      jlist.Add('    if ('+hs.name+'selected !== null)');
      jlist.Add('    {');

      jlist.Add('        if ('+hs.name+'x_pos<='+inttostr(splitmin)+')');
      jlist.Add('        { '+hs.name+'x_pos='+inttostr(splitmin+2)+'; '+hs.name+'mdone=1; }');
      jlist.Add('        if ('+hs.name+'x_pos>='+inttostr(splitmax)+')');
      jlist.Add('        { '+hs.name+'x_pos='+inttostr(splitmax-2)+'; '+hs.name+'mdone=1; }');

      jlist.Add('        '+hs.name+'selected.style.left = ('+hs.name+'x_pos - '+hs.name+'x_elem) + "px";');
      jlist.Add('        var '+hs.name+'dx=('+hs.name+'x_pos - '+hs.name+'x_elem)-'+hs.name+'origx;');
      jlist.Add('');
      jlist.Add('        pauseEvent(e);');
      jlist.Add('        var ff, ow;');
      // repeat for leftcs
      for k := 0 to leftcs.count-1 do
      begin
        jlist.Add('        ff=document.getElementById("'+leftcs[k]+'");// left frame');
        jlist.Add('        ow=numericStyleVal(ff.style.width.toString());');
        jlist.Add('        ow += '+hs.name+'dx;');
        jlist.Add('        ff.style.width=ow.toString()+"px";');
        jlist.Add('');
      end;
      // repeat for rightcs
      for k := 0 to rightcs.count-1 do
      begin
        jlist.Add('        ff=document.getElementById("'+rightcs[k]+'");// right frame');
        jlist.Add('        ow=numericStyleVal(ff.style.width.toString());');
        jlist.Add('        ow -= '+hs.name+'dx;');
        jlist.Add('        ff.style.width=ow.toString()+"px";');
        jlist.Add('        ow=numericStyleVal(ff.style.left.toString());');
        jlist.Add('        ow += '+hs.name+'dx;');
        jlist.Add('        ff.style.left=ow.toString()+"px";');
      end;
      jlist.Add('        '+hs.name+'origx=('+hs.name+'x_pos - '+hs.name+'x_elem);');
      jlist.Add('        if('+hs.name+'mdone)'+hs.name+'mouseup(0);');
      jlist.Add('      }');
      jlist.Add(' }');
      jlist.Add('');

      jlist.Add('function '+hs.name+'mouseup(e)');
      jlist.Add('{');
      jlist.Add('    '+hs.name+'selected = null;');
      jlist.Add('    '+hs.name+'mdone=0;');
      jlist.Add('    document.getElementById("'+hs.name+'").style.borderColor='+hs.name+'BC;');
      jlist.Add('    window.getSelection().removeAllRanges();');
      jlist.Add('    return 0;');
      jlist.Add('}');

      jlist.Add('function '+hs.name+'mousedown()');
      jlist.Add('{');
      jlist.Add('    '+hs.name+'BC=document.getElementById("'+hs.name+'").style.borderColor;');
      jlist.Add('    document.getElementById("'+hs.name+'").style.borderColor="red";');
      jlist.Add('    '+hs.name+'startDrag(document.getElementById("'+hs.name+'"));');
      jlist.Add('    return false;');
      jlist.Add('}');
      // multi H drag code working with a left and right frame
      rightcs.Free;
      leftcs.Free;

    end;
end;

procedure MakeFinderScripts( wf : TQRWebFinder; jlist : TStringlist);
begin
         jlist.Add('var searchHits=[];');
         jlist.Add('var currentHit=0;');
         jlist.Add('var currSearchText="";');

         jlist.Add('function resetSearch()');
         jlist.Add('{searchHits.length=0;currentHit=0;currSearchText="";setStatus("'+wf.searchLabel+'","");}');
         jlist.Add(' ');
         jlist.Add('function '+wf.SearchButton+'Click()');
         jlist.Add('{');
         jlist.Add('     var QRWHilitor = new Hilitor("'+wf.TargetFrame+'", "EM", searchHits);');
         jlist.Add('     QRWHilitor.setMatchType("open");');
         if trim(wf.SearchWordCheck)<>'' then
         begin
             if wf.CheckBoxStyle= TQRCheckBoxStyle.cbHtml then  // this will vary depending on the checkbox mode
                   jlist.Add('     var ww=document.getElementById("'+wf.SearchWordCheck+'").checked;')
             else
             begin
                   jlist.Add('     var ccb=document.getElementById("'+wf.SearchWordCheck+'").getAttribute("data-checked");');
                   jlist.Add('     var ww=0;if(ccb=="checked") ww=1;')
             end;
             jlist.Add('     if(ww) {QRWHilitor.setMatchType("def");}');
         end;

         jlist.Add('     var targ = getInputValue("'+wf.SearchInput+'");');
         jlist.Add('     if(targ==""){ setStatus("'+wf.searchLabel+'","'+wf.NoTextErrorMsg+'");return;}');
         if wf.NextButton='' then
         begin
            jlist.Add('     if( targ==currSearchText)');
            jlist.Add('     {');
            jlist.Add('            gotoNextHit();');
            jlist.Add('            return;');
            jlist.Add('     }');
         end;
         // end if no next button
         jlist.Add('     currSearchText = targ;');
         jlist.Add('     currentHit=0;');
         jlist.Add('     searchHits.length = 0;');

         jlist.Add('     QRWHilitor.apply(targ);');
         jlist.Add('     setStatus("'+wf.searchLabel+'", " found " + searchHits.length.toString());');
         jlist.Add('     if(searchHits.length>0) {searchHits[0].scrollIntoView();currentHit=0;}');

{$ifdef OLDSEARCH}
         jlist.Add('     var repnodes = document.getElementsByTagName("DIV");');
         jlist.Add('     var c = repnodes.length;');
         jlist.Add('     setStatus("'+wf.searchLabel+'","searching "+c.toString()+" nodes " );');
         jlist.Add('     var n = 0;');
         jlist.Add('     for (var i = 0, l = searchHits.length; i < l; ++i)');
         jlist.Add('     {');
         jlist.Add('       searchHits[i].style.color=searchHitColors[i];');
         jlist.Add('     }');
         jlist.Add('');
         jlist.Add('     for (var i = 0, l = c; i < l; ++i)');
         jlist.Add('     {');
         jlist.Add('        //setStatus("searchMsg","text "+getText(repnodes[i].id));');
         jlist.Add('        if(repnodes[i].innerHTML=="") continue;');
         jlist.Add('        if(repnodes[i].className=="qrcontrol") continue;');
         jlist.Add('');
         jlist.Add('        var ctext = repnodes[i].innerHTML;');
         jlist.Add('        if(ctext.search(targ)!=-1)');
         jlist.Add('        {');
         jlist.Add('           ++n;');
         jlist.Add('           searchHits.push(repnodes[i]);');
         jlist.Add('           searchHitColors.push(repnodes[i].style.color);');
         jlist.Add('           repnodes[i].style.color="#FF0000";');
         jlist.Add('        }');
         jlist.Add('     }');
         jlist.Add('     setStatus("'+wf.searchLabel+'", " found " + n.toString());');
         jlist.Add('     if(n>0) {searchHits[0].scrollIntoView();currentHit=0;}');
{$endif}
         jlist.Add('}');
         jlist.Add('');
         jlist.Add('function '+wf.NextButton+'MouseEnter(){');
         jlist.Add('     setStatus("'+wf.searchLabel+'","Move to search text");}');
         jlist.Add('function '+wf.NextButton+'MouseLeave(){');
         jlist.Add('     setStatus("'+wf.searchLabel+'","");}');
         jlist.Add('');
         jlist.Add('function gotoNextHit()');
         jlist.Add('{');
         jlist.Add('   if(searchHits.length==0){ return;}');
         jlist.Add('   ++currentHit;');
         jlist.Add('   if(currentHit>=searchHits.length) {currentHit=0;}');
         jlist.Add('   searchHits[currentHit].scrollIntoView();var h=currentHit+1;var n=searchHits.length;');
         jlist.Add('   setStatus("'+wf.searchLabel+'", "hit "+h.toString()+" of "+n.toString());');
         jlist.Add('}');
         jlist.Add('');
         if wf.NextButton<>'' then
           jlist.Add('function '+wf.NextButton+'Click(){gotoNextHit();}');
end;

procedure writeButtonActionCode( GControl : TQRPrintable; javalist:TStringlist; pgID : string);
var
   imgid, poststr : string;
   flashcolor : TColor;
   webBut : TQRWebButton;
   n : integer;
   inpbits : TStringlist;
begin

    imgID := GControl.name;
    if GControl is TQRWebButton then
    begin
         webBut := TQRWebButton(GControl);
         flashcolor := webbut.FlashColor;
         // mouseEnter
         javalist.Add('var '+imgID+'BC="'+coltrans(webbut.Color)+'";');
         javalist.Add('var '+imgID+'FC="'+coltrans(flashcolor)+'";');
         javalist.Add('function ' +imgID+'MouseEnter(){');
         if not webbut.UseHTMLButton and (webbut.URLOverImage<>'')then
             javalist.Add('  document.getElementById("' +imgID+'").style.background="url('+webbut.URLOverImage+')";')
          else if not webbut.UseHTMLButton then
             javalist.Add('  document.getElementById("' +imgID+'").style.backgroundColor=' +imgID+'FC;');
          if webBut.WebStatusLabel<>'' then
             javalist.Add('  setStatus("'+webBut.WebStatusLabel+'","'+webBut.WebStatusMessage+'");');
         if trim(webBut.Hint) <> '' then
                       javalist.Add(' showHint("'+webBut.name+'","'+webBut.Hint+'");');
      javalist.Add('}');
         // mouseLeave
         javalist.Add('function ' +imgID+'MouseLeave(){');
         if not webbut.UseHTMLButton and (webbut.URLUpImage<>'')then
             javalist.Add('  document.getElementById("' +imgID+'").style.background="url('+webbut.URLUpImage+')";')
          else if not webbut.UseHTMLButton then
             javalist.Add('  document.getElementById("' +imgID+'").style.backgroundColor=' +imgID+'BC;');
          if webBut.WebStatusLabel<>'' then
               javalist.Add('   setStatus("'+webBut.WebStatusLabel+'","");');
          if trim(webBut.Hint) <> '' then
                       javalist.Add(' hideHint();');
      javalist.Add('}');
         // Click - depends on buttonType
         if webBut.ButtonAction = TQRButtonAction.testEcho then
         begin
          javalist.Add('function '+imgID+'Click()');
          javalist.Add('{');
          javalist.Add('   var dcon=document.getElementById("'+webBut.DisplayControl+'");');
          javalist.Add('   if(dcon){dcon.innerHTML+="'+webBut.name+' was clicked<br>";}');
          if webbut is TQRWebMenuOption then
              javalist.Add('   '+TQRWebMenuOption(webbut).ParentMenu+'CloseParent();');
          javalist.Add('}');
         end
         else if webBut.ButtonAction = TQRButtonAction.get then
         begin
           if trim(webbut.RequestURL)='' then
           begin
             showmessage( webbut.Name + ' has no RequestURL. No code generated.');
             exit;
           end;
           if trim(webbut.DisplayControl)='' then
           begin
             showmessage( webbut.Name + ' has no DisplayControl. No code generated.');
             exit;
           end;
          javalist.Add('function '+imgID+'Click()');
          javalist.Add('{');
          javalist.Add('   Target_Control = "'+webBut.DisplayControl+'";');
          //javalist.Add('   resetSearch();');
          javalist.Add('   CurrentPage = 1;');
          javalist.Add('   Target_num_pages = 0;');
          javalist.Add('   CurrentZoom = 1.0;');
          javalist.Add('   CurrentRequestURL = "'+ webBut.RequestURL+'";');
          if trim(webBut.WebPageLabel) <> '' then
                       javalist.Add('   setStatus("'+webBut.WebPageLabel+'","Page 1");');
          javalist.Add('   ReportCont = "'+webBut.DisplayControl+'";');
          javalist.Add('   initHTTPRequest();');
          javalist.Add('   xmlhttp.open("GET", "'+webBut.RequestURL+'");');
          javalist.Add('   xmlhttp.setRequestHeader(''Content-Type'', ''utf8'');');
          javalist.Add('   xmlhttp.send();');
          if webbut is TQRWebMenuOption then
              javalist.Add('   '+TQRWebMenuOption(webbut).ParentMenu+'CloseParent();');
          javalist.Add('}');
         end
         else if webBut.ButtonAction = TQRButtonAction.post then
         begin
           if trim(webbut.RequestURL)='' then
           begin
             showmessage( webbut.Name + ' has no RequestURL. No code generated.');
             exit;
           end;

           // get input names;
           inpbits := TStringlist.Create;
           if pos(',', webbut.WebInputName)>0 then
              splitString(webbut.WebInputName,',', inpbits)
           else
              splitString(webbut.WebInputName,' ', inpbits);
          poststr := '';
          if inpbits.Count=0 then
            begin
             showmessage( webbut.Name + ' has no inputs. No code generated.');
             exit;
           end;

           // write a a callback fn for this buttons post
          javalist.Add('function '+webbut.Name+'PostCallback()');
          javalist.Add('{');
          //javalist.Add('    setStatus("'+webbut.WebStatusLabel+'","callback "+xmlhttp.readyState.toString() + " " + xmlhttp.status.toString());');
          javalist.Add('    if (xmlhttp.readyState == 4 && xmlhttp.status == 200)');
          javalist.Add('     { document.getElementById(ReportCont).innerHTML = xmlhttp.responseText;}');
          javalist.Add('}');


          javalist.Add('function '+imgID+'Click()');
          javalist.Add('{');
          javalist.Add('      var sendstr = "";');
          for n := 0 to inpbits.count-1 do
          begin
                   javalist.Add('    var v' + inttostr(n) +'= getInputValue("'+ inpbits[n]+'");');
                   javalist.Add('    v'+inttostr(n)+'=encodeURIComponent(v'+inttostr(n)+');');
                   javalist.Add('    sendstr = sendstr+"'+inpbits[n]+'"+"="+v'+inttostr(n)+'+"&";');
          end;
          javalist.Add('    sendstr = sendstr.substring(0,sendstr.length-1);');

          javalist.Add('    ReportCont = "'+webbut.DisplayControl+'";');

          javalist.Add('    var targ = document.getElementById(ReportCont);');
          javalist.Add('    if( targ) { targ.scrollTop = 0;setStatus("pagelabel","Page 1");}');

          javalist.Add('    var targ = document.getElementById(ReportCont);');

          javalist.Add('    Target_Control = "'+webbut.DisplayControl+'";');
          javalist.Add('    CurrentPage = 1;');
          javalist.Add('    Target_num_pages = 0;');
          javalist.Add('    CurrentRequestURL = "";');
          javalist.Add('    makePost("'+webbut.RequestURL+'", sendstr, '+webbut.Name+'PostCallback);');
          if webbut is TQRWebMenuOption then
              javalist.Add('   '+TQRWebMenuOption(webbut).ParentMenu+'CloseParent();');
          javalist.Add('}');
         end
         else if TQRWebButton(GControl).ButtonAction = TQRButtonAction.first then
         begin
          javalist.Add('function '+imgID+'Click()');
          javalist.Add('{');
          javalist.Add('   if(Target_num_pages==0) {getDivContents(); }');
          javalist.Add('   if(Target_num_pages==0) {setStatus("'+webBut.WebPageLabel+'","No pages loaded"); return;}');
          javalist.Add('   CurrentPage = 1;');
          javalist.Add('   plist[CurrentPage-1].scrollIntoView()');
          javalist.Add('   setStatus("'+webBut.WebPageLabel+'","Page 1");');
          if webbut is TQRWebMenuOption then
              javalist.Add('   '+TQRWebMenuOption(webbut).ParentMenu+'CloseParent();');
          javalist.Add('    }');
         end
         else if TQRWebButton(GControl).ButtonAction = TQRButtonAction.last then
         begin
          javalist.Add('function '+imgID+'Click()');
          javalist.Add('{');
          javalist.Add('   if(Target_num_pages==0) {getDivContents(); }');
          javalist.Add('   if(Target_num_pages==0) {setStatus("'+webBut.WebPageLabel+'","No pages loaded"); return;}');
          javalist.Add('   CurrentPage = Target_num_pages;');
          javalist.Add('   plist[CurrentPage-1].scrollIntoView()');
          javalist.Add('   setStatus("'+webBut.WebPageLabel+'","Page "+CurrentPage.toString()+" (last)");');
          if webbut is TQRWebMenuOption then
              javalist.Add('   '+TQRWebMenuOption(webbut).ParentMenu+'CloseParent();');
          javalist.Add('}');
         end
         else if TQRWebButton(GControl).ButtonAction = TQRButtonAction.prev then
         begin
          javalist.Add('function '+imgID+'Click()');
          javalist.Add('{');
          javalist.Add('   if(Target_num_pages==0) {getDivContents(); }');
          javalist.Add('   if(Target_num_pages==0) {setStatus("'+webBut.WebPageLabel+'","No pages loaded"); return;}');
          javalist.Add('   CurrentPage = CurrentPage-1;');
          javalist.Add('   if (CurrentPage<1) { CurrentPage = 1; }    ');
          javalist.Add('   plist[CurrentPage-1].scrollIntoView()');
          javalist.Add('   setStatus("'+webBut.WebPageLabel+'","Page "+CurrentPage.toString());');
          if webbut is TQRWebMenuOption then
              javalist.Add('   '+TQRWebMenuOption(webbut).ParentMenu+'CloseParent();');
          javalist.Add('}');
         end
         else if TQRWebButton(GControl).ButtonAction = TQRButtonAction.zoom then
         begin
          javalist.Add('function '+webBut.Name+'Click()');
          javalist.Add('{');
          javalist.Add('     var repnodes = document.getElementById("'+webbut.DisplayControl+'").childNodes;');
          javalist.Add('     var c = repnodes.length;');
          //javalist.Add('     setStatus("msgLabel","rep nodes "+repnodes.length.toString());');
          javalist.Add('     var ctag;');
          javalist.Add('     var msg = "";');
          javalist.Add('     var cleft=1;');
          javalist.Add('     var cscalestr = getInputValue("'+webbut.WebInputName+'");');
          //javalist.Add('     var cscale = parseFloat(cscalestr)/100.0;');

          javalist.Add('     var oldcscale = parseFloat(cscalestr)/100.0;');
          javalist.Add('     var cscale = oldcscale/CurrentZoom;');
          javalist.Add('     setInputValue("zoomInput",Math.round(cscale*100.0).toString());');
          //javalist.Add('     setStatus("msgLabel","cscale = "+cscale.toString());');


          javalist.Add('     for (var i = 0, l = c; i < l; ++i)');
          javalist.Add('     {');
          javalist.Add('       ctag = repnodes[i].tagName;');
          javalist.Add('       //msg = msg + ctag + "  ";');
          javalist.Add('       if(ctag=="DIV" || ctag=="A" || ctag=="P" ) {');
          javalist.Add('         //repnodes[i].style.transform= "scale("+cscale.toString()+")";');
          javalist.Add('         //repnodes[i].style.transformOrigin="0 0";');
          javalist.Add('         cleft = numericStyleVal(repnodes[i].style.left.toString());');
          javalist.Add('         repnodes[i].style.left = scaleV(cleft,"'+webbut.WebInputName+'" );');
          javalist.Add('         cleft = numericStyleVal(repnodes[i].style.top.toString());');
          javalist.Add('         repnodes[i].style.top = scaleV(cleft,"'+webbut.WebInputName+'" );');

          javalist.Add('         cleft = numericStyleVal(repnodes[i].style.height.toString());');
          javalist.Add('         repnodes[i].style.height = scaleV(cleft,"'+webbut.WebInputName+'" );');

          javalist.Add('         cleft = numericStyleVal(repnodes[i].style.width.toString());');
          javalist.Add('         repnodes[i].style.width = scaleV(cleft,"'+webbut.WebInputName+'" );');

          javalist.Add('         cleft = numericStyleVal(repnodes[i].style.fontSize.toString());');
          javalist.Add('         repnodes[i].style.fontSize = scaleF(cleft,"'+webbut.WebInputName+'" );');



          javalist.Add('         //setStatus("msgLabel","textnode"+i.toString());');
          javalist.Add('       }');
          javalist.Add('     }');
          javalist.Add('     //setStatus("msgLabel","nodes"+msg);');

          javalist.Add('      CurrentZoom = oldcscale;');
          javalist.Add('      setInputValue("zoomInput",Math.round(oldcscale*100.0).toString());');

          if webbut is TQRWebMenuOption then
              javalist.Add('   '+TQRWebMenuOption(webbut).ParentMenu+'CloseParent();');
          javalist.Add('}');
         end
         else if webbut.ButtonAction = TQRButtonAction.next then
         begin
          javalist.Add('function '+imgID+'Click()');
          javalist.Add('{');
          javalist.Add('   if(Target_num_pages==0) {getDivContents(); }');
          javalist.Add('   if(Target_num_pages==0) {setStatus("'+webBut.WebPageLabel+'","No pages loaded"); return;}');
          javalist.Add('   if ( (CurrentPage+1) > Target_num_pages ) {return}');
          javalist.Add('   CurrentPage = CurrentPage+1;');
          javalist.Add('   if (CurrentPage<1) { CurrentPage = 1; }    ');
          javalist.Add('   plist[CurrentPage-1].scrollIntoView()');
          javalist.Add('   setStatus("'+webBut.WebPageLabel+'","Page "+CurrentPage.toString());');
          javalist.Add('}');
          if webbut is TQRWebMenuOption then
              javalist.Add('   '+TQRWebMenuOption(webbut).ParentMenu+'CloseParent();');
         end
         else if webbut.ButtonAction = TQRButtonAction.inWindow then
         begin
          javalist.Add('    function '+imgID+'Click()');
          javalist.Add('    {');
          javalist.Add('      window.open("'+webbut.RequestURL+'", "'+webbut.RequestURL+'", "left='
                                +inttostr(webBut.ReportWindowLeft)+',scrollbars=yes, top='+inttostr(webBut.ReportWindowTop)
                                +', width='+inttostr(webBut.ReportWindowWidth)+', height='+inttostr(webBut.ReportWindowHeight)+'");');
          javalist.Add('    }');
         end
         else if webbut.ButtonAction = TQRButtonAction.scripted then
         begin
             // onus is on user to add good javascript
             for n := 0 to webbut.ClickScript.Count-1 do
                         javalist.Add(webbut.ClickScript[n]);
         end;

    end;
end;

procedure drawButton( brect : TRect; ac : TCanvas);
var
   hrect : TRect;
   //th : integer;
begin
    ac.Pen.Style := psSolid;
    ac.Pen.Color := $000000;
    ac.Brush.Style := bsSolid;
    ac.Brush.Color := RGB(214,214,214);
    ac.Rectangle(brect);

    hrect := brect;
    hrect.Left := brect.Left+1;
    hrect.Top := brect.Top+2;
    hrect.Height := brect.Height div 2;
    //th := hrect.Height;
    ac.Pen.Style := psClear;
    ac.Brush.Style := bsSolid;
    ac.Brush.Color := RGB(237,237,237);
    ac.Rectangle(hrect);

end;


end.
