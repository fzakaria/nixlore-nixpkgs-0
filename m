From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: add a toolchain package for end-users
Date: Mon, 07 Dec 2026 14:35:52 +0000
Message-ID: <593408.r6223172910@nixpkgs.nixlore.dev>
In-Reply-To: <593408@nixpkgs.nixlore.dev>
References: <593408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593408#pullrequestreview-6223172910
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm it works perfectly 👍 `nix shell this-nixpkgs#swift-toolchain` is enough to have sourcekit-lsp and swift build working on all projects I've tried.

Reviewed-by: natsukagami <natsukagami@users.noreply.github.com>
