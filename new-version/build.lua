-- Build script for mdpi

module   = "mdpi"

-- with this we can test with lualatex-dev
specialformats = specialformats or {}

specialformats["latex"] = specialformats["latex"] or
  {
    --luatex     = {binary="luahbtex",format = "lualatex-dev"},
  }

-- excludetests = {"test-264","test-abbreviation-issue152","test-278"}
forcecheckruns=true
recordstatus = true
checkruns = 2

checkengines = {"luatex"}
stdengine ="luatex"

docfiledir = "./doc"

typesetexe = "lualatex"
typesetfiles = {"*.dtx","template-*.tex"} 

specialtypesetting = specialtypesetting or {}
specialtypesetting["template-tagged.tex"] = {cmd = "lualatex-dev -interaction=nonstopmode"}
specialtypesetting["template-2027-pdftex.tex"] = {cmd = "pdflatex-dev -interaction=nonstopmode"}
specialtypesetting["template-2027-supfile.tex"] = {cmd = "pdflatex-dev -interaction=nonstopmode"}


-- duplicates are files that are both in the support/Definitions folder and in installfiles
-- we remove them from the typesetdir and testdir

local mdpiduplicates = 
 {
  "acoustics-logo.pdf",
  "mdpi.cls", 
  "logo-updates.pdf", 
  "logo-mdpi.pdf", 
  "logo-mdpi-eps-converted-to.pdf",
  "logo-orcid.pdf", 
  "journalnames.tex", 
  "unicode.tex", 
  "mdpi_apacite.sty",   
  "mdpi.bst",   
  "mdpi_apacite.bst",   
  "mdpi_chicago.bst"
 } 

local function mdpiremoveduplicates (dir)
 for _,file in ipairs(mdpiduplicates) do
    rm(dir,file) 
 end
end
function docinit_hook() 
  cp("mdpi-luatex.cls", unpackdir, typesetdir)
  cp("mdpi-luatex.cls", unpackdir, typesetdir.."/Definitions")
  mdpiremoveduplicates(typesetdir)
  return  0
end

tdslocations = {
"tex/latex/mdpi/Definitions/*.sty",
"tex/latex/mdpi/Definitions/*.cls",
"tex/latex/mdpi/Definitions/journalnames.tex",
"tex/latex/mdpi/Definitions/unicode.tex",
"tex/latex/mdpi/Definitions/acoustics-logo.pdf",
"tex/latex/mdpi/Definitions/logo-updates.pdf",
"tex/latex/mdpi/Definitions/logo-mdpi.pdf",
"tex/latex/mdpi/Definitions/logo-mdpi-eps-converted-to.pdf",
"tex/latex/mdpi/Definitions/logo-orcid.pdf",
"tex/latex/mdpi/Definitions/acoustics-logo.eps",
"tex/latex/mdpi/Definitions/logo-updates.eps",
"tex/latex/mdpi/Definitions/logo-mdpi.eps",
"bibtex/bst/mdpi/Definitions/mdpi.bst",
"bibtex/bst/mdpi/Definitions/mdpi_apacite.bst",
"bibtex/bst/mdpi/Definitions/mdpi_chicago.bst",
}

installfiles = {
                "**/*.sty",
                "**/*.cls",   
                "acoustics-logo.pdf",
                "logo-updates.pdf",
                "logo-mdpi.pdf",
                "logo-mdpi-eps-converted-to.pdf",
                "acoustics-logo.eps",
                "logo-updates.eps",
                "logo-mdpi.eps",                
                "logo-orcid.pdf",
                "journalnames.tex",
                "unicode.tex"
               }

sourcefiles = {
                "*.dtx", 
                "*.ins",
                "*.sty",
                "support/Definitions/mdpi_apacite.sty",               
                "support/Definitions/mdpi.cls",               
                "support/Definitions/*.pdf",               
                "support/Definitions/*.bst",
                "support/Definitions/*.eps",
                "support/Definitions/journalnames.tex",    
                "support/Definitions/unicode.tex"            
              }

checksuppfiles   = {"Definitions"}
typesetsuppfiles = {"Definitions"}

function checkinit_hook()   
  cp("mdpi-luatex.cls",testdir,testdir.."/Definitions") -- so that using Definitions/mdpi-luatex works too
  mdpiremoveduplicates (testdir) 
  return 0 
end



