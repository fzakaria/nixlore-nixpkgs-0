From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libheif: backport fix for CVE-2025-68431, finalAttrs
Date: Thu, 22 Jan 2026 00:53:26 +0000
Message-ID: <482461.r3690104458@nixpkgs.nixlore.dev>
In-Reply-To: <482461@nixpkgs.nixlore.dev>
References: <482461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482461#pullrequestreview-3690104458
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It can be updated to 1.21 on `master`, yes?

This should just target 25.11. Please also split the `finalAttrs` change into its own commit, if possible.
