From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: Use dlopen ELF notes
Date: Mon, 23 Mar 2026 19:04:48 +0000
Message-ID: <500935.c4113030034@nixpkgs.nixlore.dev>
In-Reply-To: <500935@nixpkgs.nixlore.dev>
References: <500935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500935#issuecomment-4113030034
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wonder if it would break the Radeon GPU Profiler and NSight too, then? Those would arguably be even higher impact than Renderdoc :/
