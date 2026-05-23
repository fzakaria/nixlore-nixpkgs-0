From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.2 -> 1.8.3
Date: Sat, 23 May 2026 18:04:02 +0000
Message-ID: <523398.r4351251958@nixpkgs.nixlore.dev>
In-Reply-To: <523398@nixpkgs.nixlore.dev>
References: <523398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523398#pullrequestreview-4351251958
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passes when run by hand, but some tests fail when run inside a Nix build environment.

```
Summary:

  PASS                            11624
  FAIL                                0

See the file fntests.log for additional details.

0 (of 452) .m files have no tests.
```
