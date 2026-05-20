From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Wed, 20 May 2026 06:49:16 +0000
Message-ID: <488117.c4495407708@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4495407708
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use `GGML_BACKEND_DL` to support both AMD ROCm + NVIDIA CUDA?

#518204
