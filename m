From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.16.0 -> 5.1.0
Date: Thu, 01 Oct 2026 17:44:33 +0000
Message-ID: <563004.c5937088330@nixpkgs.nixlore.dev>
In-Reply-To: <563004@nixpkgs.nixlore.dev>
References: <563004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563004#issuecomment-5937088330
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, I definitely don't think we need to worry about any of the `angr` breakage there; I have tested a slightly modified version of https://github.com/NixOS/nixpkgs/pull/554851 with this PR, and it works fine.
