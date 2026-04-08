From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 08 Apr 2026 20:29:06 +0000
Message-ID: <460845.rc3053992297@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc3052336911@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc3052336911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r3053992297
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix

I'm not easily able to test with musl or libsystem, so I'll trust your word for now and we will find out when `hugs` works on `x86_64-linux-musl`.
