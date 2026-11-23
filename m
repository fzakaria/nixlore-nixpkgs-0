From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport staging-26.05] shadow: 4.19.4 -> 4.20.4, add tests, modernize
Date: Mon, 23 Nov 2026 22:05:49 +0000
Message-ID: <591949.c7115319493@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949#issuecomment-7115319493
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do we care that 4.20.0 has some program/feature removals? they were apparently deprecated in 4.19, and i'd expect that usage of them was fairly niche, but i don't know if that's something to be concerned about for something as ubiquitous as shadow.
