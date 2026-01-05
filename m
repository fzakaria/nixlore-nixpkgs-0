From: "ankarhem" <ankarhem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] happy-coder: 0.11.2 -> 0.13.0
Date: Mon, 05 Jan 2026 11:18:19 +0000
Message-ID: <477093.c3710012088@nixpkgs.nixlore.dev>
In-Reply-To: <477093@nixpkgs.nixlore.dev>
References: <477093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477093#issuecomment-3710012088
X-GitHub-Login: ankarhem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need to wait for https://github.com/slopus/happy-cli/pull/115 before this can be updated as v0.13.0 has broken compatability with nixos and early exits without finding claude binary.

Relevant fixes are in happy-cli main branch. When next release is done this pr can be updated and is ok.
