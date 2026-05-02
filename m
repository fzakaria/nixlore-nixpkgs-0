From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-unwrapped: fix cross compilation
Date: Sat, 02 May 2026 04:52:42 +0000
Message-ID: <515697.c4362988328@nixpkgs.nixlore.dev>
In-Reply-To: <515697@nixpkgs.nixlore.dev>
References: <515697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515697#issuecomment-4362988328
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting to draft as though this fixes the immediate problem with the cross compilation, it breaks later. However, both x86_64-linux and aarch64 builds natively, and sucessfully compiles fd and ripgrep.
