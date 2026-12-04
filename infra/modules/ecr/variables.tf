variable "repositories" {
  type = list(string)
}

variable "force_delete" {
  type    = bool
  default = true
}
