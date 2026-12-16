variable "public_ips" {
  description = <<EOT
Map of public_ips, attributes below
Required:
    - allocation_method
    - location
    - name
    - resource_group_name
Optional:
    - ddos_protection_mode
    - ddos_protection_plan_id
    - domain_name_label
    - domain_name_label_scope
    - edge_zone
    - idle_timeout_in_minutes
    - ip_tags
    - ip_version
    - public_ip_prefix_id
    - reverse_fqdn
    - sku
    - sku_tier
    - tags
    - zones
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    allocation_method       = string
    location                = string
    name                    = string
    resource_group_name     = string
    ddos_protection_mode    = optional(string)
    ddos_protection_plan_id = optional(string)
    domain_name_label       = optional(string)
    domain_name_label_scope = optional(string)
    edge_zone               = optional(string)
    idle_timeout_in_minutes = optional(number)
    ip_tags                 = optional(map(string))
    ip_version              = optional(string)
    public_ip_prefix_id     = optional(string)
    reverse_fqdn            = optional(string)
    sku                     = optional(string)
    sku_tier                = optional(string)
    tags                    = optional(map(string))
    zones                   = optional(set(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        contains(["Dynamic", "Static"], v.allocation_method)
      )
    ])
    error_message = "must be one of: \"Dynamic\", \"Static\""
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.ddos_protection_mode == null || (contains(["Disabled", "Enabled", "VirtualNetworkInherited"], v.ddos_protection_mode))
      )
    ])
    error_message = "must be one of: \"Disabled\", \"Enabled\", \"VirtualNetworkInherited\""
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.ddos_protection_plan_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.ddos_protection_plan_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.edge_zone == null || (length(v.edge_zone) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.ip_version == null || (contains(["IPv4", "IPv6"], v.ip_version))
      )
    ])
    error_message = "must be one of: \"IPv4\", \"IPv6\""
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.sku == null || (contains(["Basic", "Standard", "StandardV2"], v.sku))
      )
    ])
    error_message = "must be one of: \"Basic\", \"Standard\", \"StandardV2\""
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.sku_tier == null || (contains(["Global", "Regional"], v.sku_tier))
      )
    ])
    error_message = "must be one of: \"Global\", \"Regional\""
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.idle_timeout_in_minutes == null || (v.idle_timeout_in_minutes >= 4 && v.idle_timeout_in_minutes <= 30)
      )
    ])
    error_message = "must be between 4 and 30"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.domain_name_label == null || (can(regex("^[a-z][a-z0-9-]{1,61}[a-z0-9]$", v.domain_name_label)))
      )
    ])
    error_message = "must contain only lowercase alphanumeric characters, numbers and hyphens. It must start with a letter, end only with a number or letter and not exceed 63 characters in length"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.domain_name_label_scope == null || (contains(["NoReuse", "ResourceGroupReuse", "SubscriptionReuse", "TenantReuse"], v.domain_name_label_scope))
      )
    ])
    error_message = "must be one of: \"NoReuse\", \"ResourceGroupReuse\", \"SubscriptionReuse\", \"TenantReuse\""
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.public_ip_prefix_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.public_ip_prefix_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.zones == null || (alltrue([for x in v.zones : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.public_ips : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

