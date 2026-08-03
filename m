From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.18.0 -> 11.20.0
Date: Mon, 03 Aug 2026 23:45:06 +0000
Message-ID: <548223.c5172919896@nixpkgs.nixlore.dev>
In-Reply-To: <548223@nixpkgs.nixlore.dev>
References: <548223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548223#issuecomment-5172919896
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I can't wait for the source built pnpm 12 where we have the chance to patch these out)

While I agree that flexibility is good (my pnpm 12 PR started as me trying to package pnpm 11 from source and then noticing pnpm 12 is soon to-be-released), I think this is probably unsustainable in the long run. Especially given how upstream seems to be entirely vibe coded now with very verbose diffs
