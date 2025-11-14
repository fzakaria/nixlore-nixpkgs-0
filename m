From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4j-sniffer: drop
Date: Fri, 14 Nov 2025 06:54:43 +0000
Message-ID: <460712.r3463099179@nixpkgs.nixlore.dev>
In-Reply-To: <460712@nixpkgs.nixlore.dev>
References: <460712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460712#pullrequestreview-3463099179
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Given the consensus in #460711, the reasoning for this drop must be altered to align with the documentation. This package seems to be unmaintained (only bot commits for the past three years), so if it has few dependents in-tree and is generally unpopular, it can be removed.
