From: "Timo Arlt" <2300709+toXel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add toXel
Date: Sun, 15 Feb 2026 22:27:27 +0000
Message-ID: <490847.patch.30f5f294a00c@nixpkgs.nixlore.dev>
In-Reply-To: <490847@nixpkgs.nixlore.dev>
References: <490847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490847/commits/30f5f294a00cf4ce8ede6a352cd6306e822b472b
X-GitHub-Login: toXel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2f8159252b10..432e81e5bbca 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27174,6 +27174,11 @@
     github = "vtourneur";
     githubId = 48284424;
   };
+  toXel = {
+    name = "Timo Arlt";
+    github = "toXel";
+    githubId = 2300709;
+  };
   ToxicFrog = {
     email = "toxicfrog@ancilla.ca";
     github = "ToxicFrog";
