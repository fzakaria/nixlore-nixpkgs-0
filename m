From: "asamonik" <asamonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: expresslrs-configurator: cannot find python while flashing
Date: Sun, 29 Nov 2026 08:56:14 +0000
Message-ID: <594838.c7253428142@nixpkgs.nixlore.dev>
In-Reply-To: <594838@nixpkgs.nixlore.dev>
References: <594838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594838#issuecomment-7253428142
X-GitHub-Login: asamonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#594950 should fix it, meanwhile: `nix shell nixpkgs#python3 --command expresslrs-configurator`
