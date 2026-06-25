From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.11 -> 0.2.13
Date: Thu, 25 Jun 2026 10:49:42 +0000
Message-ID: <525396.c4798431766@nixpkgs.nixlore.dev>
In-Reply-To: <525396@nixpkgs.nixlore.dev>
References: <525396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525396#issuecomment-4798431766
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, backporting to almost-EOL-25.11 is not worth it. I'll remove [8.has: failed backport](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A%228.has%3A%20failed%20backport%22) and [backport release-25.11](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A%22backport%20release-25.11%22).
