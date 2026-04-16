From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Thu, 16 Apr 2026 15:38:58 +0000
Message-ID: <489526.c4261366031@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-4261366031
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac @ofalvai can you have a final look over this? @06kellyjac You can also merge it directly if you are satisfied.

Edit: I had to rebase and update rusty_v8 to 147.1.0. It built sucessfully on x86_64-linux and aarch64-darwin. I also squashed all the commits again.
