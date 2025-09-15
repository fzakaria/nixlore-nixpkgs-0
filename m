From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Mon, 15 Sep 2025 06:46:00 +0000
Message-ID: <427145.c3290709897@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3290709897
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure they take a couple weeks, but that's the infra dilemma.  We could put some changes into master faster (e.g. haskell-updates), but it will be at the expense of some other changes taking even longer.  In particular it's annoying for some security updates that happen to be huge rebuilds.
