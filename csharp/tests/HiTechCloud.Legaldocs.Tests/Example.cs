// Example (not a test): credentials come from HITECHCLOUD_LEGALDOCS_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.Legaldocs;

namespace HiTechCloud.Legaldocs.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new LegaldocsClient();
            try
            {
                Console.WriteLine(await client.Documents.ListDocumentsAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
