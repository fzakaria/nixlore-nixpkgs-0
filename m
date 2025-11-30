From: "DominicWrege" <DominicWrege@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-bin-unwrapped: 143.0.4-1 -> 146.0.1-1
Date: Sun, 30 Nov 2025 19:52:19 +0000
Message-ID: <464467.c3593223219@nixpkgs.nixlore.dev>
In-Reply-To: <464467@nixpkgs.nixlore.dev>
References: <464467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464467#issuecomment-3593223219
X-GitHub-Login: DominicWrege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On start, it crashes:

```
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.196331) [GFX1-]: glxtest: libEGL missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.196331) |[1][GFX1-]: glxtest: EGL test failed (t=0.196331) [GFX1-]: glxtest: EGL test failed
```
