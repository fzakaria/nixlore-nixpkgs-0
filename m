From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: init at 121.0.5600.50
Date: Wed, 03 Sep 2025 11:46:30 +0000
Message-ID: <439788.r3180254716@nixpkgs.nixlore.dev>
In-Reply-To: <439788@nixpkgs.nixlore.dev>
References: <439788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439788#pullrequestreview-3180254716
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

As noted in the other comments, browsers are considered to be security critical packages.
In this situation we expect to have at least one committer that can actively take care of the package to be sure that updates and fixes can be quickly merged and backported.

https://github.com/NixOS/nixpkgs/blob/e9537a935a784883417137d5c5954a982de1384f/pkgs/README.md?plain=1#L59

I am not aware of a committer volunteering to take care of it since the removal PR.
