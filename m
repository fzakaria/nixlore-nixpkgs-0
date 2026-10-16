From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: simplify actions test flow
Date: Fri, 16 Oct 2026 19:21:02 +0000
Message-ID: <574853.rc4298444436@nixpkgs.nixlore.dev>
In-Reply-To: <574853.rc4297391710@nixpkgs.nixlore.dev>
References: <574853@nixpkgs.nixlore.dev> <574853.rc4297391710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574853#discussion_r4298444436
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix

Done, I see your point in getting rid of the parameter and hadn't thought to check to see if we still needed the actions api thanks for the patch.
