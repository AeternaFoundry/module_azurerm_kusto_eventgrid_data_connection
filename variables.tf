variable "kusto_eventgrid_data_connections" {
  description = <<EOT
Map of kusto_eventgrid_data_connections, attributes below
Required:
    - cluster_name
    - database_name
    - eventhub_consumer_group_name
    - eventhub_id
    - location
    - name
    - resource_group_name
    - storage_account_id
Optional:
    - blob_storage_event_type
    - data_format
    - database_routing_type
    - eventgrid_event_subscription_id
    - managed_identity_id
    - mapping_rule_name
    - skip_first_record
    - table_name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cluster_name                    = string
    database_name                   = string
    eventhub_consumer_group_name    = string
    eventhub_id                     = string
    location                        = string
    name                            = string
    resource_group_name             = string
    storage_account_id              = string
    blob_storage_event_type         = optional(string)
    data_format                     = optional(string)
    database_routing_type           = optional(string)
    eventgrid_event_subscription_id = optional(string)
    managed_identity_id             = optional(string)
    mapping_rule_name               = optional(string)
    skip_first_record               = optional(bool)
    table_name                      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        (!can(regex("^[\\s]+$", v.name))) && (can(regex("^[a-zA-Z0-9\\s.-]+$", v.name))) && (length(v.name) >= 0 && length(v.name) <= 40)
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain letters, digits, whitespaces, dashes and dots; must be between 0 and 40 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        (can(regex("^[a-z][a-z0-9\\-]+$", v.cluster_name))) && (length(v.cluster_name) >= 4 && length(v.cluster_name) <= 22)
      )
    ])
    error_message = "all of: must begin with a letter and may only contain alphanumeric characters; must be between 4 and 22 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        (!can(regex("^[\\s]+$", v.database_name))) && (can(regex("^[a-zA-Z0-9\\s._-]+$", v.database_name))) && (length(v.database_name) >= 0 && length(v.database_name) <= 260)
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain alphanumeric characters, whitespaces, dashes, underscores and dots; must be between 0 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.eventhub_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        (can(regex("^[a-zA-Z0-9]([-._a-zA-Z0-9]{0,48}[a-zA-Z0-9])?$", v.eventhub_consumer_group_name))) || (contains(["$Default"], v.eventhub_consumer_group_name))
      )
    ])
    error_message = "any of: The consumer group name can contain only letters, numbers, periods (.), hyphens (-),and underscores (_), up to 50 characters, and it must begin and end with a letter or number.; must be one of: \"$Default\""
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        v.blob_storage_event_type == null || (contains(["Microsoft.Storage.BlobCreated", "Microsoft.Storage.BlobRenamed"], v.blob_storage_event_type))
      )
    ])
    error_message = "must be one of: \"Microsoft.Storage.BlobCreated\", \"Microsoft.Storage.BlobRenamed\""
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        v.table_name == null || ((!can(regex("^[\\s]+$", v.table_name))) && (can(regex("^[a-zA-Z0-9_\\s.-]+$", v.table_name))) && (length(v.table_name) >= 0 && length(v.table_name) <= 1024))
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain letters, digits, underscores, spaces, dashes and dots; must be between 0 and 1024 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        v.mapping_rule_name == null || ((!can(regex("^[\\s]+$", v.mapping_rule_name))) && (can(regex("^[a-zA-Z0-9_\\s.-]+$", v.mapping_rule_name))) && (length(v.mapping_rule_name) >= 0 && length(v.mapping_rule_name) <= 1024))
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain letters, digits, underscores, spaces, dashes and dots; must be between 0 and 1024 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        v.data_format == null || (contains(["APACHEAVRO", "AVRO", "CSV", "JSON", "MULTIJSON", "ORC", "PARQUET", "PSV", "RAW", "SCSV", "SINGLEJSON", "SOHSV", "TSV", "TSVE", "TXT", "W3CLOGFILE"], v.data_format))
      )
    ])
    error_message = "must be one of: \"APACHEAVRO\", \"AVRO\", \"CSV\", \"JSON\", \"MULTIJSON\", \"ORC\", \"PARQUET\", \"PSV\", \"RAW\", \"SCSV\", \"SINGLEJSON\", \"SOHSV\", \"TSV\", \"TSVE\", \"TXT\", \"W3CLOGFILE\""
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        v.database_routing_type == null || (contains(["Multi", "Single"], v.database_routing_type))
      )
    ])
    error_message = "must be one of: \"Multi\", \"Single\""
  }
  validation {
    condition = alltrue([
      for k, v in var.kusto_eventgrid_data_connections : (
        v.managed_identity_id == null || ((can(regex("^(/[^/]+/[^/]+)+$", v.managed_identity_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.managed_identity_id))))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

