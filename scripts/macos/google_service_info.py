#!/usr/bin/env python3
"""Writes macos/Runner/GoogleService-Info.plist from the macOS block of
lib/firebase_options.dart.

The plist is gitignored but the Xcode project bundles it, so CI makes it
from the options file it already gets from a secret.

Usage: google_service_info.py <firebase_options.dart> <out.plist>
"""
import plistlib
import re
import sys

options_path, out_path = sys.argv[1], sys.argv[2]
source = open(options_path, encoding="utf-8").read()

block = re.search(
    r"static const FirebaseOptions macos = FirebaseOptions\((.*?)\);",
    source,
    re.S,
)
if not block:
    sys.exit("No macos FirebaseOptions in " + options_path)
fields = dict(re.findall(r"(\w+):\s*'([^']*)'", block.group(1)))

required = ["apiKey", "appId", "messagingSenderId", "projectId", "iosBundleId"]
missing = [name for name in required if not fields.get(name)]
if missing:
    sys.exit("macos FirebaseOptions lacks: " + ", ".join(missing))

plist = {
    "API_KEY": fields["apiKey"],
    "GCM_SENDER_ID": fields["messagingSenderId"],
    "PLIST_VERSION": "1",
    "BUNDLE_ID": fields["iosBundleId"],
    "PROJECT_ID": fields["projectId"],
    "IS_ADS_ENABLED": False,
    "IS_ANALYTICS_ENABLED": False,
    "IS_APPINVITE_ENABLED": True,
    "IS_GCM_ENABLED": True,
    "IS_SIGNIN_ENABLED": True,
    "GOOGLE_APP_ID": fields["appId"],
}
if fields.get("storageBucket"):
    plist["STORAGE_BUCKET"] = fields["storageBucket"]

with open(out_path, "wb") as out:
    plistlib.dump(plist, out)
