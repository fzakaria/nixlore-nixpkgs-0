From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "protobuf: 32.1 -> 33.0"
Date: Sun, 23 Nov 2025 16:36:12 +0000
Message-ID: <462737.c3568135406@nixpkgs.nixlore.dev>
In-Reply-To: <462737@nixpkgs.nixlore.dev>
References: <462737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462737#issuecomment-3568135406
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I confirm your finding that reverting PR #462702 would fix the `frigate` build (atop current master).
