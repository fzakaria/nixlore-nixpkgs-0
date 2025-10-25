From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `readOnlyPkgs` Fails Due to lib.mkIf Definition in `hardware/facter/system.nix`
Date: Sat, 25 Oct 2025 12:10:49 +0000
Message-ID: <454884.c3446626614@nixpkgs.nixlore.dev>
In-Reply-To: <454884@nixpkgs.nixlore.dev>
References: <454884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454884#issuecomment-3446626614
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok readOnlyPkgs itself is broken. Mind updating the title to reflect that, which would hopefully get the right attention? I thought they were trying to use readOnlyPkgs with facter which...yeah wouldn't fit

CC @Mic92
