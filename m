From: "cybermanu84" <cybermanu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] correction de l'entete du fichier. Restauration du texte originale
Date: Mon, 24 Nov 2025 21:47:57 +0000
Message-ID: <464708.patch.4dc1f271455b@nixpkgs.nixlore.dev>
In-Reply-To: <464708@nixpkgs.nixlore.dev>
References: <464708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464708/commits/4dc1f271455b319fd0aeb0219b12401ae5418838
X-GitHub-Login: cybermanu84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e9e66c76c24a..04b4f630c157 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3,12 +3,12 @@
    ```nix
    handle = {
      # Required
-     name = "";
-     github = "";
-     githubId = ;
+     name = "Your name";
+     github = "GithubUsername";
+     githubId = your-github-id;
 
      # Optional
-     email = "";
+     email = "address@example.org";
      matrix = "@user:example.org";
      keys = [{
        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
