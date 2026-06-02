From: "Ashik Salahudeen" <202316+aashiks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] Update maintainer-list.nix
Date: Tue, 02 Jun 2026 19:25:05 +0000
Message-ID: <527265.patch.54cfe09c960e@nixpkgs.nixlore.dev>
In-Reply-To: <527265@nixpkgs.nixlore.dev>
References: <527265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527265/commits/54cfe09c960ecb59cdd10de63faebd68ef4d6ea1
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add the semicolon back in
---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 537ffbac59dd..17a3bed317bc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25,7 +25,7 @@
    - `keys` is a list of your PGP/GPG key fingerprints.
 
    Specifying a GitHub account is required, because:
-   - you will get invited to the @NixOS/nixpkgs-maintainers team
+   - you will get invited to the @NixOS/nixpkgs-maintainers team;
    - once you are part of the @NixOS org, you can be requested for review;
    - once you can be requested for review, CI will request you review pull requests that modify a package for which you are a maintainer.
 
