From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] mesa.llvmpipeHook: fix GLX, add GBM, add comments
Date: Sat, 26 Jul 2025 12:00:09 +0000
Message-ID: <428569.c3121694623@nixpkgs.nixlore.dev>
In-Reply-To: <428569@nixpkgs.nixlore.dev>
References: <428569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428569#issuecomment-3121694623
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should be relying on rusticl-on-llvmpipe, which is explicitly experimental.
