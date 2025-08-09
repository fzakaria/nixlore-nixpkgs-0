From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup.sh, bash: isELF & isMachO no longer works with bash 5.3, which affects some wrapper (e.g. wrapQtAppsHook)
Date: Sat, 09 Aug 2025 02:15:07 +0000
Message-ID: <431934.c3169658535@nixpkgs.nixlore.dev>
In-Reply-To: <431934@nixpkgs.nixlore.dev>
References: <431934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431934#issuecomment-3169658535
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much! I can confirm locally this fixes the issue! The ticket should be automatically closed once https://github.com/NixOS/nixpkgs/pull/432097 reaches master.
