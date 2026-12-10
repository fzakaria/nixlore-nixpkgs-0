From: "maltuned" <maltuned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-nyanpasu: 1.6.1 -> 2.0.1 & init module nixos/clash-nyanpasu
Date: Thu, 10 Dec 2026 08:42:51 +0000
Message-ID: <595008.c7580325845@nixpkgs.nixlore.dev>
In-Reply-To: <595008@nixpkgs.nixlore.dev>
References: <595008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595008#issuecomment-7580325845
X-GitHub-Login: maltuned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210084251._P8z-NeAATgl5rM1gRMZshy9C1vpnvW13miE9EyU9sg@z>

Since Clash Nyanpasu supports a variety of kernels, maybe it's more practical to make the kernel package configurable instead of linking all of them at build time.
