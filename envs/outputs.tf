output "check_command" {
  value = "oci iam policy list -c ${oci_identity_compartment.workload.id}"
}