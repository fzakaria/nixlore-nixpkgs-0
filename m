From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 18.6.1 -> 18.7.1
Date: Sat, 19 Jul 2025 12:44:08 +0000
Message-ID: <426364.r3035365046@nixpkgs.nixlore.dev>
In-Reply-To: <426364@nixpkgs.nixlore.dev>
References: <426364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426364#pullrequestreview-3035365046
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

They also added SQLite support for the server, which we might incorporate to extend our `nixosTests.atuin` in a follow-up PR.

Tested working sync between new atuin server (PostgreSQL) and client.

Reviewed-by: 0x4A6F <0x4A6F@users.noreply.github.com>
