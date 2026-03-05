import "@typespec/rest";
import "@typespec/http";
import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";
import "./models.tsp";

using TypeSpec.Rest;
using TypeSpec.Http;
using Azure.Core;
using Azure.ResourceManager;

namespace Microsoft.GuestConfiguration;

/** Firmware inventory resource. */
model FirmwareResource is ProxyResource<FirmwareResourceProperties> {
  /** The firmware resource name. This value matches the firmware class GUID. */
  @key
  @segment("firmwareResources")
  @path
  @pattern("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$")
  name: string;
}

@armResourceOperations
interface FirmwareResources {
  /** Gets a firmware inventory resource by name. */
  get is ArmResourceRead<FirmwareResource>;

  /** Lists firmware inventory resources by resource group. */
  listByResourceGroup is ArmResourceListByParent<FirmwareResource>;

  /** Lists firmware inventory resources by subscription. */
  listBySubscription is ArmListBySubscription<FirmwareResource>;
}
