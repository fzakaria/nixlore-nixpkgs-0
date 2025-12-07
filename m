From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: 8.0.10 -> 8.0.11
Date: Sun, 07 Dec 2025 22:22:16 +0000
Message-ID: <467924.c3623589961@nixpkgs.nixlore.dev>
In-Reply-To: <467924@nixpkgs.nixlore.dev>
References: <467924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467924#issuecomment-3623589961
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why this was merged when there are 2 packages failing to build.
I just ran into these while upgrading my system, see: https://github.com/NixOS/nixpkgs/issues/468807

Can we revert this commit until these two packages are fixed, please?

Pinging maintainer of the affected packages: @l1npengtul @eljamm
