From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] turbo-unwrapped: 2.7.6 -> 2.8.12
Date: Mon, 02 Mar 2026 15:17:13 +0000
Message-ID: <495585.r3876856419@nixpkgs.nixlore.dev>
In-Reply-To: <495585@nixpkgs.nixlore.dev>
References: <495585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495585#pullrequestreview-3876856419
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Not seeing any breaking changes in the release notes, so I'd say this is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
- Verified that turbo builds on `x86_64-linux`
- Verified that `turbo --help` succeeds

Reviewed-by: thunze <thunze@users.noreply.github.com>
