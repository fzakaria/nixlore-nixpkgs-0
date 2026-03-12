From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: swap to CMake build to resolve duplicate symbols on aarch64
Date: Thu, 12 Mar 2026 17:24:42 +0000
Message-ID: <499299.c4048599002@nixpkgs.nixlore.dev>
In-Reply-To: <499299@nixpkgs.nixlore.dev>
References: <499299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499299#issuecomment-4048599002
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it will be great to make it work on all platforms within this PR already (reasonably well), so that afterwards on staging we can simply revert that commit I pushed.
