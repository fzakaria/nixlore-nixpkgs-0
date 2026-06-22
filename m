From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] staging-nixos-25.11 merge for 2026-06-19
Date: Mon, 22 Jun 2026 13:31:07 +0000
Message-ID: <533282.c4768824026@nixpkgs.nixlore.dev>
In-Reply-To: <533282@nixpkgs.nixlore.dev>
References: <533282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533282#issuecomment-4768824026
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Expecting /nix/store/v8n13z1y0h9psm1v0pl7mg9817z8xwnd-linux-6.12.94/Image)

I built 6.12.94 on 25.11 locally, `Image` exists and the tests pass.

```
ls /nix/store/v8n13z1y0h9psm1v0pl7mg9817z8xwnd-linux-6.12.94
dtbs  Image  System.map
```
