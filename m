From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean-engine: init at 0-unstable-2026-11-02
Date: Fri, 06 Nov 2026 15:44:59 +0000
Message-ID: <582928.c6688877456@nixpkgs.nixlore.dev>
In-Reply-To: <582928@nixpkgs.nixlore.dev>
References: <582928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582928#issuecomment-6688877456
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is needed as QuantConnect didn't accept the fix upstream - the Nix package is not a supported deployment: https://github.com/QuantConnect/Lean/pull/10024
