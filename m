From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.67.1 -> 1.68.1
Date: Sun, 05 Apr 2026 19:09:41 +0000
Message-ID: <505021.c4189374279@nixpkgs.nixlore.dev>
In-Reply-To: <505021@nixpkgs.nixlore.dev>
References: <505021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505021#issuecomment-4189374279
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Targeting staging as this might be unstable and break a lot of packages.

I believe that's unlikely.  But we need to target `staging` because it *rebuilds* lots of packages.
