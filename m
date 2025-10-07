From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: patch 2.44 with backported 2.45 CVE fixes
Date: Tue, 07 Oct 2025 06:40:00 +0000
Message-ID: <449250.r3308633631@nixpkgs.nixlore.dev>
In-Reply-To: <449250@nixpkgs.nixlore.dev>
References: <449250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449250#pullrequestreview-3308633631
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- checked that these diffs are the same as linked from NVD for these two CVEs, modulo whitespace
- CI doesn't look bad, let's try at least stdenv on Hydra

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
