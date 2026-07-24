From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Update licenses.nix polyFormShield100 name fix
Date: Fri, 24 Jul 2026 21:07:52 +0000
Message-ID: <545388.patch.eae033c26edf@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/eae033c26edfbea68a980db78ce304f660a4731e
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index c954f192615b..be3f5a14cb39 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1309,7 +1309,7 @@ lib.mapAttrs mkLicense (
       fullName = "PHP License v3.01";
     };
 
-    polyFormShieldd100 = {
+    polyFormShield100 = {
       shortName = "polyform-shield-1.0.0";
       fullName = "PolyForm Shield License 1.0.0";
       url = "https://raw.githubusercontent.com/mak-kirkland/chronicler/v0.56.3-alpha/LICENSE";
