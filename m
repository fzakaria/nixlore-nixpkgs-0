From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_24: fd tracking warnings ("opened in unmanaged mode twice") on aarch64-darwin due to libcxx 21 change
Date: Sun, 28 Jun 2026 08:01:24 +0000
Message-ID: <536039.c4825319888@nixpkgs.nixlore.dev>
In-Reply-To: <536039@nixpkgs.nixlore.dev>
References: <536039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536039#issuecomment-4825319888
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's interesting, I was pretty sure that I tried pinning to `llvmPackages_20` without seeing any improvements, but clearly I missed something. Thanks!
