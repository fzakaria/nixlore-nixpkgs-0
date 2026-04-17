From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: 1.7.2 -> 1.8.0
Date: Fri, 17 Apr 2026 01:34:39 +0000
Message-ID: <509409.r4125540444@nixpkgs.nixlore.dev>
In-Reply-To: <509409@nixpkgs.nixlore.dev>
References: <509409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509409#pullrequestreview-4125540444
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This release drops support for KiCAD versions older than 0.9, which we don't have in Nixpkgs. Although I haven't tested this beyond building locally, I'm merging the PR since it looks fine and the update is [encouraged upstream](https://github.com/yaqwsx/KiKit/releases/tag/v1.8.0).

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
