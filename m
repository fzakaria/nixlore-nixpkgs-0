From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar-niri-windows: init at 2.3.1
Date: Tue, 26 May 2026 19:33:01 +0000
Message-ID: <492718.c4547926406@nixpkgs.nixlore.dev>
In-Reply-To: <492718@nixpkgs.nixlore.dev>
References: <492718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492718#issuecomment-4547926406
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the build time is very long (but the CPU is not very busy).

I just patched it with https://github.com/calico32/waybar-niri-windows/pull/18 in the hope that the panic will go away...
