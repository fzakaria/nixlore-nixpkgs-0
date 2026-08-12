From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: enable strictDeps, enable structuredAttrs, clean up
Date: Wed, 12 Aug 2026 17:52:06 +0000
Message-ID: <551857.r4919516313@nixpkgs.nixlore.dev>
In-Reply-To: <551857@nixpkgs.nixlore.dev>
References: <551857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551857#pullrequestreview-4919516313
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Does `nix store make-content-addressed` give the same output before and after (this is more about `strictDeps` than `__structuredAttrs`)?

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
