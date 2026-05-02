From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptodatahub: 1.1.0 -> 1.2.1
Date: Sat, 02 May 2026 07:10:41 +0000
Message-ID: <515646.c4363261383@nixpkgs.nixlore.dev>
In-Reply-To: <515646@nixpkgs.nixlore.dev>
References: <515646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515646#issuecomment-4363261383
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a downgrade and should not be merged. The underlying issue seems to have been fixed in https://github.com/Mic92/nix-update/pull/559, although it's not part of a release, yet, so the bot is probably not using it. In the meantime, let's keep this open, else the bot will just open a new PR.
