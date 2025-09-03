From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Wed, 03 Sep 2025 09:33:17 +0000
Message-ID: <437197.c3248468875@nixpkgs.nixlore.dev>
In-Reply-To: <437197@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#issuecomment-3248468875
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, there are two unrelated commits in this PR. Please remove them.
> 
> * python3Packages.celery: build from github
> * python3Packages.celery: disable flaky test under load on Darwin

I think that the GitHub UI has issues. I am assuming that you got this from clicking on the `compare` button that appears when a force-push is performed on the PR branch (the same I did). Well, I just checked, and the output of the `compare` button makes no sense, and it is incompatible with the actual commits it is supposed to be comparing (which are listed to the left of the button).

Update: At any rate, those no longer apply, and the actual commit seems clean.
