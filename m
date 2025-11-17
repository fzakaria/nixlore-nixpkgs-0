From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross: Add 64-bit big-endian POWER
Date: Mon, 17 Nov 2025 08:10:21 +0000
Message-ID: <443234.r3471462033@nixpkgs.nixlore.dev>
In-Reply-To: <443234@nixpkgs.nixlore.dev>
References: <443234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443234#pullrequestreview-3471462033
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There isn't any support guarantee for `ppc64be`, so I think this PR is perfectly fine as it is. I think the failing packages can be fixed on their own time, in subsequent PRs.

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
