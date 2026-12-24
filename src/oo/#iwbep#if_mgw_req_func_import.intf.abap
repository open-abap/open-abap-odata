INTERFACE /iwbep/if_mgw_req_func_import PUBLIC.

  METHODS get_function_import_name
    RETURNING
      VALUE(rv_function_import) TYPE /iwbep/mgw_tech_name.

ENDINTERFACE.