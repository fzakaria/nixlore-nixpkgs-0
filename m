From: "AllanBlanchard" <AllanBlanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: framac: ivette cannot be initialized
Date: Fri, 09 Jan 2026 16:49:41 +0000
Message-ID: <454211.c3729773080@nixpkgs.nixlore.dev>
In-Reply-To: <454211@nixpkgs.nixlore.dev>
References: <454211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454211#issuecomment-3729773080
X-GitHub-Login: AllanBlanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Currently, the install of Frama-C basically copies a script that builds Ivette on first launch. Recently I tried to build Ivette using Nix so that I can provide a package for it but currently, the compilation fails.
