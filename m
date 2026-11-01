From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: split patchelf invocation for non-PIE binary
Date: Sun, 01 Nov 2026 09:32:27 +0000
Message-ID: <581673.r5727211377@nixpkgs.nixlore.dev>
In-Reply-To: <581673@nixpkgs.nixlore.dev>
References: <581673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581673#pullrequestreview-5727211377
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally, it indeed sigsegvs without this patch, and works fine with it.

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
