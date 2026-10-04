From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: unable to install games on secondary drive
Date: Sun, 04 Oct 2026 13:38:00 +0000
Message-ID: <570096.c5980576750@nixpkgs.nixlore.dev>
In-Reply-To: <570096@nixpkgs.nixlore.dev>
References: <570096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570096#issuecomment-5980576750
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try this branch to see if it resolves the issue? https://github.com/NixOS/nixpkgs/pull/569601

`nix run github:keenanweaver/nixpkgs/heroic-shortcut-fix#heroic`
