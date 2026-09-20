From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: fix fontconfig path remap
Date: Sun, 20 Sep 2026 21:39:36 +0000
Message-ID: <529277.r5261824639@nixpkgs.nixlore.dev>
In-Reply-To: <529277@nixpkgs.nixlore.dev>
References: <529277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529277#pullrequestreview-5261824639
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The fix works here on latest Flatpak, running `fc-list` inside the sandoxes show correctly all my fonts in `/run/host/fonts`.

Reviewed-by: LuckShiba <LuckShiba@users.noreply.github.com>
