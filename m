From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.3.2 -> 1.4
Date: Fri, 06 Nov 2026 15:06:36 +0000
Message-ID: <583641.c6688020856@nixpkgs.nixlore.dev>
In-Reply-To: <583641@nixpkgs.nixlore.dev>
References: <583641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583641#issuecomment-6688020856
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd lean towards just biting off an upgrade depending on how the staging-next cycle with this commit goes... if we see any breakage it's likely to be compile-time breakage that can be backported
