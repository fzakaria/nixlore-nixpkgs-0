From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 20:47:59 +0000
Message-ID: <493934.c3969146870@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969146870
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issues on two systems, one VPS and one homelab. Also tried rebooting: didn't work.

Here are all my configs: https://github.com/rharish101/nix-configs. All my nspawn configs are located in `modules/containers/`.

EDIT: My logs also show the same error as @i-like-noodles.
