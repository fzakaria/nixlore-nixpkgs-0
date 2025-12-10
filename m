From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: red: metadata says BSD licence, but building fetches non-free Rebol 2 binary
Date: Wed, 10 Dec 2025 19:51:18 +0000
Message-ID: <469448.c3638709430@nixpkgs.nixlore.dev>
In-Reply-To: <469448@nixpkgs.nixlore.dev>
References: <469448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469448#issuecomment-3638709430
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I'm not an expert, but it seems like Rebol 3 is quite different to Rebol 2, and certainly not a drop-in replacement. It seems like Red's plan is to jump straight from Rebol 2 to self-hosting, but that's probably a long way off.
