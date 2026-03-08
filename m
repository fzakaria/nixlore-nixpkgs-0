From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sun, 08 Mar 2026 21:44:11 +0000
Message-ID: <498040.c4020077097@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4020077097
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, maybe I should split opentelemetry changes into another PR. Relaxing dependencies for opentelemetry-semantic-conventions-ai doesn't help, as it fails at runtime otherwise.
