From: "frozolotl" <frozolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 5.0.1 -> 5.1.0
Date: Tue, 24 Mar 2026 23:03:19 +0000
Message-ID: <502842.c4121977490@nixpkgs.nixlore.dev>
In-Reply-To: <502842@nixpkgs.nixlore.dev>
References: <502842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502842#issuecomment-4121977490
X-GitHub-Login: frozolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Successfully tested CUDA build and render on x86_64-linux, but ROCm is broken.

Thanks. ROCm is fixed now, as far as I can tell.
My machine does not support HIPRT, so that might be something to check still.
