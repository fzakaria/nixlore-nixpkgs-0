From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] backintime-common: Add dependency on fuse3
Date: Mon, 06 Jul 2026 15:34:19 +0000
Message-ID: <531961.c4894655808@nixpkgs.nixlore.dev>
In-Reply-To: <531961@nixpkgs.nixlore.dev>
References: <531961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531961#issuecomment-4894655808
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whilst trying to run nixpkgs-revew, I get:
```
Error: detected mismatched Qt dependencies:
    /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1
    /nix/store/a6qyiabzi5mxhkmj9klfpr9xq6skwgc8-qtbase-6.11.1
```

I'd rather close the PR and let someone else backport it.
