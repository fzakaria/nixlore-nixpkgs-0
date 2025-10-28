From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.gmpy2: try to reenable tests
Date: Tue, 28 Oct 2025 11:25:47 +0000
Message-ID: <455524.c3455980598@nixpkgs.nixlore.dev>
In-Reply-To: <455524@nixpkgs.nixlore.dev>
References: <455524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455524#issuecomment-3455980598
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Liamolucko Since you do have an aarch64-darwin machine, could you help me determine if gmpy2's `"test_mpq_from_Decimal"` test still fails on Darwin by building `python313Packages.gmpy2` from this branch? Thanks!
