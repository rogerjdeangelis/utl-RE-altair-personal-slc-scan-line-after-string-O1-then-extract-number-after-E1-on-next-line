/*-------------------------------------------------------------------
  Adapted from:
  utl-RE-altair-personal-slc-scan-line-after-string-O1-then-extract-number-after-E1-on-next-line.sas
  (STEP 1 of the repo's README: "create sample pdf")

  This is the repo's own PDF-from-text technique: an ODS PDF destination
  captures a fixed-width DATA _null_ step that reads each line of the
  sample text (the '*O1'/'E1' markers the rest of the program later
  scans for) via CARDS4 and echoes it with FILE PRINT / PUT.

  Adaptation for this bundle:
    - the sample text is a short excerpt of the repo's own lines.txt /
      lines.pdf content (the '*O1 XY 333' / 'E1 1111' pair that the
      README's worked example is built around), trimmed to a few lines
      so the captured run stays small
    - the output path is relative ("lines.pdf") instead of
      "d:/pdf/lines.pdf"
    - the %utlfkil() file-delete-if-exists macro call that precedes
      this step in the source (housekeeping for a repeated local run)
      is not needed for a fresh run and is omitted
  Everything else -- the ODS PDF destination, the fixed-width
  DATA _null_ / FILE PRINT / CARDS4 read loop -- is unmodified from
  the source script.
-------------------------------------------------------------------*/

ods pdf file="lines.pdf" style=minimal;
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
;;;;
run;

ods pdf close;
