From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.135.2 -> 1.136.0
Date: Sat, 16 Aug 2025 09:57:24 +0000
Message-ID: <433164.c3193549002@nixpkgs.nixlore.dev>
In-Reply-To: <433164@nixpkgs.nixlore.dev>
References: <433164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433164#issuecomment-3193549002
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the darwin tests failed because it can't listen on TCP/0? I'm not sure if that's a failure that's related to synapse itself?
