From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] nixos-vars: remove ruff config (?)
Date: Wed, 29 Jul 2026 18:52:18 +0000
Message-ID: <547171.patch.6017235f03ff@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/6017235f03ffa224a57be57476537beeac197317
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/ruff.toml | 4 ----
 1 file changed, 4 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/ruff.toml

diff --git a/pkgs/by-name/ni/nixos-vars/ruff.toml b/pkgs/by-name/ni/nixos-vars/ruff.toml
deleted file mode 100644
index 749f912420c2..000000000000
--- a/pkgs/by-name/ni/nixos-vars/ruff.toml
+++ /dev/null
@@ -1,4 +0,0 @@
-line-length = 80
-
-[format]
-indent-style = "tab"
