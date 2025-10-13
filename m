From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] build(deps): bump cachix/install-nix-action from 31.7.0 to 31.8.0
Date: Mon, 13 Oct 2025 15:43:55 +0000
Message-ID: <451700.c3398054899@nixpkgs.nixlore.dev>
In-Reply-To: <451700@nixpkgs.nixlore.dev>
References: <451700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451700#issuecomment-3398054899
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I found [that PR](https://github.com/NixOS/nixpkgs/pull/450451) after writing the comment.

I did see that the `parse` steps in CI were taking 5 minutes after merging this. That seems long.
