From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add python apify-fingerprint-datapoints package
Date: Mon, 13 Oct 2025 03:06:12 +0000
Message-ID: <451536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451536
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This package is a core dependency of [crawlee-python](https://github.com/apify/crawlee-python).

Fingerprint datapoints files collected by Apify and originally stored at https://github.com/apify/fingerprint-suite. This package contains datafiles and helper functions for getting the path to the datafiles.

https://docs.apify.com/academy/anti-scraping/techniques/fingerprinting

- Built on platform:
  - [ x] x86_64-linux

- NixOS Release Notes
  - [ x] Module addition: when adding a new NixOS module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451536
base-commit: cadc488d4a19800a83ae1f671da4aeb591bbabec
