From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: move rtp config to lua file
Date: Tue, 14 Apr 2026 20:42:28 +0000
Message-ID: <503507.c4247012714@nixpkgs.nixlore.dev>
In-Reply-To: <503507@nixpkgs.nixlore.dev>
References: <503507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503507#issuecomment-4247012714
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home-manager can just override the wrapper build phase to avoid wrapping rather than generating code that can be disabled which is ugly. Closing
