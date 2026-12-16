variable "stream_analytics_stream_input_iothubs" {
  description = <<EOT
Map of stream_analytics_stream_input_iothubs, attributes below
Required:
    - endpoint
    - eventhub_consumer_group_name
    - iothub_namespace
    - name
    - resource_group_name
    - shared_access_policy_key (or both of the two fields below)
    - shared_access_policy_key_key_vault_id (with shared_access_policy_key_key_vault_secret_name, reads shared_access_policy_key from Key Vault instead)
    - shared_access_policy_key_key_vault_secret_name (with shared_access_policy_key_key_vault_id, reads shared_access_policy_key from Key Vault instead)
    - shared_access_policy_name
    - stream_analytics_job_name
    - serialization (block):
        - encoding (optional)
        - field_delimiter (optional)
        - type (required)
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    endpoint                                       = string
    eventhub_consumer_group_name                   = string
    iothub_namespace                               = string
    name                                           = string
    resource_group_name                            = string
    shared_access_policy_key                       = optional(string)
    shared_access_policy_key_key_vault_id          = optional(string)
    shared_access_policy_key_key_vault_secret_name = optional(string)
    shared_access_policy_name                      = string
    stream_analytics_job_name                      = string
    serialization = object({
      encoding        = optional(string)
      field_delimiter = optional(string)
      type            = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        v.shared_access_policy_key != null || (v.shared_access_policy_key_key_vault_id != null && v.shared_access_policy_key_key_vault_secret_name != null)
      )
    ])
    error_message = "must set shared_access_policy_key, or both shared_access_policy_key_key_vault_id and shared_access_policy_key_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        (v.shared_access_policy_key_key_vault_id == null) == (v.shared_access_policy_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both shared_access_policy_key_key_vault_id and shared_access_policy_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        length(v.stream_analytics_job_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        length(v.endpoint) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        length(v.iothub_namespace) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        length(v.eventhub_consumer_group_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        v.shared_access_policy_key == null || (length(v.shared_access_policy_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        length(v.shared_access_policy_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        contains(["Avro", "Csv", "Json"], v.serialization.type)
      )
    ])
    error_message = "must be one of: \"Avro\", \"Csv\", \"Json\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        v.serialization.field_delimiter == null || (contains([" ", ",", "\t", "|", ";"], v.serialization.field_delimiter))
      )
    ])
    error_message = "must be one of: \" \", \",\", \"\\t\", \"|\", \";\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_iothubs : (
        v.serialization.encoding == null || (contains(["UTF8"], v.serialization.encoding))
      )
    ])
    error_message = "must be one of: \"UTF8\""
  }
}

