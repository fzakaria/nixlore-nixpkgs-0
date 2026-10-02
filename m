From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Fri, 02 Oct 2026 08:43:18 +0000
Message-ID: <569006.c5948407828@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-5948407828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> always ship our own version of firefox. upstream seems to be dependent on a specific minor version that we currently cannot guarantee in nixpkgs, and it has lead to breaks before.

Then you clearly require a committer. But also, shipping Firefox versions with known security vulnerabilities is a fools errant.
