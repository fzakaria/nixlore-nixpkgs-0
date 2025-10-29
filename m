From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: fix conflict with `readOnlyPkgs`
Date: Wed, 29 Oct 2025 19:55:29 +0000
Message-ID: <456076.c3463622035@nixpkgs.nixlore.dev>
In-Reply-To: <456076@nixpkgs.nixlore.dev>
References: <456076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456076#issuecomment-3463622035
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feels super weird to even evaluate Facter in all systems in all setups by default. Can't people/media who will use it import it like we do with readOnlyPkgs?
