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

/** Device information singleton resource. */
#suppress "@azure-tools/typespec-azure-resource-manager/arm-resource-name-pattern" "Singleton resources use a fixed name."
@singleton("default")
model DeviceInfo is ProxyResource<DeviceInformation> {
  /** The singleton resource name. */
  @segment("deviceInformation")
  @key
  @visibility(Lifecycle.Read)
  @path
  name: "default";
}

@armResourceOperations
interface DeviceInfoResources {
  /** Gets the device information singleton resource. */
  get is ArmResourceRead<DeviceInfo>;
}
