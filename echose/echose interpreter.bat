@echo off
setlocal EnableDelayedExpansion

if not "%~f1"=="" (
set "filepath=%~f1"
goto run
)
set /p filepath=Enter .ech file path : 

pause > nul
goto run

:run 
set iflines=0
set /a iflinesc=0
set /a jumplines=0
set /a jumplinesc=0
cls
for /f "usebackq tokens=1-26,*" %%A in ("!filepath!") do (
    if not "!jumplinesc!"=="!jumplines!" (
        set /a jumplinesc+=1
    ) else if not "!iflinesc!"=="!iflines!" (
        set /a iflinesc+=1
    ) else (
        set iflines=0
        set /a iflinesc=0
		if "%%A"=="displayText" (
			echo %%B %%C %%D %%E %%F %%G %%H %%I %%J %%K %%L %%M %%N %%O %%P %%Q %%R %%S %%T %%U %%V %%W %%X %%Y %%Z
		) else if "%%A"=="promptPlayerToVar" (
			set /p %%B=%%C%%D%%E%%F%%G%%H%%I%%J%%K%%L%%M%%O%%P%%Q%%R%%S%%T%%U%%V%%W%%X%%Y%%Z
		) else if "%%A"=="setVarTo" (
			set /a %%B=%%D
		) else if "%%A"=="varToVar" (
			set /a %%B=!%%D!
		) else if "%%A"=="getVar" (
			echo !%%B!
		) else if "%%A"=="clearSc" (
			cls
		) else if "%%A"=="wait" (
			timeout /nobreak /t %%B > nul
		) else if "%%A"=="setTitle" (
			title %%B %%C %%D %%E %%F %%G %%H %%I %%J %%K %%L %%M %%N %%O %%P %%Q %%R %%S %%T %%U %%V %%W %%X %%Y %%Z
		) else if "%%A"=="setColor" (
			color %%B
		) else if "%%A"=="pause" (
			pause > nul
		) else if "%%A"=="exit" (
			exit
		) else if "%%A"=="batchIn" (
			%%B %%C %%D %%E %%F %%G %%H %%I %%J %%K %%L %%M %%N %%O %%P %%Q %%R %%S %%T %%U %%V %%W %%X %%Y %%Z
		) else if "%%A"=="ifVarEq" (
			if !%%B!==!%%C! (
				set /a iflines=0
			) else (
				set /a iflines=%%D
			)
		
		        ) else if "%%A"=="jumpLines" (
            set /a jumplines=%%B
            set /a jumplinesc=0
            if /i "%%C"=="y" cls
        )
    )
)

pause > nul

