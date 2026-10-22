From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: patch more hardcoded ffmpeg
Date: Thu, 22 Oct 2026 21:12:40 +0000
Message-ID: <577439.c6351428808@nixpkgs.nixlore.dev>
In-Reply-To: <577439@nixpkgs.nixlore.dev>
References: <577439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577439#issuecomment-6351428808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
patching file frigate/util/config.py
patching file frigate/record/export.py
Hunk #1 succeeded at 623 with fuzz 2 (offset -505 lines).
```

That's a bit much and git won't even apply it cleanly back onto 0.18.2.
