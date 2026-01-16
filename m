From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.*-oss: update script: make maven dependency list stable
Date: Fri, 16 Jan 2026 20:42:05 +0000
Message-ID: <480804.patch.02edf751595b@nixpkgs.nixlore.dev>
In-Reply-To: <480804@nixpkgs.nixlore.dev>
References: <480804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480804/commits/02edf751595b7c557f011f0c7222b569ef94b2a0
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../source/idea_maven_artefacts.json          | 8678 ++++++++--------
 .../source/pycharm_maven_artefacts.json       | 8688 ++++++++---------
 .../jetbrains_nix_updater/update_src_maven.py |    3 +-
 3 files changed, 8685 insertions(+), 8684 deletions(-)

[nixlore: this patch is 1592618 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/02edf751595b7c557f011f0c7222b569ef94b2a0.patch
