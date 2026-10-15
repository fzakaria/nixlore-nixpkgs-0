From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Thu, 15 Oct 2026 18:11:56 +0000
Message-ID: <557198.rc4286620789@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4286435218@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4286435218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4286620789
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/update.sh b/pkgs/by-name/pr/proton-drive-cli/update.sh

Thanks, removed. It works without the `cd` both when run from the nixpkgs root and via `maintainers/scripts/update.nix`.
