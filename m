From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Wed, 06 May 2026 02:06:18 +0000
Message-ID: <498040.c4384564686@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4384564686
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For mistral-common, I've opened https://github.com/NixOS/nixpkgs/pull/512667. vllm 0.19.0 depends on mistral-common>=1.10.0, and It looks like vllm 0.20.0 is about to be release which depends on mistral-common>=1.11.0.

It seems like vllm 0.16.0 already has this dependency. I have the same issue on nixos-unstable.
