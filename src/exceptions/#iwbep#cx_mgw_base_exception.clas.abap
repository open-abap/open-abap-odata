CLASS /iwbep/cx_mgw_base_exception DEFINITION INHERITING FROM cx_static_check PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_t100_message.

    TYPES ty_exception_category TYPE c LENGTH 30.

    DATA message_container      TYPE REF TO /iwbep/if_message_container.
    DATA http_status_code       TYPE /iwbep/mgw_http_status_code.
    DATA http_header_parameters TYPE /iwbep/t_mgw_name_value_pair.
* SAP types it /IWBEP/MGW_SAP_NOTE_ID, NUMC 10
    DATA sap_note_id            TYPE n LENGTH 10.
    DATA msg_code               TYPE string.
    DATA exception_category     TYPE ty_exception_category.

    METHODS constructor
      IMPORTING
        textid                 LIKE if_t100_message=>t100key OPTIONAL
        previous               LIKE previous OPTIONAL
        message_container      TYPE REF TO /iwbep/if_message_container OPTIONAL
        http_status_code       TYPE /iwbep/mgw_http_status_code OPTIONAL
        http_header_parameters TYPE /iwbep/t_mgw_name_value_pair OPTIONAL
        sap_note_id            TYPE clike OPTIONAL
        msg_code               TYPE string OPTIONAL
        exception_category     TYPE ty_exception_category OPTIONAL.
ENDCLASS.

CLASS /iwbep/cx_mgw_base_exception IMPLEMENTATION.

  METHOD constructor.
    super->constructor( previous = previous ).
    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.
    me->message_container      = message_container.
    me->http_status_code       = http_status_code.
    me->http_header_parameters = http_header_parameters.
    me->sap_note_id            = sap_note_id.
    me->msg_code               = msg_code.
    me->exception_category     = exception_category.
  ENDMETHOD.

ENDCLASS.
