From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: fix unittest progress output exceeding Hydra log limit
Date: Fri, 30 Oct 2026 18:18:21 +0000
Message-ID: <579992.r5716761168@nixpkgs.nixlore.dev>
In-Reply-To: <579992@nixpkgs.nixlore.dev>
References: <579992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579992#pullrequestreview-5716761168
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

rebased onto a slightly newer commit and built on x86_64-linux. patch, diff, and test output (though in a regular terminal) look good here, i say let's go for it and attempt this.

i think the commit messages are fine.

@cameronraysmith if you're okay with this, we can likely get this into the current staging-next cycle as it's being semi-restarted at the moment.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
