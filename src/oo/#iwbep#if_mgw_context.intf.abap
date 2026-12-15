INTERFACE /iwbep/if_mgw_context PUBLIC.
  METHODS get_logger
    RETURNING
      VALUE(ro_logger) TYPE REF TO /iwbep/cl_cos_logger.

  METHODS get_message_container
    RETURNING
      VALUE(ro_message_container) TYPE REF TO /iwbep/if_message_container.
ENDINTERFACE.