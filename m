From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 16:27:53 +0000
Message-ID: <447402.r3285725930@nixpkgs.nixlore.dev>
In-Reply-To: <447402@nixpkgs.nixlore.dev>
References: <447402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447402#pullrequestreview-3285725930
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran the `lib` tests[^1] on this PR and they pass (which makes sense.)

[^1]: `nix-build lib/tests/release.nix`

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
