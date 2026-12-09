CLASS /iwbep/cx_mgw_busi_exception DEFINITION INHERITING FROM /iwbep/cx_mgw_base_exception PUBLIC.
  PUBLIC SECTION.
    CONSTANTS: BEGIN OF business_error,
                 msgid TYPE symsgid VALUE '/IWBEP/CM_MGW_RT',
                 msgno TYPE symsgno VALUE '022',
                 attr1 TYPE scx_attrname VALUE 'MESSAGE',
                 attr2 TYPE scx_attrname VALUE '',
                 attr3 TYPE scx_attrname VALUE '',
                 attr4 TYPE scx_attrname VALUE '',
               END OF business_error.

    CONSTANTS: BEGIN OF business_error_unlimited,
                 msgid TYPE symsgid VALUE '/IWBEP/CM_MGW_RT',
                 msgno TYPE symsgno VALUE '022',
                 attr1 TYPE scx_attrname VALUE 'MESSAGE_UNLIMITED',
                 attr2 TYPE scx_attrname VALUE '',
                 attr3 TYPE scx_attrname VALUE '',
                 attr4 TYPE scx_attrname VALUE '',
               END OF business_error_unlimited.

    CONSTANTS: BEGIN OF resource_not_found,
                 msgid TYPE symsgid VALUE '/IWBEP/CM_MGW_RT',
                 msgno TYPE symsgno VALUE '020',
                 attr1 TYPE scx_attrname VALUE 'ENTITY_TYPE',
                 attr2 TYPE scx_attrname VALUE '',
                 attr3 TYPE scx_attrname VALUE '',
                 attr4 TYPE scx_attrname VALUE '',
               END OF resource_not_found.

    CONSTANTS: BEGIN OF gcs_http_status_codes,
                 bad_request            TYPE /iwbep/mgw_http_status_code VALUE '400',
                 forbidden              TYPE /iwbep/mgw_http_status_code VALUE '403',
                 not_found              TYPE /iwbep/mgw_http_status_code VALUE '404',
                 method_not_allowed     TYPE /iwbep/mgw_http_status_code VALUE '405',
                 not_acceptable         TYPE /iwbep/mgw_http_status_code VALUE '406',
                 conflict               TYPE /iwbep/mgw_http_status_code VALUE '409',
                 gone                   TYPE /iwbep/mgw_http_status_code VALUE '410',
                 precondition_failed    TYPE /iwbep/mgw_http_status_code VALUE '412',
                 unsupported_media_type TYPE /iwbep/mgw_http_status_code VALUE '415',
                 failed_dependency      TYPE /iwbep/mgw_http_status_code VALUE '424',
                 unprocessable_entity   TYPE /iwbep/mgw_http_status_code VALUE '422',
                 locked                 TYPE /iwbep/mgw_http_status_code VALUE '423',
                 precondition_required  TYPE /iwbep/mgw_http_status_code VALUE '428',
               END OF gcs_http_status_codes.

    DATA message           TYPE string READ-ONLY.
    DATA message_unlimited TYPE string READ-ONLY.
    DATA entity_type       TYPE string.
    DATA filter_param      TYPE string.
* number of the operation in a changeset
    DATA operation_no      TYPE i.

    METHODS constructor
      IMPORTING
        textid                 LIKE if_t100_message=>t100key OPTIONAL
        previous               LIKE previous OPTIONAL
        message_container      TYPE REF TO /iwbep/if_message_container OPTIONAL
        http_status_code       TYPE /iwbep/mgw_http_status_code OPTIONAL
        http_header_parameters TYPE /iwbep/t_mgw_name_value_pair OPTIONAL
        sap_note_id            TYPE clike OPTIONAL
        msg_code               TYPE string OPTIONAL
        exception_category     TYPE ty_exception_category OPTIONAL
        entity_type            TYPE string OPTIONAL
        message                TYPE clike OPTIONAL
        message_unlimited      TYPE string OPTIONAL
        filter_param           TYPE string OPTIONAL
        operation_no           TYPE i OPTIONAL.
ENDCLASS.

CLASS /iwbep/cx_mgw_busi_exception IMPLEMENTATION.

  METHOD constructor.
    DATA ls_textid LIKE textid.

    ls_textid = textid.
    IF ls_textid IS INITIAL.
      ls_textid = business_error.
    ENDIF.
    super->constructor( textid                 = ls_textid
                        previous               = previous
                        message_container      = message_container
                        http_status_code       = http_status_code
                        http_header_parameters = http_header_parameters
                        sap_note_id            = sap_note_id
                        msg_code               = msg_code
                        exception_category     = exception_category ).
    me->entity_type       = entity_type.
    me->message           = message.
    me->message_unlimited = message_unlimited.
    me->filter_param      = filter_param.
    me->operation_no      = operation_no.
  ENDMETHOD.

ENDCLASS.
