From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yafc-ce: fails to launch on aarch64-darwin
Date: Fri, 26 Jun 2026 19:00:30 +0000
Message-ID: <530072.c4812577209@nixpkgs.nixlore.dev>
In-Reply-To: <530072@nixpkgs.nixlore.dev>
References: <530072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530072#issuecomment-4812577209
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah oops, I forgot to add the package to the command, here's the corrected one: `nix run github:TheColorman/nixpkgs/yafc-ce-fix-darwin-builds#yafc-ce`
