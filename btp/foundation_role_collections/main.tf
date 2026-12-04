# --------------------------------
# Role Definitions and Mapping
# --------------------------------
locals {
  role_definitions = {
    auditlog_management_auditor = {
      name          = "Auditlog_Auditor"
      app_id        = "auditlog-management!b1187"
      template_name = "Auditlog_Auditor"
    }

    auditlog_viewer_auditor = {
      name          = "Auditlog_Auditor"
      app_id        = "auditlog-viewer-initial-content!t1187"
      template_name = "Auditlog_Auditor"
    }

    subaccount_admin = {
      name          = "Subaccount Admin"
      app_id        = "cis-local!b4"
      template_name = "Subaccount_Admin"
    }

    subaccount_viewer = {
      name          = "Subaccount Viewer"
      app_id        = "cis-local!b4"
      template_name = "Subaccount_Viewer"
    }

    cloud_connector_administrator = {
      name          = "Cloud Connector Administrator"
      app_id        = "connectivity!b7"
      template_name = "Cloud_Connector_Administrator"
    }

    cloud_connector_auditor = {
      name          = "Cloud Connector Auditor"
      app_id        = "connectivity!b7"
      template_name = "Cloud_Connector_Auditor"
    }

    destination_administrator = {
      name          = "Destination Administrator"
      app_id        = "destination-xsappname!b62"
      template_name = "Destination_Administrator"
    }

    destination_viewer = {
      name          = "Destination Viewer"
      app_id        = "destination-xsappname!b62"
      template_name = "Destination_Viewer"
    }

    subaccount_service_administrator = {
      name          = "Subaccount Service Administrator"
      app_id        = "service-manager!b1476"
      template_name = "Subaccount_Service_Administrator"
    }

    subaccount_service_auditor = {
      name          = "Subaccount Service Auditor"
      app_id        = "service-manager!b1476"
      template_name = "Subaccount_Service_Auditor"
    }

    user_role_administrator = {
      name          = "User and Role Administrator"
      app_id        = "xsuaa!t8"
      template_name = "xsuaa_admin"
    }

    user_role_auditor = {
      name          = "User and Role Auditor"
      app_id        = "xsuaa!t8"
      template_name = "xsuaa_auditor"
    }
  }

  roles = {
    for key, definition in local.role_definitions :
    key => {
      name                 = definition.name
      role_template_app_id = definition.app_id
      role_template_name   = definition.template_name
    }
  }
}

# --------------------------------
# Subaccount Administrator
# --------------------------------
resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_C_Administrator" {
  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_C_Administrator"
  description   = "Administrative access to the subaccount: Manage destination configurations, certificates, and subaccount trust via the Destination editor in the SAP BTP cockpit. Read-write authorizations for trusted identity providers, role collections, roles, and users at subaccount level. Read-write authorizations for viewing subaccount entitlements and for creating and deleting environment instances. Administrative access to service brokers and environments at subaccount level. View the data transmission tunnels used by the Cloud Connector to communicate with back-end systems. Manage apps, services, and space-scoped service brokers in a space."

  roles = [
    local.roles.cloud_connector_auditor,
    local.roles.destination_administrator,
    local.roles.subaccount_admin,
    local.roles.subaccount_service_administrator,
    local.roles.user_role_administrator
  ]
}

# --------------------------------
# Subaccount Light-Admin
# --------------------------------
resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_C_LightAdmin_DEV" {
  count = contains(["SBX", "DEV"], var.subaccount_stage) ? 1 : 0

  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_C_LightAdmin_DEV"
  description   = "Limited administrative access to the subaccount: Manage destination configurations, certificates and subaccount trust via the Destination editor in the SAP BTP cockpit. Read authorizations for trusted identity providers and users. View the data transmission tunnels used by the Cloud connector to communicate with back-end systems. Manage apps, services and space-scoped service brokers in a space. Includes read authorizations for viewing subaccount entitlement. Read-only access to service brokers and environments on a subaccount level."

  roles = [
    local.roles.cloud_connector_auditor,
    local.roles.destination_administrator,
    local.roles.subaccount_service_auditor,
    local.roles.subaccount_viewer,
    local.roles.user_role_administrator
  ]
}

resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_C_LightAdmin_QA" {
  count = contains(["SBX", "DEV", "QA"], var.subaccount_stage) ? 1 : 0

  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_C_LightAdmin_QA"
  description   = "Limited administrative access to the subaccount: Manage destination configurations, certificates and subaccount trust via the Destination editor in the SAP BTP cockpit. Read authorizations for trusted identity providers and users. View the data transmission tunnels used by the Cloud connector to communicate with back-end systems. Manage apps, services and space-scoped service brokers in a space. Includes read authorizations for viewing subaccount entitlement. Read-only access to service brokers and environments on a subaccount level."

  roles = [
    local.roles.cloud_connector_auditor,
    local.roles.destination_administrator,
    local.roles.subaccount_service_auditor,
    local.roles.subaccount_viewer,
    local.roles.user_role_auditor
  ]
}

resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_C_LightAdmin_PRD" {
  count = contains(["SBX", "DEV", "QA", "INT", "PRD"], var.subaccount_stage) ? 1 : 0

  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_C_LightAdmin_PRD"
  description   = "Limited administrative access to the subaccount: Manage destination configurations, certificates and subaccount trust via the Destination editor in the SAP BTP cockpit. Read authorizations for trusted identity providers and users. View the data transmission tunnels used by the Cloud connector to communicate with back-end systems. Manage apps, services and space-scoped service brokers in a space. Includes read authorizations for viewing subaccount entitlement. Read-only access to service brokers and environments on a subaccount level."

  roles = [
    local.roles.cloud_connector_auditor,
    local.roles.destination_administrator,
    local.roles.subaccount_service_auditor,
    local.roles.subaccount_viewer,
    local.roles.user_role_auditor
  ]
}

# --------------------------------
# Subaccount Viewer
# --------------------------------
resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_R_Viewer" {
  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_R_Viewer"
  description   = "Read-only access to the subaccount"

  roles = [
    local.roles.cloud_connector_auditor,
    local.roles.destination_viewer,
    local.roles.subaccount_service_auditor,
    local.roles.subaccount_viewer,
    local.roles.user_role_auditor
  ]
}

# --------------------------------
# Cloud Connector Administrator
# --------------------------------
resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_CloudConnector_C_Administrator" {
  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_CloudConnector_C_Administrator"
  description   = "Cloud Connector Administrator"

  roles = [
    local.roles.cloud_connector_administrator
  ]
}

# --------------------------------
# Space Developer
# --------------------------------
resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_R_Space_Developer_DEV" {
  count = contains(["SBX", "DEV"], var.subaccount_stage) ? 1 : 0

  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_R_Space_Developer_DEV"
  description   = "Read authorizations for trusted identity providers and users. View the data transmission tunnels used by the Cloud connector to communicate with back-end systems. View destination configurations, certificates and subaccount trust via the Destination editor in the SAP BTP cockpit. Read authorizations for viewing subaccount entitlements and for creating and deleting environment instances. Read-only access to service brokers and environments on a subaccount level."

  roles = [
    local.roles.cloud_connector_auditor,
    local.roles.destination_viewer,
    local.roles.subaccount_service_auditor,
    local.roles.subaccount_viewer,
    local.roles.user_role_auditor
  ]
}

resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_R_Space_Developer_QA" {
  count = contains(["SBX", "DEV", "QA"], var.subaccount_stage) ? 1 : 0

  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_R_Space_Developer_QA"
  description   = "Read authorizations for trusted identity providers and users. View the data transmission tunnels used by the Cloud connector to communicate with back-end systems. View destination configurations, certificates and subaccount trust via the Destination editor in the SAP BTP cockpit. Read authorizations for viewing subaccount entitlements and for creating and deleting environment instances. Read-only access to service brokers and environments on a subaccount level."

  roles = [
    local.roles.cloud_connector_auditor,
    local.roles.destination_viewer,
    local.roles.subaccount_service_auditor,
    local.roles.subaccount_viewer,
    local.roles.user_role_auditor
  ]
}

resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_R_Space_Developer_PRD" {
  count = contains(["SBX", "DEV", "QA", "INT", "PRD"], var.subaccount_stage) ? 1 : 0

  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_R_Space_Developer_PRD"
  description   = "View the data transmission tunnels used by the Cloud connector to communicate with back-end systems."

  roles = [
    local.roles.cloud_connector_auditor,
  ]
}

# --------------------------------
# Space Support
# --------------------------------
resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_R_Space_Support" {
  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_R_Space_Support"
  description   = "Read authorizations for trusted identity providers and users. View the data transmission tunnels used by the Cloud connector to communicate with back-end systems. View destination configurations, certificates and subaccount trust via the Destination editor in the SAP BTP cockpit. Read authorizations for viewing subaccount entitlements and for creating and deleting environment instances. Read-only access to service brokers and environments on a subaccount level."

  roles = [
    local.roles.cloud_connector_auditor,
    local.roles.destination_viewer,
    local.roles.subaccount_service_auditor,
    local.roles.subaccount_viewer,
    local.roles.user_role_auditor
  ]
}

# --------------------------------
# Audit Viewer
# --------------------------------
resource "btp_subaccount_role_collection" "TRIAL_BRC_AuditViewer_R_View" {
  subaccount_id = var.subaccount_id
  name          = "TRIAL_BRC_AuditViewer_R_View"
  description   = "Allows extension developers to deploy simple extensions."

  roles = [
    local.roles.auditlog_management_auditor,
    local.roles.auditlog_viewer_auditor
  ]
}

# --------------------------------
# User Authorization
# --------------------------------
resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_C_UserAuthorizationAdministrator" {
  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_C_UserAuthorizationAdministrator"
  description   = "Read-write authorizations for trusted identity providers, role collections, roles and users on subaccount level."

  roles = [
    local.roles.subaccount_viewer,
    local.roles.user_role_administrator
  ]
}

resource "btp_subaccount_role_collection" "TRIAL_PRC_Subaccount_R_UserAuthorizationViewer" {
  subaccount_id = var.subaccount_id
  name          = "TRIAL_PRC_Subaccount_R_UserAuthorizationViewer"
  description   = "Read authorizations for trusted identity providers, role collections, roles and users on subaccount level."

  roles = [
    local.roles.subaccount_viewer,
    local.roles.user_role_auditor
  ]
}
