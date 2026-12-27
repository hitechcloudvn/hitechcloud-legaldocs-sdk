// Example: credentials come from HITECHCLOUD_LEGALDOCS_KEY.
// Run: swift run HiTechCloudLegaldocsExample
import Foundation
import HiTechCloudLegaldocs

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Legaldocs()
            let result = try await client.documents.listDocuments()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
