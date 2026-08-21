From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Fri, 21 Aug 2026 10:27:01 +0000
Message-ID: <552051.rc3829459910@nixpkgs.nixlore.dev>
In-Reply-To: <552051.rc3827345541@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev> <552051.rc3827345541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#discussion_r3829459910
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix

Huh...
I'm okay with reverting the change to TCLLIBPATH...
Do we know which part of the test broke? Is there a longer log that has more info, or this is all?
