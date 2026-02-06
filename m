From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediawiki: fix installer when using postgres with unix domain sockets
Date: Fri, 06 Feb 2026 11:31:23 +0000
Message-ID: <481340.r3762583110@nixpkgs.nixlore.dev>
In-Reply-To: <481340@nixpkgs.nixlore.dev>
References: <481340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481340#pullrequestreview-3762583110
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481340 --additional-package nixosTests.mediawiki`
Commit: `7132a9fa29a3fe8269595614030851126b6bf9d1`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 tests built:

- nixosTests.mediawiki.mysql
- nixosTests.mediawiki.nginx
- nixosTests.mediawiki.nohttpd
- nixosTests.mediawiki.postgresql

Reviewed-by: maevii <maevii@users.noreply.github.com>
