From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emailthreads: drop
Date: Thu, 23 Apr 2026 19:28:37 +0000
Message-ID: <508866.r4165290998@nixpkgs.nixlore.dev>
In-Reply-To: <508866@nixpkgs.nixlore.dev>
References: <508866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508866#pullrequestreview-4165290998
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Verified that `python3{13,14}Packages.emailthreads` now throw
- Verified that `nix-env -qaP -f . --show-trace` still passes

Reviewed-by: thunze <thunze@users.noreply.github.com>
