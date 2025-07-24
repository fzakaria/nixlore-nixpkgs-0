From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Thu, 24 Jul 2025 03:02:42 +0000
Message-ID: <425819.c3111792356@nixpkgs.nixlore.dev>
In-Reply-To: <425819@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#issuecomment-3111792356
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an output:

```
=> ./results/rapidraw-x86_64-linux/bin/rapidraw 
Set ORT_DYLIB_PATH to: /nix/store/ym2k5lqsj8n515l7spffsk8a1f88pcz9-rapidraw-1.2.11/lib/RapidRAW/resources/libonnxruntime.so
```

Why our wrapper doesn't take effect on this either?
