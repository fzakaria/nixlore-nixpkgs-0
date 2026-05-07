From: "jesseylin" <jesseylin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin: remove upstream tests in installCheck
Date: Thu, 07 May 2026 22:24:45 +0000
Message-ID: <429669.c4401617757@nixpkgs.nixlore.dev>
In-Reply-To: <429669@nixpkgs.nixlore.dev>
References: <429669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429669#issuecomment-4401617757
X-GitHub-Login: jesseylin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern was for users installing `julia-bin` and there is a Hydra cache miss (pretty frequent for me on aarch64-darwin). But we can close this
