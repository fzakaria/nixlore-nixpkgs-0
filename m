From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastdds: 3.6.1 -> 3.6.2
Date: Thu, 02 Jul 2026 20:59:09 +0000
Message-ID: <537837.r4621130048@nixpkgs.nixlore.dev>
In-Reply-To: <537837@nixpkgs.nixlore.dev>
References: <537837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537837#pullrequestreview-4621130048
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[The release](https://github.com/eProsima/Fast-DDS/releases/tag/v3.6.2) fixes a bunch of CVEs:
> [CVE-2025-63829](https://www.cve.org/CVERecord?id=CVE-2025-63829)
    [CVE-2025-65865](https://www.cve.org/CVERecord?id=CVE-2025-65865)
    [CVE-2026-45092](https://www.cve.org/CVERecord?id=CVE-2026-45092)
    [CVE-2026-45093](https://www.cve.org/CVERecord?id=CVE-2026-45093)
    [CVE-2026-45094](https://www.cve.org/CVERecord?id=CVE-2026-45094)
    [CVE-2026-45095](https://www.cve.org/CVERecord?id=CVE-2026-45095)
    [CVE-2026-45096](https://www.cve.org/CVERecord?id=CVE-2026-45096)
    [CVE-2026-45097](https://www.cve.org/CVERecord?id=CVE-2026-45097)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537837`
Commit: `02709853357944fea7679fd27cf46ee149a766f7`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fastdds

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
