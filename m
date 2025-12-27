From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] netlify-cli: 19.0.2 -> 23.9.2
Date: Sat, 27 Dec 2025 13:09:13 +0000
Message-ID: <455008.c3693967579@nixpkgs.nixlore.dev>
In-Reply-To: <455008@nixpkgs.nixlore.dev>
References: <455008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455008#issuecomment-3693967579
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably doesn't make sense to backport this now, given that it breaks shell completions and 25.05 is almost EOL.
