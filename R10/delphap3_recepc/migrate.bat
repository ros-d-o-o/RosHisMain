@echo off

;reFind.exe *.pas *.dpk *.dpr *.dproj *.inc /S /Y /I /W /B:0 /X:..\FireDAC_Rename_Units.txt 
;reFind.exe *.pas *.dfm *.dpk *.dpr *.inc /S /Y /I /B:0 /X:..\FireDAC_Rename_API.txt 
;reFind.exe *.pas *.dfm *.dpk *.dpr *.inc /S /Y /I /B:0 /X:..\FireDAC_Rename_Other.txt 
reFind.exe *.pas *.dfm *.dpk *.dpr *.inc /S /Y /I /B:0 /X:..\FireDAC_Migrate_BDE.txt 