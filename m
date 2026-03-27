From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] heroic{,-unwrapped}: 2.20.0 -> 2.20.1; heroic-unwrapped.legendary: 0.20.41 -> 0.20.42
Date: Fri, 27 Mar 2026 17:45:22 +0000
Message-ID: <495568.c4144240462@nixpkgs.nixlore.dev>
In-Reply-To: <495568@nixpkgs.nixlore.dev>
References: <495568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495568#issuecomment-4144240462
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow the [backporting guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests) and cherry-pick with the `-x` flag.

Could you fix your PR to follow these guidelines? You can also manually add
```
(cherry picked from commit ...)
```
line to your commit messages.
