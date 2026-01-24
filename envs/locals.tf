# /************************************************************
# Common
# ************************************************************/
locals {
  common_defined_tags = {
    format("%s.%s", oci_identity_tag_namespace.common.name, oci_identity_tag_default.key_env.tag_definition_name)                = "prd"
    format("%s.%s", oci_identity_tag_namespace.common.name, oci_identity_tag_default.key_managedbyterraform.tag_definition_name) = "true"
  }
}

/************************************************************
OCI CLI add config file
************************************************************/
resource "local_file" "oci_cli_config" {
  filename = "${path.module}/.settings/oci_cli_config"
  content  = <<EOF
# >>> terraform:oci-cli-config START
[FIZZBUZZ]
user=${oci_identity_domains_user.this.ocid}
fingerprint=${oci_identity_domains_api_key.this.fingerprint}
tenancy=${var.tenancy_ocid}
region=ap-tokyo-1
key_file=${abspath(path.module)}/.key/api_private.pem
# <<< terraform:oci-cli-config END
EOF
}