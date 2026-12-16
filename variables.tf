variable "ip_group_cidrs" {
  description = <<EOT
Map of ip_group_cidrs, attributes below
Required:
    - cidr
    - ip_group_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    cidr        = string
    ip_group_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.ip_group_cidrs : (
        can(regex("^(/[^/]+/[^/]+)+$", v.ip_group_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.ip_group_cidrs : (
        length(v.cidr) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

