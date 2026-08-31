From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: won't start due to missing dependency on x86 linux foreign distro
Date: Mon, 31 Aug 2026 20:38:50 +0000
Message-ID: <558171.c5484258218@nixpkgs.nixlore.dev>
In-Reply-To: <558171@nixpkgs.nixlore.dev>
References: <558171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558171#issuecomment-5484258218
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like you need to setup opengl for nixpkgs see the [NixOS wiki](https://wiki.nixos.org/wiki/Nixpkgs_with_OpenGL_on_non-NixOS) for some options.

ah, thank you. if possible, it could be worth adding an error message pointing to this. i imagine i'm not the only one using nixpkgs running in this issue.
