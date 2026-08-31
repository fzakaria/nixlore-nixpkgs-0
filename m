From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script: convert to ES modules
Date: Mon, 31 Aug 2026 20:04:20 +0000
Message-ID: <558135.rc3897931622@nixpkgs.nixlore.dev>
In-Reply-To: <558135.patch.eb501c45ae84@nixpkgs.nixlore.dev>
References: <558135@nixpkgs.nixlore.dev> <558135.patch.eb501c45ae84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558135#discussion_r3897931622
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/supportedBranches.js b/ci/github-script/supportedBranches.js

Should moving this file into `ci/github-script` be a separate commit? I don't follow how it relates to using ESM 🙂
