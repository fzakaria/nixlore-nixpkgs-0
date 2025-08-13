From: "Roshan Jossy" <roshanjossey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: use GitHub markdown formatting for note in readme
Date: Wed, 13 Aug 2025 21:53:23 +0000
Message-ID: <433503.patch.76aefe30fff9@nixpkgs.nixlore.dev>
In-Reply-To: <433503@nixpkgs.nixlore.dev>
References: <433503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433503/commits/76aefe30fff9ec347c280d402a2871f4ea7bfbd1
X-GitHub-Login: Roshanjossey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/README.md b/README.md
index 9d4067b43e91..1594a23434c6 100644
--- a/README.md
+++ b/README.md
@@ -79,7 +79,7 @@ You can donate to the NixOS foundation through [SEPA bank transfers](https://nix
 
 Nixpkgs is licensed under the [MIT License](COPYING).
 
-Note:
-MIT license does not apply to the packages built by Nixpkgs, merely to the files in this repository (the Nix expressions, build scripts, NixOS modules, etc.).
+> [!Note]
+> MIT license does not apply to the packages built by Nixpkgs, merely to the files in this repository (the Nix expressions, build scripts, NixOS modules, etc.).
 It also might not apply to patches included in Nixpkgs, which may be derivative works of the packages to which they apply.
 The aforementioned artifacts are all covered by the licenses of the respective packages.
