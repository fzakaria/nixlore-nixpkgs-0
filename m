From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kimai: 2.62.0 -> 2.65.0
Date: Sun, 06 Sep 2026 20:18:38 +0000
Message-ID: <560658.c5561904473@nixpkgs.nixlore.dev>
In-Reply-To: <560658@nixpkgs.nixlore.dev>
References: <560658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560658#issuecomment-5561904473
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Test passes locally.
- Contains non-breaking features, bugfixes, and security fixes.
  - In particular, 2.63.0 fixes 1 CVE, and 2.65.0 fixes 3 CVEs.
- Fixes #559499 for NixOS 26.05.

@NixOS/nixpkgs-merge-bot merge
