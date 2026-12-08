# Overview of Knowledge Management System
```mermaid

%%{
init: {
    'theme': 'base',
    'themeVariables': {
    'lineColor': '#000000'
    }
}
}%%

%%{ 
init: { 
    'flowchart': { 
    'curve': 'rounded',
    'htmlLabels': 'true'
    } 
} 
}%%

flowchart TD
classDef yellow fill:#fff700, color:#000000, stroke:#fff700;
classDef specs fill:#ffffff, color:#000000, stroke:#000000;
classDef hw fill:#d1d1d1, stroke:#d1d1d1, text-align:center, font-weight: bold;
classDef cable fill:#ff7300, color:#ffffff, stroke:#f7570c, text-align:center;
classDef sensor fill:#ff009d, color:#ffffff, stroke:#ff009d, text-align:center, text-transform: uppercase, font-weight: bold;

%% Archive

A0("
Notes on Article 
(.MD)
")

A1("
Portable Document 
(.PDF)
")

A2("
Image / Screenshot
(.JPEG, .PNG, ...)
")

A3("
Video 
(.MP4, ...)
")

A4("
Database 
(.JSON)
")

%% Middlemen

D0("
Bibliography 
(.BIB)
")

D00("
Bibliography 
(.BIB)
")

D1("
Descriptions 
(.MD)
")

D11("
Descriptions 
(.TEX)
")

D2("
YAML 
Frontmatter 
(.MD)
")

D3("
<b>pandoc cli</b>
+ dependencies
")

D6("
<b>npx serve</b>
+ Reveal.js and D3.js Dependencies
")

D7("
<b>Day-to-day notes manager</b>
(Joplin)
")

D8("
<b>Fonts (.TTF)</b>
")

D9("
Lua Filters
(.LUA)
")

%% Formats

F0("
.PDF
")

F1("
Webpage 
Structure
(.HTML)
")

F2("
Styling 
Template
(.CSS)
")

F3("
.PPT
")

F5("
LaTeX Header 
(.TEX)
")

%% Outputs

Z0("
Peer-reviewed
Article
")

Z1("
Video 
Presentation
")

Z2("
Static 
Portfolio
")

Z3("
Static 
CV
")

Z4("
Webpage
")

Z5("
Structured 
Note with
citations
and links
(.MD)
")

Z6("
Mermaid 
Diagram 
(.MD)
")

Z10("
LaTeX Document 
(.TEX)
")

Z101("
LaTeX Document 
(.TEX)
")

Z7("
Backup 
(.ZIP)
")

Z8("
Temporary file
(keep or delete)
")

Z9("
pandoc_config backup folder
")

%% Translators

B0("
<b>LaTeX cli</b>
+ dependencies
")

B1("
<b>IDE</b>
(VSCode + markdownPreview Enhanced )
")

B2("
<b>Reference Manager</b>
(Zotero)
")

B3("
<b>python converter</b>
JSON-to-TeX
")

B4("
<b>LaTeX Editor</b>
(TeXstudio/Overleaf)
")

subgraph project-folder
            _assets
            _dump
            
            Z5
            Z6
            Z9
            Z10
            D00
        end

subgraph _dump
            Z8
        end

subgraph _assets
            A0
            A1
            A2
            A3
            Z7
        end

subgraph system-wide_assets
            F2
            F5
            D1
            D2
            D0
            A4
            D8
            D9
        end

subgraph pandoc-all-in-one
    B0
    D3
end

subgraph federico-bordoni-portfolio
    F1
    D6
end

subgraph federico-bordoni-shortcv
    B3 --> D11 --> Z101
end


B2 --> D0

B2 --> D00
Z6 --> Z5
D00 --> Z5 --> B1
_assets --> Z5 --> pandoc-all-in-one --> Z9
system-wide_assets  --> pandoc-all-in-one --> F0
F0 .-> Z0
F0 .-> Z2
F0 .-> Z3

system-wide_assets  --> federico-bordoni-portfolio

Z10 --> B4
D00 --> B4
_assets --> B4 --> F0

federico-bordoni-portfolio .-> Z4
federico-bordoni-portfolio --> F3 .-> Z1


D1 --> A4 
system-wide_assets --> federico-bordoni-shortcv --> F0


%% Styling
class A0,A1,A2,A3,A4,D0,Z5,Z6,Z7,Z8,Z10,F1,F2,F5,D1,D2,D8,Z9,D9,D00,D11,Z101 hw
class F0,F3 cable
class Z0,Z1,Z2,Z3,Z4 sensor
class S1,S2,S3,S4,B0,B1,B2,B3,B4,D3,D6,D7 yellow
class system-wide_assets,project-folder,_dump,_assets,pandoc-all-in-one,federico-bordoni-shortcv,federico-bordoni-portfolio specs


linkStyle default stroke:#f7570c, stroke-width:2px
```
# How to Use
- Your markdown file and its additional resources should be located in a folder structure such as this: 
```
notes-folder/
├── _resources/
│   ├── IMG_6436.png
│   ├── IMG_6438.png
│   └── ...
├── input.md
```
- Build, from locally cloned repo, with:
```
docker build \
  -t "$IMAGE" .
```
- Run, from locally cloned repo:
```
bash build.sh
``` 

