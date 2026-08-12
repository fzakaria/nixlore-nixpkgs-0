From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libssh2: enable strictDeps, enable structuredAttrs
Date: Wed, 12 Aug 2026 17:52:39 +0000
Message-ID: <551855.r4919522032@nixpkgs.nixlore.dev>
In-Reply-To: <551855@nixpkgs.nixlore.dev>
References: <551855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551855#pullrequestreview-4919522032
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Does `nix store make-content-addressed` give the same output before and after (this is more about `strictDeps` than `__structuredAttrs`)?

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
