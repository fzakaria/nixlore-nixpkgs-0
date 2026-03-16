From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compressed-tensors: 0.14.0 -> 0.14.0.1
Date: Mon, 16 Mar 2026 17:06:19 +0000
Message-ID: <500453.c4069220826@nixpkgs.nixlore.dev>
In-Reply-To: <500453@nixpkgs.nixlore.dev>
References: <500453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500453#issuecomment-4069220826
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures on x86-64 trace back to a known issue in vllm 0.16.0 https://github.com/vllm-project/vllm/issues/35599
