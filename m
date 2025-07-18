From: "Fabian Kammel" <fabian@kammel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add datosh
Date: Fri, 18 Jul 2025 21:14:34 +0000
Message-ID: <426493.patch.bc661b67431e@nixpkgs.nixlore.dev>
In-Reply-To: <426493@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493/commits/bc661b67431ebfb167e3078ef5d5d719df37865e
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fabian Kammel <fabian@kammel.dev>
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a07d0e41b379..c07676f4b3ff 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5859,6 +5859,12 @@
       { fingerprint = "E8F9 0B80 908E 723D 0EDF  0916 5803 CDA5 9C26 A96A"; }
     ];
   };
+  datosh = {
+    email = "fabian@kammel.dev";
+    github = "datosh";
+    githubId = 6423339;
+    name = "Fabian Kammel";
+  };
   dav-wolff = {
     email = "nixpkgs@dav.dev";
     github = "dav-wolff";
