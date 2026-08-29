From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rockxy: init at 0.36.0+53
Date: Sat, 29 Aug 2026 12:01:13 +0000
Message-ID: <556901.c5462300715@nixpkgs.nixlore.dev>
In-Reply-To: <556901@nixpkgs.nixlore.dev>
References: <556901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556901#issuecomment-5462300715
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A local `nix-build` and `nixpkgs-review` were not run because Nix is not installed on the submission host; those boxes are intentionally left unchecked for reviewer visibility.

If Nix is not installed on the "submission host", how did you even test the package?

And assuming your machine is the "submission host", why would you want to see this package being added to nixpkgs if you don't even have Nix installed? This doesn't make much sense to me.
