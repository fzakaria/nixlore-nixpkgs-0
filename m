From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-autoconf: remove and alias duplicate package of util-macros
Date: Thu, 21 Aug 2025 07:36:10 +0000
Message-ID: <435441.c3209366866@nixpkgs.nixlore.dev>
In-Reply-To: <435441@nixpkgs.nixlore.dev>
References: <435441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435441#issuecomment-3209366866
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has a much lower rebuild count so it could go straight to master. The advantage would be that people get the improvement sooner, the disadvantage is that it'd be a merge conflict when merging staging.

This issue has been around for long enough that I'd prefer to just wait for the staging cycle instead of merging this PR.
