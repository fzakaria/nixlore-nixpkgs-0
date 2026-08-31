From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gnome-calculator: add glib-networking
Date: Mon, 31 Aug 2026 19:37:29 +0000
Message-ID: <558433.r5070431960@nixpkgs.nixlore.dev>
In-Reply-To: <558433@nixpkgs.nixlore.dev>
References: <558433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558433#pullrequestreview-5070431960
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that the package builds on `x86_64-linux` and `aarch64-linux`
- Verified basic functionality of the package on `x86_64-linux`
- Verified that this fixes https://github.com/NixOS/nixpkgs/issues/558094 on stable on `x86_64-linux`

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
