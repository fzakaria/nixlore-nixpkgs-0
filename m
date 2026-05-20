From: "DutchGerman" <DutchGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-05-08
Date: Wed, 20 May 2026 10:10:20 +0000
Message-ID: <517946.c4497214249@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4497214249
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `python3Packages.weasyprint` fails some tests now, repeatedly
>       https://hydra.nixos.org/build/328866826/nixlog/3/tail
>       maintainers: @DutchGerman @friedow
>       This update doesn't seem to help: [python3Packages.weasyprint: 68.0 -> 68.1 #494076](https://github.com/NixOS/nixpkgs/pull/494076)

https://github.com/NixOS/nixpkgs/pull/522184 should fix this
