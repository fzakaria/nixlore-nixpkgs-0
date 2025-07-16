From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readstat: fix build failure
Date: Wed, 16 Jul 2025 23:14:36 +0000
Message-ID: <425879.c3081701747@nixpkgs.nixlore.dev>
In-Reply-To: <425879@nixpkgs.nixlore.dev>
References: <425879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425879#issuecomment-3081701747
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change the commit message & PR title: there is no `python3Packages.readstat` package, only `readstat` or `python3Packages.pyreadstat`.
In this case `readstat` would be correct.
