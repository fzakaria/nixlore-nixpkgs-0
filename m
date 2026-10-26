From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ci/bot: opted-out reviewers are re-requested
Date: Mon, 26 Oct 2026 09:58:00 +0000
Message-ID: <532030.c6413212308@nixpkgs.nixlore.dev>
In-Reply-To: <532030@nixpkgs.nixlore.dev>
References: <532030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532030#issuecomment-6413212308
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently you get re-requested even after you've removed yourself from `meta.maintainers`: https://github.com/NixOS/nixpkgs/pull/569544#event-34231588579. It get why this happens, but this is arguably still a frustrating experience.
