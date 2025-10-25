From: "b333z" <b333z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: Constant timeouts
Date: Sat, 25 Oct 2025 08:04:45 +0000
Message-ID: <453955.c3446160220@nixpkgs.nixlore.dev>
In-Reply-To: <453955@nixpkgs.nixlore.dev>
References: <453955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453955#issuecomment-3446160220
X-GitHub-Login: b333z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen these timeouts too, I tried the claude-code over at https://github.com/numtide/nix-ai-tools and it seems OK.

Not sure whats different, nix-ai-tools is a slightly newer version (currently 2.0.26), and it wraps in a few more env variables, not sure if any other differences in the derivations...
