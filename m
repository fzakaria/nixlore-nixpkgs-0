From: "bbalp" <bbalp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.16.6 -> 1.16.7
Date: Tue, 29 Sep 2026 08:14:52 +0000
Message-ID: <552987.c5886341227@nixpkgs.nixlore.dev>
In-Reply-To: <552987@nixpkgs.nixlore.dev>
References: <552987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552987#issuecomment-5886341227
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does 1.18 have breaking changes? otherwise, can we just update to 1.18?

I have no idea, but I think it's rather risky to assume it doesn't. Just taking what's in 1.16.x seems very reasonable in comparison.

> what ci is yelling about: the commit message should be flatpak: 1.16.6 -> 1.16.6-unstable-2026-09-25 (or whatever the final version ends up being called).

Should I squash everything into 1 commit with this message and of course your suggested change?
