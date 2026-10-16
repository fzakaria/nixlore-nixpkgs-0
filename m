From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ccache: swap nix-ccache from perl script to writeCBin to avoid LPE
Date: Fri, 16 Oct 2026 11:31:19 +0000
Message-ID: <569444.c6214546595@nixpkgs.nixlore.dev>
In-Reply-To: <569444@nixpkgs.nixlore.dev>
References: <569444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569444#issuecomment-6214546595
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova as the referenced PR is now merged, ccache is broken on unstable now; were there any blockers for this change? I can confirm it builds okay (on x86_64-linux), but haven’t tested the functionality yet.
