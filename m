From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gnupg25: init at 2.5.24"
Date: Sat, 05 Dec 2026 16:55:52 +0000
Message-ID: <597953.c7441714040@nixpkgs.nixlore.dev>
In-Reply-To: <597953@nixpkgs.nixlore.dev>
References: <597953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597953#issuecomment-7441714040
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm asking you again: can we undo the change and focus on the original PR which seems ready?

You don't need to revoke my PR to merge yours. Just rebase your PR on top of the current `master` and then merge it. You can make any improvement or technical change to the package that you want without revoking it first.

Out of curiosity: In what way is your PR actually different from mine? It seems to me that now that you've copied my patches, the only difference between the two is attribute name the package is stored under?
