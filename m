From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 1.7.2 -> 1.7.3
Date: Tue, 10 Nov 2026 09:19:37 +0000
Message-ID: <584632.r5839467710@nixpkgs.nixlore.dev>
In-Reply-To: <584632@nixpkgs.nixlore.dev>
References: <584632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584632#pullrequestreview-5839467710
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- License still matches the upstream license.
- The package builds.
  `nix build github:r-ryantm/nixpkgs/d98b472b4374a43110383b9eb7116e6a87e97ff8#cherrytree`
- The binary runs.
  `./result/bin/cherrytree`

https://github.com/user-attachments/assets/20ffef74-0206-4f15-8e0f-03624baef19d

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
