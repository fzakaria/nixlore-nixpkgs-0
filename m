From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: init at 2.3.0
Date: Mon, 15 Jun 2026 05:06:35 +0000
Message-ID: <531832.rc3411145576@nixpkgs.nixlore.dev>
In-Reply-To: <531832@nixpkgs.nixlore.dev>
References: <531832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531832#discussion_r3411145576
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/release-data.json b/pkgs/by-name/ze/zennotes-desktop/release-data.json

Why did you decide to put the version and hashes in this file? I don't really see a reason for it except if one wants multiple versions of a package in `nixpkgs` simultaneously.
