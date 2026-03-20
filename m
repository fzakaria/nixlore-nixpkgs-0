From: "Marin" <git@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] standardnotes: update homepage
Date: Fri, 20 Mar 2026 17:08:09 +0000
Message-ID: <501676.patch.2087fb4770cc@nixpkgs.nixlore.dev>
In-Reply-To: <501676@nixpkgs.nixlore.dev>
References: <501676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501676/commits/2087fb4770cc12350b4e15a153463af08339b13a
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/standardnotes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/standardnotes/package.nix b/pkgs/by-name/st/standardnotes/package.nix
index 7d066391940c..f04bb2dbbbd5 100644
--- a/pkgs/by-name/st/standardnotes/package.nix
+++ b/pkgs/by-name/st/standardnotes/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation {
       Standard Notes is a private notes app that features unmatched simplicity,
       end-to-end encryption, powerful extensions, and open-source applications.
     '';
-    homepage = "https://standardnotes.org";
+    homepage = "https://standardnotes.com";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       mgregoire
