From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] hayabusa-sec: init at 3.3.0-unstable-2025-07-17
Date: Mon, 28 Jul 2025 21:25:14 +0000
Message-ID: <428063.c3129930470@nixpkgs.nixlore.dev>
In-Reply-To: <428063@nixpkgs.nixlore.dev>
References: <428063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428063#issuecomment-3129930470
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release
       > error: rustc 1.86.0 is not supported by the following packages:
       >   hayabusa@3.4.0-dev requires rustc 1.87.0
       >   hayabusa@3.4.0-dev requires rustc 1.87.0
 ```
