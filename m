From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove Mesa dependencies
Date: Sun, 10 May 2026 13:45:27 +0000
Message-ID: <518611.r4259434555@nixpkgs.nixlore.dev>
In-Reply-To: <518611@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611#pullrequestreview-4259434555
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please educate us why we shouldn't depend on mesa, pr description lack this information or any links to documentation. 
You can read my reasoning to include mesa in playwright in https://github.com/NixOS/nixpkgs/pull/510475#discussion_r3090875429

This pr in current form just breaks playwright on linux so we need to find an alternative solution.
