From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redlib: 0.36.0 -> 0.36.0-unstable-2025-07-21; use rev instead of tag for unstable updates
Date: Mon, 14 Jul 2025 13:39:54 +0000
Message-ID: <425066.r3016427173@nixpkgs.nixlore.dev>
In-Reply-To: <425066@nixpkgs.nixlore.dev>
References: <425066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425066#pullrequestreview-3016427173
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for fixing this up, I was really unconcentrated, when I opened the original pr.

I checked, that
- the rev and version point to the last commit,
- the package builds and works locally,
- and, that the nixos test still runs into the same OAUTH failures, 

so seems to be good to go.

Reviewed-by: bpeetz <bpeetz@users.noreply.github.com>
