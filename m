From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorry: init at 3.1.1
Date: Thu, 03 Dec 2026 00:08:43 +0000
Message-ID: <528585.c7362846784@nixpkgs.nixlore.dev>
In-Reply-To: <528585@nixpkgs.nixlore.dev>
References: <528585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528585#issuecomment-7362846784
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This PR was flagged with `7.unmaintained`, but the package already declares `maintainers = with lib.maintainers; [ shymega ];` in its `meta` block, so the label no longer reflects the current state of the code (it looks like it was applied before that commit and never re-evaluated). Removed the stale label rather than pushing a no-op change.
> 
> it's based off the latest nixpkgs not the pr.

Ah, I see. OK - ignore my last comment... I was clearly mistaken.
