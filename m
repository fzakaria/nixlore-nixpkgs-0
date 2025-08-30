From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.sitemap: add maintainer mpscholten
Date: Sat, 30 Aug 2025 18:27:05 +0000
Message-ID: <438695.patch.1f8f6612c106@nixpkgs.nixlore.dev>
In-Reply-To: <438695@nixpkgs.nixlore.dev>
References: <438695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438695/commits/1f8f6612c106533271a6b3f9c75d775f4f5e9b83
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 17c78af1b3b7..ceee0bd7dd19 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -385,6 +385,7 @@ package-maintainers:
     - warp-systemd
     - amazonka
     - libssh2
+    - sitemap
   ncfavier:
     - Agda
     - irc-client
