From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Thu, 09 Oct 2025 15:48:51 +0000
Message-ID: <449689.c3386416373@nixpkgs.nixlore.dev>
In-Reply-To: <449689@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#issuecomment-3386416373
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an idea what caused this regression? I tried building it on `nixos-unstable` (on Linux, with `stdenv` replaced for `clangStdenv`) and it is also 3.24.49 there and it still builds.

No idea, unfortunately 😞 .
I have updated the patch description and the commit message, thanks for the feedback and the research!
