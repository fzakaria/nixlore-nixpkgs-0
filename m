From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: set SYSTEMD_LOCALE_DIRECTORY to /run/current-system/sw/lib/locale
Date: Sat, 14 Nov 2026 20:21:56 +0000
Message-ID: <588148.r5906911869@nixpkgs.nixlore.dev>
In-Reply-To: <588148@nixpkgs.nixlore.dev>
References: <588148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588148#pullrequestreview-5906911869
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Definitely not the right approach. A patch is not justified here. Instead we can do what @GrimmTheShrimp suggested and set the env variable.
