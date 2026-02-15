From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpflow: 1.6.1 -> 1.6.1-unstable-2026-01-29
Date: Sun, 15 Feb 2026 18:18:55 +0000
Message-ID: <489586.r3805284058@nixpkgs.nixlore.dev>
In-Reply-To: <489586@nixpkgs.nixlore.dev>
References: <489586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489586#pullrequestreview-3805284058
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to still have some unclosed tasks in the 1.6.2 milestone: https://github.com/simsong/tcpflow/milestone/2

It's not clear if the current head is what is going to be tagged or not. I suggest to only apply the security patch until the 1.6.2 is properly tagged upstream.
