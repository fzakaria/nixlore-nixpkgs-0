From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: guard CUDA-related `meta.problems` behind `cudaSupport`
Date: Fri, 13 Nov 2026 20:12:27 +0000
Message-ID: <583831.c6863715413@nixpkgs.nixlore.dev>
In-Reply-To: <583831@nixpkgs.nixlore.dev>
References: <583831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583831#issuecomment-6863715413
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, that new failure to build is unrelated to that PR, it's due to https://github.com/NixOS/nixpkgs/issues/583842
