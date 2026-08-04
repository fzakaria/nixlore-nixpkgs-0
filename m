From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add warning about cfg.package
Date: Tue, 04 Aug 2026 16:37:55 +0000
Message-ID: <549200.c5181944865@nixpkgs.nixlore.dev>
In-Reply-To: <549200@nixpkgs.nixlore.dev>
References: <549200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549200#issuecomment-5181944865
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't add warnings for every single file every single module expects to be in every single package. Especially not when it's IFD.
