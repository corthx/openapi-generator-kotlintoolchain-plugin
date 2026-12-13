terraform {
  required_version = ">=1.9, <2.0.0"

  backend "http" {}

  required_providers {
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "~> 19.6"
    }
  }
}

locals {
  project = "corthx/openapi-generator-kotlintoolchain-plugin"
}

provider "gitlab" {
  base_url = "https://gitlab.com"
}

module "project_settings" {
  source  = "gitlab.com/corthx/project-settings/gitlab"
  version = "0.0.10"

  project           = local.project
  name              = "openapi-generator-kotlintoolchain-plugin"
  description       = "[Kotlin Toolchain](https://kotlin-toolchain.org/latest/) plugin for [OpenAPI Generator](https://openapi-generator.tech). Wires the existing OpenAPI Generator tool into a ready to use plugin so Kotlin projects using Kotlin Toolchain can generate API clients, servers, and models from OpenAPI specs out of the box without additional workflow."
  topics            = ["amper", "java", "kotlin", "kotlin-toolchain", "openapi", "openapi-generator"]
  visibility_level  = "public"
  mr_title_template = "<type>: %%{issue_title} #%%{issue_id}"
  standard_badges   = ["pipeline", "release"]

  features = {
    forking  = "enabled"
    releases = "enabled"
  }
}
