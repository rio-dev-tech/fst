variable "vcs_repo_url" {
  description = "VCS repository URL (e.g., GitHub repo URL)"
  type        = string
}

variable "module_tag_prefix" {
  description = "Prefix for module tags in the VCS repository"
  type        = string
  default     = "module-v"
}

variable "source_directory" {
  description = "Path to the module's source directory in the repository"
  type        = string
}

variable "version" {
  description = "Version of the module"
  type        = string
  default     = "1.0.0"
}

output "module_source_reference" {
  value       = "${var.vcs_repo_url}//${var.source_directory}?ref=${var.module_tag_prefix}${var.version}"
  description = "Reference string to use this module"
}