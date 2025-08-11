From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Mon, 11 Aug 2025 22:50:46 +0000
Message-ID: <427944.c3177119118@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3177119118
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this expected to work on a `gfx906`? If so I can help test.

Yeah! [Trying out gfx9-generic](https://github.com/NixOS/nixpkgs/pull/427944/files#diff-27b84dc09b481d8d741a78889e4bd965217b0f6bdef0da5420c8a196903666c4R199) to save how many separate kernels are needed and it'd be great to confirm it works correctly on 906
