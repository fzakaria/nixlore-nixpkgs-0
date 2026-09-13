From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: 2.4.3 -> 2.4.4-unstable-2026-08-11; modernize
Date: Sun, 13 Sep 2026 16:10:34 +0000
Message-ID: <493465.r5191310852@nixpkgs.nixlore.dev>
In-Reply-To: <493465@nixpkgs.nixlore.dev>
References: <493465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493465#pullrequestreview-5191310852
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Confirmed all working! Still showing some minor errors in the log:

```
INFO: SDL_INIT_AUDIO failed:

...

[ERROR] Error deleting saves/tsave.vvv
```

It actually deleted fine, so it's not really an issue.

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
