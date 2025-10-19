From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcava: 0.10.4 -> 0.10.6
Date: Sun, 19 Oct 2025 19:27:35 +0000
Message-ID: <452468.r3354641508@nixpkgs.nixlore.dev>
In-Reply-To: <452468@nixpkgs.nixlore.dev>
References: <452468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452468#pullrequestreview-3354641508
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR and #453430 fix each other's build failures on astal and hyprpanel, so they should be merged at the same time

Waybar does not seem to support the new version yet.
https://gist.github.com/PerchunPak/23f1e83456e45210b2de1f98acc121fe

EDIT: Seems like waybar already updated libcava version in master
https://github.com/Alexays/Waybar/commit/84ec25bbebef8a9ce0720675214a078808e73c39

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
