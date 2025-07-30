From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ts_query_ls
Date: Wed, 30 Jul 2025 12:05:12 +0000
Message-ID: <429584.c3135993328@nixpkgs.nixlore.dev>
In-Reply-To: <429584@nixpkgs.nixlore.dev>
References: <429584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429584#issuecomment-3135993328
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just cloned the repository and ran `cargo test` which failed with similar errors. Maybe this is solely an upstream issue with bad tests? I'll try to make an issue if I have time to get around to it.

EDIT: Looks like GitHub Actions runs the tests fine though...
