CLASS zcl_rna_transcription DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS
      transcribe
        IMPORTING
          strand             TYPE string
        RETURNING
          VALUE(result)      TYPE string.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_rna_transcription IMPLEMENTATION.

  METHOD transcribe.
    DATA(index) = 0.
    DATA(length) = STRLEN( strand ).
    WHILE index < length.
      result = result && SWITCH c( strand+index(1)
        WHEN 'G' THEN 'C'
        WHEN 'C' THEN 'G'
        WHEN 'T' THEN 'A'
        WHEN 'A' THEN 'U' 
      ).
      ADD 1 TO index.
    ENDWHILE.
  ENDMETHOD.

ENDCLASS.
