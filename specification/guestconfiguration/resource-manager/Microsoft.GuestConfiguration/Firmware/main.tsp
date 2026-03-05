import "@typespec/http";
import "@typespec/rest";
import "@typespec/versioning";
import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";
import "./models.tsp";
import "./FirmwareResources.tsp";
import "./DeviceInfo.tsp";

using TypeSpec.Http;
using TypeSpec.Rest;
using TypeSpec.Versioning;
using Azure.Core;
using Azure.ResourceManager;

/** Microsoft.GuestConfiguration Firmware management API. */
@armProviderNamespace
@service(#{ title: "GuestConfiguration Firmware" })
@versioned(Microsoft.GuestConfiguration.Versions)
namespace Microsoft.GuestConfiguration;

/** The available API versions. */
enum Versions {
  /** 2026-03-01-preview version */
  @armCommonTypesVersion(Azure.ResourceManager.CommonTypes.Versions.v5)
  v2026_03_01_preview: "2026-03-01-preview",
}

interface Operations extends Azure.ResourceManager.Operations {}
