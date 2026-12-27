// Example: credentials come from HITECHCLOUD_LEGALDOCS_KEY.
import { Legaldocs, ApiError } from "../src";

export async function main(): Promise<void> {
  const client = new Legaldocs();
  const result = await client.documents.listDocuments();
  console.log(JSON.stringify(result, null, 2));
}

if (require.main === module) {
  main().catch((error: unknown) => {
    if (error instanceof ApiError) console.error(`HTTP ${error.status} ${error.code ?? ""}: ${error.message}`);
    else console.error(error);
    process.exitCode = 1;
  });
}
