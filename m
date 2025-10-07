From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shader-slang: 2025.17.2 -> 2025.18.2
Date: Tue, 07 Oct 2025 14:09:22 +0000
Message-ID: <447624.c3377075816@nixpkgs.nixlore.dev>
In-Reply-To: <447624@nixpkgs.nixlore.dev>
References: <447624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447624#issuecomment-3377075816
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some bisecting: the upstream PR that broke the Nixpkgs build is shader-slang/slang#8482.
