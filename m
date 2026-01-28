From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phantom: install .desktop, fix mainProgram
Date: Wed, 28 Jan 2026 01:19:06 +0000
Message-ID: <484599.r3714181181@nixpkgs.nixlore.dev>
In-Reply-To: <484599@nixpkgs.nixlore.dev>
References: <484599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484599#pullrequestreview-3714181181
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

so generally PRs should target the `master` branch, unless you're doing something complicated/backporting/bumping a package that causes massive rebuilds.

also, no need for the super verbose commit message/pr title. something like:
`phanton: install .desktop, fix mainProgram` is good. If needed, you can add extra in the commit description

nice work and thanks for your contribution!
