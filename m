From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrizer: 0.2 -> 0.3
Date: Fri, 05 Sep 2025 14:46:12 +0000
Message-ID: <430623.c3258615863@nixpkgs.nixlore.dev>
In-Reply-To: <430623@nixpkgs.nixlore.dev>
References: <430623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430623#issuecomment-3258615863
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to try `fetchpatch` instead of `fetchpatch2`; c.f. a similar fix here: https://github.com/NixOS/nixpkgs/pull/437544
