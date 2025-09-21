From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn: 12.1.0.17900 -> 12.1.2.22571
Date: Sun, 21 Sep 2025 05:51:08 +0000
Message-ID: <441614.c3315522592@nixpkgs.nixlore.dev>
In-Reply-To: <441614@nixpkgs.nixlore.dev>
References: <441614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441614#issuecomment-3315522592
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pokon548* can you review this pr again and confirm whether the CEF issues exist.

Hmm, I tested this PR another time using `nix-shell -p`, looks like CEF actually works this way, but not by using `nixpkgs-review pr`. Strange. Anyway, this PR looks good for me now.
