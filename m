From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: 26.05 -> 26.07
Date: Tue, 18 Aug 2026 06:52:54 +0000
Message-ID: <553795.c5324671406@nixpkgs.nixlore.dev>
In-Reply-To: <553795@nixpkgs.nixlore.dev>
References: <553795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553795#issuecomment-5324671406
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built locally with : `NIXPKGS_ALLOW_INSECURE=1 nom build .#mautrix-meta --impure`
And tests are ok with : `NIXPKGS_ALLOW_INSECURE=1 nix-build --attr pkgs.mautrix-meta.passthru.tests --impure`
