From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Thu, 06 Nov 2025 16:04:47 +0000
Message-ID: <426525.rc2499659781@nixpkgs.nixlore.dev>
In-Reply-To: <426525.rc2499640339@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.rc2499640339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2499659781
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch b/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch

See TeamFlos/phira#573. It currently cannot be merged upstream because it breaks build on Windows.
