From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport Release 26.05] openjdk{8,11,17,21,25}: security updates
Date: Wed, 18 Nov 2026 15:00:04 +0000
Message-ID: <589899.c6982307497@nixpkgs.nixlore.dev>
In-Reply-To: <589899@nixpkgs.nixlore.dev>
References: <589899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589899#issuecomment-6982307497
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-default versions taken together are (from my brief testing) also a mass rebuild (~1000 packages), so they may need to all be on staging.

I personally think it is worth merging into release as quickly as possible, but I don't feel confident enough to make that call by myself. If staging gets merged into release quickly enough, then it doesn't matter that much.
