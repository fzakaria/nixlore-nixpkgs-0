From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Fri, 13 Nov 2026 11:39:26 +0000
Message-ID: <571722.c6851757517@nixpkgs.nixlore.dev>
In-Reply-To: <571722@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#issuecomment-6851757517
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/cuda-maintainers Quick ping on this one — it packages Mesh LLM (inference runtime over llama.cpp) with CUDA and ROCm backends. Everything builds and tests pass on x86_64, aarch64, and a Jetson Orin Nano. Anyone have a few minutes to take a look?
