From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Wed, 03 Dec 2025 15:38:44 +0000
Message-ID: <464965.c3607458567@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3607458567
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#464965 (comment)](https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3607340130) ~I'll check it out in the morning~ where approve button ? :)

Does it actually work for you? I just get a blank window with EGL warnings. 

```bash
./result/bin/selfservice
WaylandCompositor requires eglBindWaylandDisplayWL, eglUnbindWaylandDisplayWL and eglQueryWaylandBuffer.
Nested Wayland compositor could not initialize EGL
```
