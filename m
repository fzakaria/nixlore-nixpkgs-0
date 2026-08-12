From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gnome-shell: patch to use host gjs, set strictDeps
Date: Wed, 12 Aug 2026 09:07:06 +0000
Message-ID: <547891.r4914813867@nixpkgs.nixlore.dev>
In-Reply-To: <547891@nixpkgs.nixlore.dev>
References: <547891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547891#pullrequestreview-4914813867
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `gnome-shell` builds on `x86_64-linux`
- Verified basic functionality of the GNOME shell on a fresh GNOME install (`x86_64-linux`)
- Verified basic functionality of the GNOME extensions app on a fresh GNOME install (`x86_64-linux`)

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
