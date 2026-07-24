From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtkwave: strcpy bounds checking failure
Date: Fri, 24 Jul 2026 02:26:00 +0000
Message-ID: <544994.c5065543090@nixpkgs.nixlore.dev>
In-Reply-To: <544994@nixpkgs.nixlore.dev>
References: <544994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544994#issuecomment-5065543090
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to be able to replicate this outside the Nix environment is the problem, both Linux and macOS end up compiling fine. I think it's whatever hardening Nix turns on by default.
