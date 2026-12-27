// Example: credentials come from HITECHCLOUD_LEGALDOCS_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	legaldocs "github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/go"
)

func main() {
	client, err := legaldocs.NewClient(legaldocs.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Documents.ListDocuments(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
