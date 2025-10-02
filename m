From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixfmt-classic: add (eventual) deprecation and removal
Date: Thu, 02 Oct 2025 20:44:40 +0000
Message-ID: <447790.r3296337056@nixpkgs.nixlore.dev>
In-Reply-To: <447790@nixpkgs.nixlore.dev>
References: <447790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447790#pullrequestreview-3296337056
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Moving the deprecation to the underlying haskellPackages scope [seems non-trivial](https://github.com/NixOS/nixpkgs/pull/447790#discussion_r2396278757), so I believe merging this as-is is correct for now.

Thanks @jfly

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
