// Example: credentials come from HITECHCLOUD_LEGALDOCS_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-legaldocs-kotlin:0.2.1.
package vn.hitechcloud.kotlin.legaldocs.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.legaldocs.ApiException
import vn.hitechcloud.kotlin.legaldocs.Legaldocs

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Legaldocs()
        try {
            val result = client.documents.listDocuments()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
