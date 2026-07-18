From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stanza: 1.13.0 -> 1.14.0
Date: Sat, 18 Jul 2026 16:52:57 +0000
Message-ID: <542714.c5012109636@nixpkgs.nixlore.dev>
In-Reply-To: <542714@nixpkgs.nixlore.dev>
References: <542714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542714#issuecomment-5012109636
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a backport due to:

- https://github.com/stanfordnlp/stanza/security/advisories/GHSA-2fwf-f686-7p34
- https://github.com/stanfordnlp/stanza/security/advisories/GHSA-487q-m798-cp85
- https://github.com/stanfordnlp/stanza/security/advisories/GHSA-c9h2-qmqw-qf6h
