From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual: init example packaging guide
Date: Fri, 03 Jul 2026 10:01:45 +0000
Message-ID: <537480.c4875044738@nixpkgs.nixlore.dev>
In-Reply-To: <537480@nixpkgs.nixlore.dev>
References: <537480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537480#issuecomment-4875044738
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a counter-proposal: Make the same guide but for a package contribution in Nixpkgs, because then you bypass the whole "but how do I get a Nixpkgs" issue since we're working locally in that case. And since its a contribution guide, it may as well live in the source instead of in the manual. This would answer the general question "how do I package a piece of software for Nixpkgs?" (in the sense of creating a recipe function).

When reading the manual i get the impression it was indeed mostly written by nix people for nix people. And it seems [sentiment](https://www.reddit.com/r/NixOS/comments/1uhwn3m/is_the_nix_docs_written_for_people_who_already/) agrees with that.

In my view the nixpkgs manual should document how to use nixpkgs as first class concern oriented towards anyone. (including newbies). 

> how do I package a piece of software for Nixpkgs?

Contributing to nixpkgs is further down the line. I'm trying to reorganize the entry points around typical beginner questions with paths towards eventually contributing. This is supposed to be one of those entry point. Clear that there are still some gaps.
