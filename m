From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking `networking.useNetworkd = true;` `services.resolved = false;` leads to empty /etc/resolv.conf
Date: Fri, 13 Mar 2026 07:08:10 +0000
Message-ID: <445496.c4053227885@nixpkgs.nixlore.dev>
In-Reply-To: <445496@nixpkgs.nixlore.dev>
References: <445496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445496#issuecomment-4053227885
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by https://github.com/NixOS/nixpkgs/pull/481473. It need help with reviews, though.
