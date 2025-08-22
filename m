From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 01:05:11 +0000
Message-ID: <435345.c3212610975@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3212610975
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also not a fan of this only being useful to bootstrap on linux, however I feel that being able to bootstrap from source on as many platforms as possible is a good thing, and there is not much complexity added by this PR(heck, complexity was removed as we now just have a single `generic.nix` base file instead of every release having its own copy of the same file.

Disagree.
