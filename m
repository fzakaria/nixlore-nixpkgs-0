From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 31.4.1 to 31.5.2
Date: Mon, 11 Aug 2025 15:23:29 +0000
Message-ID: <432843.r3106408178@nixpkgs.nixlore.dev>
In-Reply-To: <432843@nixpkgs.nixlore.dev>
References: <432843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432843#pullrequestreview-3106408178
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This gives us Nix 2.30 via GHA (we only had it in the Eval sandbox before).

The CI failure for `Labels / update (pull_request)` is not critical, we need some other conditions for this it seems. But that's just about test-ability in PRs.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
