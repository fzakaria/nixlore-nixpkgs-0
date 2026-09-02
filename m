From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hol_light: 0-unstable-2026-05-19 -> 0-unstable-2026-09-02
Date: Wed, 02 Sep 2026 03:02:14 +0000
Message-ID: <558980.patch.8af48f6449e2@nixpkgs.nixlore.dev>
In-Reply-To: <558980@nixpkgs.nixlore.dev>
References: <558980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558980/commits/8af48f6449e2106b68e542ed47a813b9ec2b208e
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build with the default OCaml again as upstream has added OCaml 5.5
support.
Drop the pa_j chooser patch as it was merged upstream.

Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
---
[nixlore: this commit changes 54219 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/8af48f6449e2106b68e542ed47a813b9ec2b208e.patch
