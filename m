From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [25.05] telegram-desktop: 5.13.1 -> 6.0.2, tdlib: 1.8.47 -> 1.8.52, update forks
Date: Thu, 14 Aug 2025 12:07:08 +0000
Message-ID: <433177.c3188220279@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177#issuecomment-3188220279
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have a consensus on the binary renames? I don't see this as a huge problem as the majority of users would launch them via .desktop anyway.

+1. I think I said that before when I did https://github.com/NixOS/nixpkgs/pull/414062... But then someone asked me to document is as a breaking change for 25.11, so I did. But if this counts as breaking for the next release, we should probably temporarily do the [workaround you suggested](https://github.com/NixOS/nixpkgs/pull/414062#pullrequestreview-2906416191) for the current release...
