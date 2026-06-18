From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnome-control-center
Date: Thu, 18 Jun 2026 21:58:04 +0000
Message-ID: <532819.c4746454591@nixpkgs.nixlore.dev>
In-Reply-To: <532819@nixpkgs.nixlore.dev>
References: <532819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532819#issuecomment-4746454591
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets wait and see what this next hydra build turns up. You reported this before anyone else reported cache issues, as I understand it.

Edit: I built 331650742 from the provided script and it worked on my machine, so it seems like there may be a reproducibility problem here? Something with your config given it happens on multiple of your machines? Let's just wait and see.
