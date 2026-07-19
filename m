From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] vigra: migrate to by-name, use strictDeps and finalAttrs
Date: Sun, 19 Jul 2026 21:59:30 +0000
Message-ID: <543589.c5017525930@nixpkgs.nixlore.dev>
In-Reply-To: <543589@nixpkgs.nixlore.dev>
References: <543589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543589#issuecomment-5017525930
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vigra.tests.check` failing on aarch64-darwin is a known issue. This change looks good.
