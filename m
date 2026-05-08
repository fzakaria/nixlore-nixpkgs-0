From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.125.0 -> 0.128.0
Date: Fri, 08 May 2026 18:28:12 +0000
Message-ID: <515153.c4408895042@nixpkgs.nixlore.dev>
In-Reply-To: <515153@nixpkgs.nixlore.dev>
References: <515153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515153#issuecomment-4408895042
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to reach timeout on Hydra for darwin. Do we actually hit the limits as stated in the comment?

Times out after 5h 25m https://hydra.nixos.org/build/327866711
