From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 14:15:11 +0000
Message-ID: <498935.c4359704352@nixpkgs.nixlore.dev>
In-Reply-To: <498935@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#issuecomment-4359704352
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to resolve merge conflict, and fixed a bug in `writeCBin` that I noticed while rebasing.

Ideally https://github.com/NixOS/nixpkgs/pull/510526 gets merged fist and I can drop the last commit.
