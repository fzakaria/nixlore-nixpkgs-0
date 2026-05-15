From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.12.3 -> 1.12.4
Date: Fri, 15 May 2026 21:40:59 +0000
Message-ID: <520544.r4301553856@nixpkgs.nixlore.dev>
In-Reply-To: <520544@nixpkgs.nixlore.dev>
References: <520544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520544#pullrequestreview-4301553856
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ /nix/store/lfaa3z5pmrqvi1n1544xyg763w098n06-vulnix-1.12.4/bin/vulnix --system
109 derivations with active advisories

------------------------------------------------------------------------
Diff-1.0.2

/nix/store/r4vqq3r43zb14ji6wsfaa3wj97qc1r22-Diff-1.0.2.drv
CVE                                                CVSSv3
https://nvd.nist.gov/vuln/detail/CVE-2024-13278    9.1

------------------------------------------------------------------------
ShellCheck-0.11.0

/nix/store/ll3afsqfbalx77jgvg6s6491ivpq2ihp-ShellCheck-0.11.0.drv
CVE                                                CVSSv3
https://nvd.nist.gov/vuln/detail/CVE-2021-28794    9.8

And pages and pages.
```

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
