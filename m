From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] papra: 26.4.0 -> 26.6.1
Date: Tue, 28 Jul 2026 13:30:44 +0000
Message-ID: <546691.c5104788427@nixpkgs.nixlore.dev>
In-Reply-To: <546691@nixpkgs.nixlore.dev>
References: <546691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546691#issuecomment-5104788427
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could in theory, backport via label for https://github.com/NixOS/nixpkgs/pull/531079 and after that merges do the same for https://github.com/NixOS/nixpkgs/pull/539053, this way we can resolve the issue right the way without committers.
