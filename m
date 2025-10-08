From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfarranger
Date: Wed, 08 Oct 2025 12:21:23 +0000
Message-ID: <449804.c3381260238@nixpkgs.nixlore.dev>
In-Reply-To: <449804@nixpkgs.nixlore.dev>
References: <449804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449804#issuecomment-3381260238
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that this failure is caused by img2pdf 

I think we're hitting the same issue with https://hydra.nixos.org/build/309260816/nixlog/1




Not sure if this us related to https://github.com/NixOS/nixpkgs/issues/427062
