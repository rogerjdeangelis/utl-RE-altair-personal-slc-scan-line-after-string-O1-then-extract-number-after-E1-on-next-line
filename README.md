# utl-RE-altair-personal-slc-scan-line-after-string-O1-then-extract-number-after-E1-on-next-line
altair personal slc scan line after string O1 then extract number after E1 on next line
    %let pgm=utl-RE-altair-personal-slc-scan-line-after-string-O1-then-extract-number-after-E1-on-next-line;

    %stop_submission;

    RE altair personal slc scan line after string O1 then extract number after E1 on next line

    Too long to post on listserve, see github

    github
    https://github.com/rogerjdeangelis/utl-RE-altair-personal-slc-scan-line-after-string-O1-then-extract-number-after-E1-on-next-line

    Really nneed a your sample input pdf.

    community.altair
    https://community.altair.com/discussion/27565/regex-formula?tab=all#latest

     STEPS

       1 create sample pdf
       2 convert pdf to text
       3 parse text file

    /*               _     _
     _ __  _ __ ___ | |__ | | ___ _ __ ___
    | `_ \| `__/ _ \| `_ \| |/ _ \ `_ ` _ \
    | |_) | | | (_) | |_) | |  __/ | | | | |
    | .__/|_|  \___/|_.__/|_|\___|_| |_| |_|
    |_|
    */

    /**************************************************************************************************************************/
    /*          INPUT d:/pdf/lines.pdf                      |PROCESS(convert pdf to text not shown)| OUTPUT d:/xls/after.xlsx */
    /*                                                      |                                      |                          */
    /*   To clarify the points about using the SAS format   | libname xls excel "d:/xls/after.xlsx | ----------------------+  */
    /* *O1   XY 333                                         |                                      | | A1| fx     |TARGET1 |  */
    /*               E1   1111                              | data after;                          | ----------------------+  */
    /*  - The only way                                      |   infile "d:/txt/lines.txt";         | [_] |    A   |    B   |  */
    /*   to reconstruct the SAS "sex" format for use in SL  |   input;                             | ----------------------|  */
    /*   SAS dataset, recover the format mapping, and then  |   if _infile_=:'*O1' then do;        |  1  | TARGET1| NUMBER |  */
    /* *O1   XY 888                                         |      input;                          |  -- |--------+--------|  */
    /*          E1    2222                                  |      target1='*O1';                  |  2  |  *O1   | 1111   |  */
    /*  - Altair                                            |      number=scan(_infile_,2);        |  -- |--------+--------|  */
    /*   Personal SLC cannot directly 3333 use SA           |      output;                         |  3  |  *O1   | 2222   |  */
    /*  - If you do not have the SAS format                 |   end;                               |  -- |--------+--------|  */
    /*   because SLC does not read SAS proprietary format   | run;quit;                            |  4  |  *O1   | 3333   |  */
    /*   source code (e.g., the PROC FORMAT or CNTLIN= dat  |                                      |  -- |--------+--------|  */
    /*   dataset, there is no way for Altair SLC to recons  | proc print;                          | [AFTER]                  */
    /*   Altair SLC uses its own proprietary dataset forma  | run;                                 |                          */
    /*   formats, you need to convert SAS format catalogs   |                                      |                          */
    /*   cannot access formats.sas7bcat directly.           | libname xls clear;                   |                          */
    /*  - Essentially, the SAS format catalog is incompati  |                                      |                          */
    /*   with Altair SLC without converting the format cat  |                                      |                          */
    /*   code or supporting datasets.                       |                                      |                          */
    /* *O1   XY 888                                         |                                      |                          */
    /*          E1    3333                                  |                                      |                          */
    /*  This means that having just the SAS format catalog  |                                      |                          */
    /*   (formats.sas7bcat) is insufficient for Altair Per  |                                      |                          */
    /*   the format source code, a CNTLOUT dataset for rec  |                                      |                          */
    /*   catalogs (formats.wpccat) to work properly in SLC  |                                      |                          */
    /**************************************************************************************************************************/

    /*                   _
    (_)_ __  _ __  _   _| |_
    | | `_ \| `_ \| | | | __|
    | | | | | |_) | |_| | |_
    |_|_| |_| .__/ \__,_|\__|
            |_|

    CREATE PDF d:/pdf/lines.pdf FROM TEXT
    */
    %utlfkil(d:/pdf/lines.pdf);

    ods pdf file="d:/pdf/lines.pdf" style=minimal;
    data _null_;
     file print;
     input @1 line $char50.;
     put line $char50.;
    cards4;
      To clarify the points about using the SAS format
    *O1   XY 333
                  E1   1111
     - The only way
      to reconstruct the SAS "sex" format for use in SL
      SAS dataset, recover the format mapping, and then
    *O1   XY 888
             E1    2222
     - Altair
      Personal SLC cannot directly 3333 use SA
     - If you do not have the SAS format
      because SLC does not read SAS proprietary format
      source code (e.g., the PROC FORMAT or CNTLIN= dat
      dataset, there is no way for Altair SLC to recons
      Altair SLC uses its own proprietary dataset forma
      formats, you need to convert SAS format catalogs
      cannot access formats.sas7bcat directly.
     - Essentially, the SAS format catalog is incompati
      with Altair SLC without converting the format cat
      code or supporting datasets.
    *O1   XY 888
             E1    3333
     This means that having just the SAS format catalog
      (formats.sas7bcat) is insufficient for Altair Per
      the format source code, a CNTLOUT dataset for rec
      catalogs (formats.wpccat) to work properly in SLC
    ;;;;
    run;quit;

    ods pdf close;

    /*           _               _
      ___  _   _| |_ _ __  _   _| |_
     / _ \| | | | __| `_ \| | | | __|
    | (_) | |_| | |_| |_) | |_| | |_
     \___/ \__,_|\__| .__/ \__,_|\__|
                    |_|
    */

    d:/pdf/lines.pdf


    /*
    | | ___   __ _
    | |/ _ \ / _` |
    | | (_) | (_| |
    |_|\___/ \__, |
             |___/
    */

    1123      ODS _ALL_ CLOSE;
    1124      ODS LISTING;
    1125      FILENAME WBGSF 'd:\wpswrk\_TD2820/listing_images';
    1126      OPTIONS DEVICE=GIF;
    1127      GOPTIONS GSFNAME=WBGSF;
    1128      %utlfkil(d:/pdf/lines.pdf);
    1129
    1130      ods pdf file="d:/pdf/lines.pdf" style=minimal;
    1131      data _null_;
    1132       file print;
    1133       input @1 line $char50.;
    1134       put line $char50.;
    1135      cards4;

    NOTE: Writing file d:\pdf\lines.pdf
    NOTE: 26 records were written to file PRINT

    NOTE: The data step took :
          real time : 0.047
          cpu time  : 0.015


    1136        To clarify the points about using the SAS format
    1137      *O1   XY 333
    1138                    E1   1111
    1139       - The only way
    1140        to reconstruct the SAS "sex" format for use in SL
    1141        SAS dataset, recover the format mapping, and then
    1142      *O1   XY 888
    1143               E1    2222
    1144       - Altair
    1145        Personal SLC cannot directly 3333 use SA
    1146       - If you do not have the SAS format
    1147        because SLC does not read SAS proprietary format
    1148        source code (e.g., the PROC FORMAT or CNTLIN= dat
    1149        dataset, there is no way for Altair SLC to recons
    1150        Altair SLC uses its own proprietary dataset forma
    1151        formats, you need to convert SAS format catalogs
    1152        cannot access formats.sas7bcat directly.
    1153       - Essentially, the SAS format catalog is incompati
    1154        with Altair SLC without converting the format cat
    1155        code or supporting datasets.
    1156      *O1   XY 888
    1157               E1    3333
    1158       This means that having just the SAS format catalog
    1159        (formats.sas7bcat) is insufficient for Altair Per
    1160        the format source code, a CNTLOUT dataset for rec
    1161        catalogs (formats.wpccat) to work properly in SLC
    1162      ;;;;
    1163      run;quit;
    1164
    1165      ods pdf close;
    1166      quit; run;
    1167      ODS _ALL_ CLOSE;
    1168      FILENAME WBGSF CLEAR;


    /*
     _ __  _ __ ___   ___ ___  ___ ___
    | `_ \| `__/ _ \ / __/ _ \/ __/ __|
    | |_) | | | (_) | (_|  __/\__ \__ \
    | .__/|_|  \___/ \___\___||___/___/
    |_|
    */

    %utlfkil(d:/txt/lines.txt);

    /*--- covert pdf to text ---*/
    &_init_;
    proc r;
    submit;
    library(pdftools)
    pdf_text_content <- pdf_text("d:/pdf/lines.pdf")
    all_text <- paste(pdf_text_content, collapse = " ")
    writeLines(all_text, "d:/txt/lines.txt")
    endsubmit;
    run;quit;

    %utlfkil(d:/xls/after.xlsx);

    proc datasets lib=work nolist nodetails;
      delete after;
    run;quit;

    /*--- create table and excel file ---*/
    libname xls excel "d:/xls/after.xlsx";

    data xls.after after;
      infile "d:/txt/lines.txt";
      input;
      if _infile_=:'*O1' then do;
         input;
         target1='*O1';
         number=scan(_infile_,2);
         output;
      end;
    run;quit;

    proc print;
    run;

    libname xls clear;

    /*           _               _
      ___  _   _| |_ _ __  _   _| |_
     / _ \| | | | __| `_ \| | | | __|
    | (_) | |_| | |_| |_) | |_| | |_
     \___/ \__,_|\__| .__/ \__,_|\__|
                    |_|
    */

    d:/xls/after.xlsx

    -------------------------+
    | A1| fx    | TARGET1    |
    -------------------------+
    [_] |    A     |    B    |
    -------------------------|
     1  | TARGET1  | NUMBER  |
     -- |----------+---------|
     2  |  *O1     | 1111    |
     -- |----------+---------|
     3  |  *O1     | 2222    |
     -- |----------+---------|
     4  |  *O1     | 3333    |
     -- |----------+---------|
    [AFTER]

    Table work,after

     target1    number

       *O1       1111
       *O1       2222
       *O1       3333

    /*
    | | ___   __ _
    | |/ _ \ / _` |
    | | (_) | (_| |
    |_|\___/ \__, |
             |___/
    */

    261      ODS _ALL_ CLOSE;
    1262      ODS LISTING;
    1263      FILENAME WBGSF 'd:\wpswrk\_TD2820/listing_images';
    1264      OPTIONS DEVICE=GIF;
    1265      GOPTIONS GSFNAME=WBGSF;
    1266      %utlfkil(d:/txt/lines.txt);
    1267
    1268      /*--- covert pdf to text ---*/
    1269      &_init_;
    1270      proc r;
    1271      submit;
    1272      library(pdftools)
    1273      pdf_text_content <- pdf_text("d:/pdf/lines.pdf")
    1274      all_text <- paste(pdf_text_content, collapse = " ")
    1275      writeLines(all_text, "d:/txt/lines.txt")
    1276      endsubmit;
    NOTE: Using R version 4.5.1 (2025-06-13 ucrt) from d:\r451

    NOTE: Submitting statements to R:

    Using poppler version 25.05.0
    > library(pdftools)
    > pdf_text_content <- pdf_text("d:/pdf/lines.pdf")
    > all_text <- paste(pdf_text_content, collapse = " ")

    NOTE: Processing of R statements complete

    > writeLines(all_text, "d:/txt/lines.txt")
    1277      run;quit;
    NOTE: Procedure r step took :
          real time : 0.410
          cpu time  : 0.000


    1278
    1279      %utlfkil(d:/xls/after.xlsx);
    1280
    1281      proc datasets lib=work nolist nodetails;
    1282        delete after;
    1283      run;quit;
    NOTE: Deleting "WORK.AFTER" (memtype="DATA")
    NOTE: Procedure datasets step took :
          real time : 0.001
          cpu time  : 0.000


    1284
    1285      /*--- create table and excel file ---*/
    1286      libname xls excel "d:/xls/after.xlsx";
    NOTE: Library xls assigned as follows:
          Engine:        OLEDB
          Physical Name: d:/xls/after.xlsx

    1287
    1288      data xls.after after;
    1289        infile "d:/txt/lines.txt";
    1290        input;
    1291        if _infile_=:'*O1' then do;
    1292           input;
    1293           target1='*O1';
    1294           number=scan(_infile_,2);
    1295           output;
    1296        end;
    1297      run;

    NOTE: The infile 'd:\txt\lines.txt' is:
          Filename='d:\txt\lines.txt',
          Owner Name=BUILTIN\Administrators,
          File size (bytes)=1022,
          Create Time=06:46:45 Oct 27 2025,
          Last Accessed=11:33:44 Oct 27 2025,
          Last Modified=11:33:44 Oct 27 2025,
          Lrecl=32767, Recfm=V

    NOTE: 30 records were read from file 'd:\txt\lines.txt'
          The minimum record length was 0
          The maximum record length was 50
    NOTE: Data set "XLS.after" has an unknown number of observation(s) and 2 variable(s)
    NOTE: Data set "WORK.after" has 3 observation(s) and 2 variable(s)
    NOTE: The data step took :
          real time : 0.617
          cpu time  : 0.421


    1297    !     quit;
    1298
    1299      proc print;
    1300      run;
    NOTE: 3 observations were read from "WORK.after"
    NOTE: Procedure print step took :
          real time : 0.017
          cpu time  : 0.031


    NOTE: Libref XLS has been deassigned.
    1301
    1302      libname xls clear;
    1303      quit; run;
    1304      ODS _ALL_ CLOSE;
    1305      FILENAME WBGSF CLEAR;


    /*              _
      ___ _ __   __| |
     / _ \ `_ \ / _` |
    |  __/ | | | (_| |
     \___|_| |_|\__,_|

    */
