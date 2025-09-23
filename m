From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pystring: 1.1.3 -> 1.1.4-unstable-2025-06-23
Date: Tue, 23 Sep 2025 07:12:37 +0000
Message-ID: <445327.c3322713375@nixpkgs.nixlore.dev>
In-Reply-To: <445327@nixpkgs.nixlore.dev>
References: <445327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445327#issuecomment-3322713375
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, i didn't see pystring fixes would overlap with https://github.com/NixOS/nixpkgs/pull/444660, because github PR search does not match against commits included in a PR (only text/title). That one is cleaning up the `with lib` in meta too. You mind doing that cleanup too and maybe adding @nim65s as co-author? This is definitely my goof, i told you this package still needed a fix without finding the in-flight one.
