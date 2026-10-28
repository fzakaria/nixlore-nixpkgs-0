From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Packages to be orphaned (please consider adopting)
Date: Wed, 28 Oct 2026 19:04:36 +0000
Message-ID: <576945.c6478042973@nixpkgs.nixlore.dev>
In-Reply-To: <576945@nixpkgs.nixlore.dev>
References: <576945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576945#issuecomment-6478042973
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't be dropped right now due to breaking changes being restricted:
> 
>     * `apfs-fuse`: [Abandoned? sgan81/apfs-fuse#217](https://github.com/sgan81/apfs-fuse/issues/217)
> 
>     * `python3Packages.mkdocs-drawio-exporter`: Archived on 2025-08-25
> 
>     * `wash-cli`: Archived on 2026-10-16

If they are leaf packages, [dropping them is allowed](https://github.com/NixOS/nixpkgs/pull/578188#issuecomment-6383548490).
