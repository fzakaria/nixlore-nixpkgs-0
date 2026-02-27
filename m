From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lap: 0.5.12 -> 0.5.13
Date: Fri, 27 Feb 2026 22:56:09 +0000
Message-ID: <494648.r3869467845@nixpkgs.nixlore.dev>
In-Reply-To: <494648@nixpkgs.nixlore.dev>
References: <494648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494648#pullrequestreview-3869467845
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`beets` and `supergee` failures are unrelated to lap update, both because:
```
       > Checking runtime dependencies for autodocsumm-0.2.14-py3-none-any.whl
       >   - sphinx<9.0,>=4.0 not satisfied by version 9.1.0
```

Reviewed-by: tebriel <tebriel@users.noreply.github.com>
