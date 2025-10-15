From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] fixed mantainer-list.nix
Date: Wed, 15 Oct 2025 13:18:48 +0000
Message-ID: <452256.patch.f8221ce69a5d@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/f8221ce69a5d7ee1a48663cd13d0b7aea505dd18
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5fd831b711aa..95092e89488f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8,7 +8,7 @@
      githubId = your-github-id;
 
      # Optional
-     email =  "address@example.org";
+     email = "address@example.org";
      matrix = "@user:example.org";
      keys = [{
        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
