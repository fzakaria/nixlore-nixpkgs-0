From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: fix darwin build
Date: Tue, 24 Mar 2026 11:36:23 +0000
Message-ID: <503001.c4117487326@nixpkgs.nixlore.dev>
In-Reply-To: <503001@nixpkgs.nixlore.dev>
References: <503001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503001#issuecomment-4117487326
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aha, so this is [plougher/squashfs-tools#356](https://github.com/plougher/squashfs-tools/pull/356).

...that would have been a convenient link for me to include here, wouldn't it... (sorry about that!)

> It is merged upstream, can you add a comment to explain that it’s a patch for an issue in 4.9.5 with a reminder to remove the patch again in the next update? I suppose it would fail to apply and we would notice, but still it’s good have some trace of why the patch is needed in the package source code itself.

Done (thanks for the explanation, still getting the hang of what's typically included in code versus commit message versus pull request description).
