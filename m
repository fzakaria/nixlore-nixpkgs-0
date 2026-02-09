From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vikunja, vikunja-desktop: 1.0.0 -> 1.1.0
Date: Mon, 09 Feb 2026 14:55:29 +0000
Message-ID: <488745.rc2783096837@nixpkgs.nixlore.dev>
In-Reply-To: <488745@nixpkgs.nixlore.dev>
References: <488745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488745#discussion_r2783096837
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/update.sh b/pkgs/by-name/vi/vikunja-desktop/update.sh

We don't need a custom update script for the desktop package. See this from my duplicate PR https://github.com/NixOS/nixpkgs/pull/488748/changes/00905ec9ce56dc084de385d30b424f1c33d03b46
