From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrappers: build with -static-pie
Date: Mon, 07 Dec 2026 01:21:50 +0000
Message-ID: <597236.r6214475793@nixpkgs.nixlore.dev>
In-Reply-To: <597236@nixpkgs.nixlore.dev>
References: <597236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597236#pullrequestreview-6214475793
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixosTests.wrappers` built fine on aarch64-linux for me, at least after rebasing on current nixos-unstable (c5553051)

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
