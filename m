From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.18.8 -> 0.19.7
Date: Fri, 03 Apr 2026 15:22:48 +0000
Message-ID: <499189.c4183927638@nixpkgs.nixlore.dev>
In-Reply-To: <499189@nixpkgs.nixlore.dev>
References: <499189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499189#issuecomment-4183927638
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Rebase
- Bump directly to v0.19.7
- Remove patch since now `fetchCargoVendor` allows duplicated deps. See #387337
