From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop evils
Date: Sun, 05 Oct 2025 22:49:07 +0000
Message-ID: <448938.r3302574401@nixpkgs.nixlore.dev>
In-Reply-To: <448938@nixpkgs.nixlore.dev>
References: <448938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448938#pullrequestreview-3302574401
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

yea, this seems for the best

i've lost motivation to try and get my changes in
i'm still maintaining my local branch
but i mostly became a maintainer for KiCad, which i took up maintainership for in case i ever wanted to use it again, which i've not done for a couple of years
and i have an unfinished batch of changes for the package for which i have no confidence in getting reviewed
(the package has the biggest update script in nixpkgs (for how many packages it updates), most of my changes are related to that,
going as as far as changing fetchzip to get bootstrapping the versions.nix part from scratch working again)

i also stopped responding to pings due to my desktop crashing every few days, which forced a logout of github,
which, with 2fa was too much of a hassle to log back in every time
even with that crashing resolved, firefox still becomes unusable every few days, forcing the same result


while i like that the maintainer list is being maintained / kept clean
(i like not giving false hope to anyone seeing a listed maintainer pinged)
this does lose the side effect of me getting emails when someone opens a ticket related to a package/module i maintained (maintenance i likely took up because i use it)
which loses me some early warning on fixing it

if there is another mechanism to get such select information on the modules and packages i have a particular interest / knowledge of, i'd love to hear about it!

Reviewed-by: evils <evils@users.noreply.github.com>
