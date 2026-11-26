// Package main provides the command line app for reading the unique machine id of most OSs.
//
// Usage: machineid [options]
//
// Options:
//
//	--appid    <AppID>    Protect machine id by hashing it together with an app id.
//
// Try:
//
//	machineid
//	machineid --appid MyAppID
package main

import (
	"flag"
	"fmt"
	"log"

	"github.com/shantanoo/machineid"
)

const usageStr = `
Usage: machineid [options]

Options:
  --id       <ID>       Machine id. Optional.
  --appid    <AppID>    Protect machine id by hashing it together with an app id. Mandatory if --id is passed.

Try:
  machineid
  machineid --appid MyAppID
`

func usage() {
	log.Fatalln(usageStr)
}

func main() {
	var appID string
	var id string
	flag.StringVar(&appID, "appid", "", "Protect machine id by hashing it together with an app id. Mandatory if --id is passed.")
	flag.StringVar(&id, "id", "", "Machine id. Optional.")

	log.SetFlags(0)
	// flag.Usage = usage
	flag.Parse()

	var ret string
	var err error
	switch {
	case id != "" && appID != "":
		ret, err = machineid.ProtectedID(appID, id)
	case id != "" && appID == "":
		err = fmt.Errorf("Missing appID")
	case id == "" && appID != "":
		ret, err = machineid.ProtectedID(appID, "")
	case id == "" && appID == "":
		ret, err = machineid.ID()

	}
	if err != nil {
		log.Fatalf("Failed to read machine id with error: %s\n", err)
	}
	fmt.Println(ret)
}
