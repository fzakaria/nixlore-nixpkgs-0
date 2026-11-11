From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/acl: fix postPatch failure
Date: Wed, 11 Nov 2026 22:01:07 +0000
Message-ID: <586406.c6808080437@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406#issuecomment-6808080437
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weirdly enough this test passes on some of my systems but not others.

I encountered the same behavior, but I thought it was caused by the shoddy nix setup on the failing machine (which has some other problems).
I will look into this.
