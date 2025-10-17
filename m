From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makehuman: fix compatibility with numpy 2 and python 3.12
Date: Fri, 17 Oct 2025 04:23:57 +0000
Message-ID: <452805.r3348224376@nixpkgs.nixlore.dev>
In-Reply-To: <452805@nixpkgs.nixlore.dev>
References: <452805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452805#pullrequestreview-3348224376
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchpatch2 usage here may have an unstable hash, [see the warning in CONTRIBUTING.md.](https://github.com/NixOS/nixpkgs/tree/master/pkgs#fetching-patches)
