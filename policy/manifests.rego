# The published manifests update from this fork: an upstream merge must not point them back (FORK.md).
package main

import rego.v1

fork := "https://raw.githubusercontent.com/fernquay/seanime-suwayomi/main/dist/"

deny contains msg if {
	some url in array.concat([object.get(input, "manifestURI", fork)], object.get(input, "urls", []))
	not startswith(url, fork)
	msg := sprintf("%s does not point at this fork: set REPO in build.js, then run node build.js", [url])
}
