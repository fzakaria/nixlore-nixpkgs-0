From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker_28: 28.3.2 -> 28.3.3, docker_25: 25.0.11 -> 25.0.12
Date: Mon, 04 Aug 2025 11:56:47 +0000
Message-ID: <429659.c3150314627@nixpkgs.nixlore.dev>
In-Reply-To: <429659@nixpkgs.nixlore.dev>
References: <429659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429659#issuecomment-3150314627
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sentientmonkey We usually stick to the versions used by upstream, which is still on ` v1.7.27`:
https://github.com/moby/moby/tree/v28.3.3/hack/dockerfile/install/
IMO the correct place to bump this dependency would be in the upstream project.
