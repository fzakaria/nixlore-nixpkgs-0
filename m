From: "VarNepvius" <VarNepvius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oxygenfonts: Include missing Oxygen Sans font files and migrate to installFonts
Date: Tue, 23 Jun 2026 22:25:17 +0000
Message-ID: <512963.c4784010203@nixpkgs.nixlore.dev>
In-Reply-To: <512963@nixpkgs.nixlore.dev>
References: <512963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512963#issuecomment-4784010203
X-GitHub-Login: VarNepvius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should be moving to `installFonts`, see #495640

@Sigmanificient okay, but is it wise to do that in the same PR as something entirely unrelated? Seems to me as not good practice for reviewability. I might be wrong on that though; i don't know much about the culture of this community yet :)

Anyway, I am all up for making a new PR where we do that once this is merged. That would be the more sensible way to do it for me. Tell me if you disagree.
