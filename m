From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport staging-25.11] c-ares: fix IPv6 link-local DNS server support"
Date: Sun, 28 Dec 2025 04:14:17 +0000
Message-ID: <474713.c3694437423@nixpkgs.nixlore.dev>
In-Reply-To: <474713@nixpkgs.nixlore.dev>
References: <474713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474713#issuecomment-3694437423
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`c-ares.passthru.tests` succeed at HEAD (which is based atop the latest staging-25.11) on x86_64-linux. Let's do this.
