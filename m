From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Thu, 27 Nov 2025 00:49:19 +0000
Message-ID: <461178.c3583670218@nixpkgs.nixlore.dev>
In-Reply-To: <461178@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#issuecomment-3583670218
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kachick Now that the `release-25.11` branch is active, I believe this can target unstable and can be considered for back-porting later. As you suggested above:

> * We can't merge this PR until the merge restriction is unlocked, but we can backport lima 2.x into release-25.11.

The PR also needs a rebase.
