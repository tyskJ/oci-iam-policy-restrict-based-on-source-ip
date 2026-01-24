/************************************************************
Compartment - workload
************************************************************/
resource "oci_identity_compartment" "workload" {
  compartment_id = var.tenancy_ocid
  name           = "oci-iam-policy-restrict-based-on-source-ip"
  description    = "For OCI IAM Policy Restrict Based On Source IP"
  enable_delete  = true
}