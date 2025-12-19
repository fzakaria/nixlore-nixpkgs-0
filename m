From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: 11.4.2 -> 12.0 (+ ghidra-firmware-utils, wasm)
Date: Fri, 19 Dec 2025 14:43:27 +0000
Message-ID: <469200.c3675329232@nixpkgs.nixlore.dev>
In-Reply-To: <469200@nixpkgs.nixlore.dev>
References: <469200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469200#issuecomment-3675329232
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wanted to run `nixpkgs-review pr 469200` but that then tried to build swift on my local machine which failed after ~30 min. 
> I'll try again later

Swift is currently broken, a possible solution for the Ghidra extension specifically is [here](https://github.com/NixOS/nixpkgs/pull/461604).
