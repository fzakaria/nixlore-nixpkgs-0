From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 11:45:32 +0000
Message-ID: <541746.c4991434741@nixpkgs.nixlore.dev>
In-Reply-To: <541746@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#issuecomment-4991434741
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits:

- `python3Packages.beets: organize single-plugin passthru tests`
- `python3Packages.beets: improve single-plugin test diagnostics`

Should be squashed into the the main commit of the PR:

- `python3Packages.beets: add single-plugin passthru tests`

Without this rebase, it makes it hard for me to review.
