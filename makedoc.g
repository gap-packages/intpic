##  this creates the documentation, needs: GAPDoc and AutoDoc packages, pdflatex
##  
##  Call this with GAP from within the package directory.
##
  
if fail = LoadPackage("AutoDoc", ">= 2016.01.21") then
    Error("AutoDoc 2016.01.21 or newer is required");
fi;

AutoDoc(rec(
    scaffold := rec(
        TitlePage := false,
        includes := [
            "intro.xml",
            "functions.xml",
            "colors.xml",
            "visualisation.xml",
            "options.xml",
            "routines_for_NS.xml",
        ],
        bib := "IntPic",
        entities := rec(
            IntPic := "<Alt Not=\"Text\"><URL\n    Text=\"IntPic\">https://gap-packages.github.io/intpic/</URL></Alt><Alt Only=\"Text\"><Package>IntPic</Package></Alt>",
        ),
    ),
    gapdoc := rec( LaTeXOptions := rec(EarlyExtraPreamble:="\\usepackage{graphicx}\n\\usepackage{pgf}\n\\usepackage{tikz}\n\\usepgfmodule{plot}\n\\usepgflibrary{plothandlers}\n\\usetikzlibrary{shapes.geometric}\n\\usetikzlibrary{shadings}") ),
));
PrintTo("version", GAPInfo.PackageInfoCurrent.Version);
#
QUIT;
