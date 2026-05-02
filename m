From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp-vulkan
Date: Sat, 02 May 2026 10:28:30 +0000
Message-ID: <515815.c4363591656@nixpkgs.nixlore.dev>
In-Reply-To: <515815@nixpkgs.nixlore.dev>
References: <515815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515815#issuecomment-4363591656
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this upstream, you can use the direct flake from the upstrema repo for the time being while I fix this:

https://github.com/ggml-org/llama.cpp/pull/21965
