From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: set meta.platforms = lib.platforms.linux;
Date: Sat, 16 May 2026 09:54:35 +0000
Message-ID: <520732.c4466516869@nixpkgs.nixlore.dev>
In-Reply-To: <520732@nixpkgs.nixlore.dev>
References: <520732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520732#issuecomment-4466516869
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Link: [hydra.nixos.org/build/327046852](https://hydra.nixos.org/build/327046852)

This links to the wrong build failure as the correct one should be: https://hydra.nixos.org/build/328900323/log/tail

Which I'm not sure why we're even copying to `/build` to begin with.
