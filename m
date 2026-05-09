From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Sat, 09 May 2026 20:52:09 +0000
Message-ID: <504660.rc3213876777@nixpkgs.nixlore.dev>
In-Reply-To: <504660.rc3211690883@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev> <504660.rc3211690883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#discussion_r3213876777
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix

The stub version causes a segfault in the check phase.
Added a comment.
