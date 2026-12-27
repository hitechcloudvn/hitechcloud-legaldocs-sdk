# HiTechCloud Legal Docs — .NET SDK

NuGet package: `HiTechCloud.Legaldocs` (.NET 8).

```csharp
using HiTechCloud.Legaldocs;

var client = new LegaldocsClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_LEGALDOCS_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.Legaldocs.Tests`. See the repository [README](../README.md) for the full guide.
