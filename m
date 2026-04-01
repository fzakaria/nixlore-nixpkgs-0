From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkcd-font: use installFonts hook
Date: Wed, 01 Apr 2026 14:14:02 +0000
Message-ID: <505701.c4170402991@nixpkgs.nixlore.dev>
In-Reply-To: <505701@nixpkgs.nixlore.dev>
References: <505701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505701#issuecomment-4170402991
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the output would only contain `xkcd.otf` and `xkcd-script.ttf`, but after this there's an additional `xkcd-Regular.otf`. I can't tell whether that's intended.
