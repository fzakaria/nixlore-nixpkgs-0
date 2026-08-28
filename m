From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 3.4.13 -> 3.4.15
Date: Fri, 28 Aug 2026 17:19:25 +0000
Message-ID: <552886.r5053407655@nixpkgs.nixlore.dev>
In-Reply-To: <552886@nixpkgs.nixlore.dev>
References: <552886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552886#pullrequestreview-5053407655
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fixes CVE-2026-68514, CVE-2026-68513, CVE-2026-62986, CVE-2026-61703, CVE-2026-59985, CVE-2026-59984, CVE-2026-59983, CVE-2026-59982, CVE-2026-59981, CVE-2026-59189, CVE-2026-59186, CVE-2026-59981, CVE-2026-59189, CVE-2026-59187, CVE-2026-59186, CVE-2026-59184, CVE-2026-61555, CVE-2026-59183, and several others that do not have numbers assigned. builds seem fine across our three main platforms, and diff is large but looks mostly benign at a quick skim.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
