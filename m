From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 5.8.7 -> 5.8.8
Date: Mon, 05 Oct 2026 22:36:56 +0000
Message-ID: <569903.c6004591026@nixpkgs.nixlore.dev>
In-Reply-To: <569903@nixpkgs.nixlore.dev>
References: <569903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569903#issuecomment-6004591026
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-linux`
> ❌ 4 packages failed to build:
> 
>     * glances
> 
>     * snouty
> 
>     * ramalama
> 
>     * podman-desktop

The glances and snouty failures are probably transient failures like in #565564; not sure about the other two.
