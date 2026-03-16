From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandcamp-dl: init at 0.0.17
Date: Mon, 16 Mar 2026 09:59:00 +0000
Message-ID: <466547.c4066479468@nixpkgs.nixlore.dev>
In-Reply-To: <466547@nixpkgs.nixlore.dev>
References: <466547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466547#issuecomment-4066479468
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a merge conflict that needs fixing, and the commit names need to follow https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

from a quick glance: drop the merge commit - rebase on master instead, and squash 'apply suggestions' into the 'init at 0.0.17' commit (of which there should only be one)
