From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.*: move env variables into env
Date: Mon, 25 May 2026 12:26:56 +0000
Message-ID: <523981.c4534241602@nixpkgs.nixlore.dev>
In-Reply-To: <523981@nixpkgs.nixlore.dev>
References: <523981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523981#issuecomment-4534241602
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`grep -rP "^  NIX_CFLAGS_COMPILE" pkgs`

I just check for the one having only 2 spaces, which ensure they are in the derivation base indentation.
I think i might have some path to give you a better list tho :thinking:
