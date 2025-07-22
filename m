From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flood: fix pnpmDeps checksum
Date: Tue, 22 Jul 2025 16:15:43 +0000
Message-ID: <427493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427493
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a checksum error when trying to upgrade nixpkgs, since we migrate to the new fetcher anyway, I just ripped of the bandaid and bumped the version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427493
base-commit: 7d0a507de2e014b7e35ddd390edcd1c20e51edcf
