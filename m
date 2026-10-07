From: "Peter J. Jones" <peter@jonesbunch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: 26.04.4 -> 26.04.6
Date: Wed, 07 Oct 2026 15:27:54 +0000
Message-ID: <571369.patch.99ce598663ee@nixpkgs.nixlore.dev>
In-Reply-To: <571369@nixpkgs.nixlore.dev>
References: <571369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571369/commits/99ce598663ee77d27369b85a73c71652b0bd87a7
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match upstream release, mostly updates in dependencies.  Also add
myself as a maintainer since I use Nextflow often.
---
 pkgs/by-name/ne/nextflow/deps.json   | 6415 +++++++++++++-------------
 pkgs/by-name/ne/nextflow/package.nix |    5 +-
 2 files changed, 3217 insertions(+), 3203 deletions(-)

[nixlore: this patch is 316796 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ne/nextflow/deps.json b/pkgs/by-name/ne/nextflow/deps.json
diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/99ce598663ee77d27369b85a73c71652b0bd87a7.patch
