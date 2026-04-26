From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk-serif: use installFonts, finalAttrs and rootDir
Date: Sun, 26 Apr 2026 01:03:34 +0000
Message-ID: <513540.c4320955035@nixpkgs.nixlore.dev>
In-Reply-To: <513540@nixpkgs.nixlore.dev>
References: <513540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513540#issuecomment-4320955035
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leana8959 I see that you're listed as a maintainer. Heads up that GitHub won't let me add you as a reviewer directly; attempting to do so results in a 422:

```console
$ gh pr edit 513540 --repo NixOS/nixpkgs --add-reviewer leana8959  
HTTP 422: Reviews may only be requested from collaborators. One or more of the users or teams you specified is not a collaborator of the NixOS/nixpkgs repository. (https://api.github.com/repos/NixOS/nixpkgs/pulls/513540/requested_reviewers)
```
