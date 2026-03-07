From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Sat, 07 Mar 2026 12:58:40 +0000
Message-ID: <484792.c4016424706@nixpkgs.nixlore.dev>
In-Reply-To: <484792@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#issuecomment-4016424706
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the error is propagated from: <https://hydra.nixos.org/build/323309073>.

So it's a problem with the `torch-no-triton` dependency?
