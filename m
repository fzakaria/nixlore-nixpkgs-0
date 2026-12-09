From: "mreichardt95" <mreichardt95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awakened-poe-trade: switch to finalAttrs and appimageTools.wrapType2
Date: Wed, 09 Dec 2026 18:09:29 +0000
Message-ID: <591813.r6266389282@nixpkgs.nixlore.dev>
In-Reply-To: <591813@nixpkgs.nixlore.dev>
References: <591813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591813#pullrequestreview-6266389282
X-GitHub-Login: mreichardt95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just found out about `meta.knownVulnerabilities`. If we use the bundled EOL Electron version the package should be labeled accordingly.
