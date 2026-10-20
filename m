From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: install nushell completions
Date: Tue, 20 Oct 2026 01:58:11 +0000
Message-ID: <575942.r5579912481@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942#pullrequestreview-5579912481
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this is a good idea but tbh i wouldn't want to wait on a staging cycle for most of these to hit master.

if i were you i'd split these so that whatever package(s) is triggering the mass rebuild is on its own PR and the rest can go in easier

Reviewed-by: ethancedwards8 <ethancedwards8@users.noreply.github.com>
