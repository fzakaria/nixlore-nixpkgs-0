From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: Use hashed passwords for user accounts
Date: Sun, 31 May 2026 11:41:32 +0000
Message-ID: <519214.c4586580073@nixpkgs.nixlore.dev>
In-Reply-To: <519214@nixpkgs.nixlore.dev>
References: <519214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519214#issuecomment-4586580073
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, makes sense to me! I agree a release note is worth adding since this is changing the expected format.

For release notes, there's some light documentation on writing them here: https://github.com/NixOS/nixpkgs/blob/a63cd644e/maintainers/README.md#breaking-changes

I think the release notes would go in this file: https://github.com/NixOS/nixpkgs/blob/a63cd644e/nixos/doc/manual/release-notes/rl-2611.section.md

You can find a lot of examples in the other `rl-xxxx.section.md` files in that `release-notes` directory.
