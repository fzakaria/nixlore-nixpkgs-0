From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vigra: migrate to by-name, use strictDeps and finalAttrs
Date: Sun, 19 Jul 2026 11:10:45 +0000
Message-ID: <540525.c5015487090@nixpkgs.nixlore.dev>
In-Reply-To: <540525@nixpkgs.nixlore.dev>
References: <540525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540525#issuecomment-5015487090
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vigra.tests.check` has been failing on `aarch64-darwin` for a long time. It's okay as long as it builds on other platforms.
