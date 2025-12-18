From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 12:46:52 +0000
Message-ID: <471851.c3670119713@nixpkgs.nixlore.dev>
In-Reply-To: <471851@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#issuecomment-3670119713
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But either way, I think we should merge this promptly as it's a correctness fix for a core part of nixpkgs. If any issues are pointed out post-merge they can be dealt with in follow-up PRs.

~I agree.~

Wait a minute. I found a syntax error in the seldom-checked `showURL` feature.
