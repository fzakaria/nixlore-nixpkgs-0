From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Fri, 31 Jul 2026 19:37:09 +0000
Message-ID: <547426.c5146766995@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5146766995
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thumbs up for flipping the order to `$out/share/skills/$pname`. From what I've seen, most other directories in `/share` are also do it in that order, including icons, shellcompletions, manpages, systemd units, desktop items, etc.
