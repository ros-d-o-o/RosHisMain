unit QRWebScript2;

interface
uses windows, classes, controls, stdctrls,sysutils, graphics, buttons,
     forms, extctrls, qrwebfilt, printers, db, ComCtrls, qrexport, qrwebcontrols,
     QRPrntr, Quickrpt, QR6Const, qrctrls, grimgctrl, jpeg{$ifndef DXE}, system.UITypes{$endif};

 var
     xtabCodeDone : boolean;
     procedure writeXtabCode( ctab : TQRWebCrossTab; jlist, styles : TStringlist);

implementation
uses qrwebscript;

procedure writeXtabCode( ctab : TQRWebCrossTab; jlist, styles : TStringlist);
begin
  if not xtabCodeDone then
  begin
    jlist.add('var xtabRownames=[];');
    jlist.add('var xtabRowfield="";');
    jlist.add('var xtabColnames=[];');
    jlist.add('var xtabColfield="";');
    jlist.add('var xtabnumrows=0;');
    jlist.add('var xtabnumcols=0;');
    jlist.add('var xtabDatafield="";');
    jlist.add('var xtabData=[];');
    jlist.add('var maxcolw=0;');
    jlist.add('var xtabfontsize=10;');
    jlist.add('var xtabTitle ="(xtabTitle is unset)";');
    jlist.add('');
    jlist.add('function numval(ns)');
    jlist.add('{');
    jlist.add('  var r="";');
    jlist.add('  for(var n=0;n<ns.length;n++)');
    jlist.add('  {');
    jlist.add('     if(ns[n]==".")break;');
    jlist.add('     if(isNaN(parseInt(ns[n])))continue;');
    jlist.add('     r=r+ns[n];');
    jlist.add('  }');
    jlist.add('  return(parseInt(r));');
    jlist.add('}');
    jlist.add('function maxColWidth()');
    jlist.add('{');
    jlist.add('   maxcolw=0;');
    jlist.add('   var txl=0;');
    jlist.add('   for( var n=0;n<xtabColnames.length;++n)');
    jlist.add('   {');
    jlist.add('     txl=xtabColnames[n]*xtabfontsize*144/96;');
    jlist.add('     if(txl > maxcolw) maxcolw=width;');
    jlist.add('   }');
    jlist.add('}');
    jlist.add('');
    jlist.add('function doXtab()');
    jlist.add('{');
    jlist.add('   var cf=document.getElementById("contframe");');
    jlist.add('   var df=document.getElementById("dispframe");');
    jlist.add('   var cdivs=cf.getElementsByTagName("DIV");');
    if ctab.UseDataVarInput then
    begin
       jlist.add('   xtabDatafield=getText("'+ctab.DataFieldInput+'");');
       jlist.add('   if(xtabDatafield.indexOf("Select")>-1){df.innerHTML="<p>Please select a variable to analyse</p>";return(0)}');
    end;


    jlist.add('   var recid;');
    jlist.add('   var rectxt;');
    jlist.add('   xtabColnames.length=0;');
    jlist.add('   xtabRownames.length=0;');
    jlist.add('   for( var k=0;k<cdivs.length;++k)');
    jlist.add('   {');
    jlist.add('     recid=cdivs[k].getAttribute("ID");');
    jlist.add('     if( ! recid) continue;');
    jlist.add('     //rectxt=getContText(cdivs[k]);');
    jlist.add('     rectxt=cdivs[k].textContent;');
    jlist.add('     if(recid==xtabRowfield){if(xtabRownames.indexOf(rectxt)==-1)xtabRownames.push(rectxt);}');
    jlist.add('     if(recid==xtabColfield){if(xtabColnames.indexOf(rectxt)==-1)xtabColnames.push(rectxt);}');
    jlist.add('   }');
    if ctab.DoRowTotals then
       jlist.add('   xtabColnames.push("Total");');
    if ctab.DoColumnTotals then
       jlist.add('   xtabRownames.push("Total");');

    jlist.add('   xtabnumrows=xtabRownames.length;');
    jlist.add('   xtabnumcols=xtabColnames.length;');
    jlist.add('   xtabData.length=0;');
    jlist.add('   for( var k=0;k<(xtabnumrows*xtabnumcols);++k)xtabData.push(0);');
    jlist.add('   var rfcount=0,cfcount=0,dfcount=0, skiprec=true;');
    jlist.add('   var rval,cval, dval, rnum=-1, cnum=-1, dindex=-1;');
    jlist.add('   for( var k=0;k<cdivs.length;++k)');
    jlist.add('   {');
    jlist.add('     //setStatus("plabel", Math.floor(100*k/cdivs.length));');
    jlist.add('     //prog.innerHTML = Math.floor((100*k)/cdivs.length).toString();');
    jlist.add('     recid=cdivs[k].getAttribute("ID");');
    jlist.add('     if( ! recid) continue;');
    jlist.add('     //rectxt=getContText(cdivs[k]);');
    jlist.add('     rectxt=cdivs[k].textContent;');
    jlist.add('     if(recid==xtabRowfield){++rfcount;rval=rectxt;skiprec=false;}');
    jlist.add('     if(recid==xtabColfield){++cfcount;cval=rectxt;skiprec=false;}');
    jlist.add('     if(recid==xtabDatafield){++dfcount;dval=rectxt;skiprec=false;}');
    jlist.add('     if(rfcount==cfcount && rfcount==dfcount && ! skiprec)');
    jlist.add('     {');
    jlist.add('        rnum=xtabRownames.indexOf(rval);');
    jlist.add('        cnum=xtabColnames.indexOf(cval);');
    jlist.add('        if( rnum<0 || cnum<0 || rnum>=xtabnumrows || cnum>=xtabnumcols) {df.innerHTML = "bad index<br>"; return(0);}');
    jlist.add('        dindex= rnum*xtabnumcols+cnum;');
    jlist.add('        xtabData[dindex] += numval(dval);');
    jlist.add('        skiprec=true;');
    //jlist.add('        //df.innerHTML += rnum + " " + cnum +" " + dindex + " " + numval(dval) + "  " + xtabData[dindex] + "<br>";');
    jlist.add('     }');
    jlist.add('   }');
    jlist.add('   var vind=0,tind=0;');
    if ctab.DoRowTotals then
    begin
      jlist.add('   for( var rn=0; rn<xtabnumrows;++rn)');
      jlist.add('   {');
      jlist.add('      for( var cn=0;cn<(xtabnumcols-1);++cn)');
      jlist.add('      {');
      jlist.add('        vind= rn*xtabnumcols + cn;');
      jlist.add('        tind= rn*xtabnumcols + (xtabnumcols-1);');
      jlist.add('        xtabData[tind] += xtabData[vind];');
      jlist.add('      }');
      jlist.add('   }');
      jlist.add('');
    end;
    if ctab.DoColumnTotals then
    begin
      jlist.add('   for( var cn=0;cn<(xtabnumcols);++cn)');
      jlist.add('   {');
      jlist.add('      for( var rn=0; rn<(xtabnumrows-1);++rn)');
      jlist.add('      {');
      jlist.add('        vind= rn*xtabnumcols + cn;');
      jlist.add('        tind= (xtabnumrows-1)*xtabnumcols + cn;');
      jlist.add('        xtabData[tind] += xtabData[vind];');
      jlist.add('      }');
      jlist.add('   }');
    end;

    jlist.add('');
    jlist.add('   var tstr=''<table id="'+ctab.DisplayTablename+'" border="1" style="position:absolute;left:'+inttostr(ctab.TableOffsetX)+'px;top:'+inttostr(ctab.TableOffsetY)+'px;">''');
    jlist.add('    +"<tr><th colspan=\""+(xtabnumcols+1).toString()+"\">"+xtabTitle+"</th></tr>"');
    jlist.add('    +"<tr><th ></th>";');
    jlist.add('   for(var cn=0;cn<xtabnumcols;++cn){tstr=tstr+''<th >''+xtabColnames[cn]+"</th>";}');
    jlist.add('   tstr = tstr + "</tr>";');
    jlist.add('   //maxColWidth();');
    jlist.add('   maxcolw = 70;');
    jlist.add('   for(var rn=0;rn<xtabnumrows;++rn)');
    jlist.add('   {');
    jlist.add('      tstr = tstr + ''<tr><th>''+xtabRownames[rn]+"</th>";');
    jlist.add('      for(var cn=0;cn<xtabnumcols;++cn)');
    jlist.add('      {');
    jlist.add('        dindex = rn*xtabnumcols+cn;');
    jlist.add('        tstr = tstr + ''<td width="''+maxcolw.toString()+''px" style="text-align:right;">''+xtabData[dindex].toString()+"</td>";');
    jlist.add('      }');
    jlist.add('   }');
    jlist.add('   df.innerHTML = tstr;');
    jlist.add('}');
    // table styles
    styles.add(' table { border: '+inttostr(ctab.BorderWidth)
                +'px solid '+coltrans(ctab.BorderColor)+'; border-collapse:collapse; font-size:'+inttostr(ctab.FontSize)+'pt;}');
    styles.add(' td {align:right;  border: '+inttostr(ctab.BorderWidth)+'px solid '+coltrans(ctab.BorderColor)+'; padding: '+inttostr(ctab.Padding)+'px; }');
    styles.add(' th { height: '+inttostr(ctab.RowHeight)+'px; color:'+coltrans(ctab.HeadingColor)+'; background-color:'+coltrans(ctab.HeadingBackground)
               +'; border: '+inttostr(ctab.BorderWidth)+'px solid '+coltrans(ctab.BorderColor)+'; padding: '+inttostr(ctab.Padding)+'px; }');
    styles.add(' ');

    xtabCodeDone := true;
  end;
    // button code
    jlist.add('function '+ctab.XTabButton+'Click()');
    jlist.add('{');
    jlist.add('  xtabRowfield="'+ctab.RowField+'";');
    jlist.add('  xtabColfield="'+ctab.ColumnField+'";');
    if not ctab.UseDataVarInput then
           jlist.add('  xtabDatafield="'+ctab.DataVariable+'";');
    jlist.add('  xtabTitle="'+ctab.XTabTitle+'";');
    jlist.add('  doXtab();');
    jlist.add('}');
    jlist.add('');
end;


end.
