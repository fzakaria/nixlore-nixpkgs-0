From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: incremental nixpkgs-fmt for untouched files
Date: Tue, 23 Sep 2025 08:39:13 +0000
Message-ID: <445458.patch.5e3666d1e47b@nixpkgs.nixlore.dev>
In-Reply-To: <445458@nixpkgs.nixlore.dev>
References: <445458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445458/commits/5e3666d1e47b01abe7ec65a20e421dc6c871f82d
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply nixpkgs-fmt formatting to .nix files that have not been modified
recently, as a continuation of the previous treewide formatting PR.

No functional changes are included; this is purely style/formatting.
---
[nixlore: this commit changes 37944 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/5e3666d1e47b01abe7ec65a20e421dc6c871f82d.patch
