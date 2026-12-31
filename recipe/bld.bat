sed -i "s/void R_init_highs/__declspec(dllexport) void R_init_highs/" src/RcppExports.cpp
set R_HIGHS_LIB_DIR="%LIBRARY_PREFIX%\lib"

"%R%" CMD INSTALL --build . %R_ARGS%
IF %ERRORLEVEL% NEQ 0 exit /B 1
