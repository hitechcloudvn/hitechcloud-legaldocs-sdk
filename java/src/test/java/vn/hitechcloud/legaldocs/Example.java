// Example (not a test): credentials come from HITECHCLOUD_LEGALDOCS_KEY.
package vn.hitechcloud.legaldocs;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        LegaldocsClient client = LegaldocsClient.fromEnvironment();
        try {
            System.out.println(client.documents().listDocuments());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
