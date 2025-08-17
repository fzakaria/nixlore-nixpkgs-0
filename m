From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: unpin GCC
Date: Sun, 17 Aug 2025 20:52:59 +0000
Message-ID: <434553.r3126458218@nixpkgs.nixlore.dev>
In-Reply-To: <434553@nixpkgs.nixlore.dev>
References: <434553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434553#pullrequestreview-3126458218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few notes, none of which are about this PR:
- There is no `meta` in this package.
- The upstream repo redirects to https://github.com/intel/cryptography-primitives.
