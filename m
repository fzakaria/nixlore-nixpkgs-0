From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: migrate fetchPnpmDeps from fetcherVersion = 1 to fetcherVersion = 3 (part 1)
Date: Thu, 26 Feb 2026 22:23:29 +0000
Message-ID: <494404.r3863859497@nixpkgs.nixlore.dev>
In-Reply-To: <494404@nixpkgs.nixlore.dev>
References: <494404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494404#pullrequestreview-3863859497
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Diff looks good for the `fetcherVersion` bumps. Can you please split the build fixes into other PRs? Maybe their maintainers have some comments, I don't want to block this by waiting on them.
