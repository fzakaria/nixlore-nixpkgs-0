From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasilibc: 22-unstable-2024-10-26 -> 27
Date: Wed, 30 Jul 2025 15:14:29 +0000
Message-ID: <429596.c3136792482@nixpkgs.nixlore.dev>
In-Reply-To: <429596@nixpkgs.nixlore.dev>
References: <429596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429596#issuecomment-3136792482
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixpkgs-review pr` and the build failed for 39 packages, most of which are various incarnations of firefox and thunderbird. I assume either this change broke firefox, or firefox is already broken on master.
