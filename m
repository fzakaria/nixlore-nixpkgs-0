From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] rauc: 1.15 -> 1.15.1
Date: Fri, 16 Jan 2026 06:39:16 +0000
Message-ID: <480571.r3669176872@nixpkgs.nixlore.dev>
In-Reply-To: <480571@nixpkgs.nixlore.dev>
References: <480571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480571#pullrequestreview-3669176872
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
$ ./result/bin/rauc --version
rauc 1.15.1
```
- [x] binaries work in so far that `--version` section is output

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
