From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: COSMIC - Remove dependencies that were dropped by upstream.
Date: Sat, 11 Apr 2026 03:48:36 +0000
Message-ID: <508830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508830
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the title suggests, for all COSMIC packages, ensure that we only depend on derivations that we actually require. Remove ones that neither we nor upstream requires.

Spring cleaning of dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508830
