From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libvncserver: backport CVE-2026-32853 and CVE-2026-32854 fixes
Date: Sun, 02 Aug 2026 19:02:08 +0000
Message-ID: <548487.r4839493555@nixpkgs.nixlore.dev>
In-Reply-To: <548487@nixpkgs.nixlore.dev>
References: <548487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548487#pullrequestreview-4839493555
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed against the merged change from #545890:
- the cherry-pick is patch-equivalent
- `libvncserver` and `multivnc` build on x86_64-linux
- the fix is appropriate for `release-26.05`

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
