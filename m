From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayfx-unwrapped: 0.5.3 -> 0.6, scenefx{,_0_4,_0_5}: drop 0.4, move to pkgs/by-name, make 0_5 an alias
Date: Wed, 12 Aug 2026 11:20:44 +0000
Message-ID: <549685.c5266009735@nixpkgs.nixlore.dev>
In-Reply-To: <549685@nixpkgs.nixlore.dev>
References: <549685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549685#issuecomment-5266009735
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once migrated to by-name, adding multiple versions of scenefx becomes easier. Typically, we only add the version to the attrpath of the older variants.
