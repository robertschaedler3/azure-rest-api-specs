import "@typespec/rest";
import "@typespec/http";
import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";

using TypeSpec.Rest;
using TypeSpec.Http;
using Azure.Core;
using Azure.ResourceManager;

namespace Microsoft.GuestConfiguration;

/** Firmware inventory details for the device. */
#suppress "@azure-tools/typespec-azure-resource-manager/arm-resource-provisioning-state" "This read-only inventory resource does not expose provisioning state."
model FirmwareResourceProperties {
  /** Unique identifier of the firmware resource. */
  @visibility(Lifecycle.Read)
  firmwareClass: string;

  /** Current version of the firmware resource. Larger numeric values indicate newer releases. */
  @visibility(Lifecycle.Read)
  firmwareVersion?: int32;

  /** Lowest firmware version supported for rollback on this system/device. */
  @visibility(Lifecycle.Read)
  lowestSupportedVersion?: int32;

  /** Flags that describe firmware update behavior. */
  @visibility(Lifecycle.Read)
  capsuleFlags?: int32;

}

/** Inventory details about the device, including firmware and platform metadata. */
#suppress "@azure-tools/typespec-azure-resource-manager/arm-resource-provisioning-state" "This read-only inventory resource does not expose provisioning state."
model DeviceInformation {
  /** Manufacturer name of the device. */
  @visibility(Lifecycle.Read)
  manufacturer?: string;

  /** Product or model name of the device. */
  @visibility(Lifecycle.Read)
  productName?: string;

  /** BIOS version string for the device. This value is free-form and may contain core and OEM version information. */
  @visibility(Lifecycle.Read)
  biosVersion?: string;

  /** BIOS release date string in mm/dd/yy or mm/dd/yyyy format. If a 2-digit year is provided, it represents 19yy. */
  @visibility(Lifecycle.Read)
  biosReleaseDate?: string;

}
