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
      CASE strand+index(1).
        WHEN 'G'.
          CONCATENATE result 'C' INTO result.
        WHEN 'C'.
          CONCATENATE result 'G' INTO result.
        WHEN 'T'.
          CONCATENATE result 'A' INTO result.
        WHEN 'A'.
          CONCATENATE result 'U' INTO result.
      ENDCASE.
      ADD 1 TO index.
    ENDWHILE.
  ENDMETHOD.

ENDCLASS.
