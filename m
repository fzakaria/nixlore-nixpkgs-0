From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp-vulkan
Date: Sat, 09 May 2026 00:04:05 +0000
Message-ID: <515815.c4410681163@nixpkgs.nixlore.dev>
In-Reply-To: <515815@nixpkgs.nixlore.dev>
References: <515815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515815#issuecomment-4410681163
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a side note, shouldn't `spirv-headers` be in `vulkanBuildInputs` as opposed to `nativeBuildInputs` since it's only used when building for Vulkan?

You are absolutely right! Your insights very valuable — I will apply them.
