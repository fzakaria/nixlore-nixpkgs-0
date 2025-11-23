From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sun, 23 Nov 2025 19:20:25 +0000
Message-ID: <451447.c3568257940@nixpkgs.nixlore.dev>
In-Reply-To: <451447@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#issuecomment-3568257940
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed merge conflicts, updated with two recent evals ([1820323](https://hydra.nixos.org/eval/1820323) and [1820232](https://hydra.nixos.org/eval/1820232), and updated the date in the comments.

All packages stayed broken, so there were no changes except from the find-replace and removing a file that had a conflict. Therefore I could not have introduced new issues (except, I suppose, from find-replacing the comments).
