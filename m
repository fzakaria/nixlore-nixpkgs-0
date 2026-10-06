From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: fix darwin build issue
Date: Tue, 06 Oct 2026 12:58:52 +0000
Message-ID: <570808.r5428701594@nixpkgs.nixlore.dev>
In-Reply-To: <570808@nixpkgs.nixlore.dev>
References: <570808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570808#pullrequestreview-5428701594
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

sorry! should've tested darwin after seeing the conditional login while upgrading.

i don't have a graphical darwin machine to actually test the program with, but built on a remote builder and verified that the output in the plist file looks the same as prior to the update.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
