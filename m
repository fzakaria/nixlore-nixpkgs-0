From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uv: 0.8.6 -> 0.8.11
Date: Fri, 15 Aug 2025 20:33:33 +0000
Message-ID: <432133.c3192669566@nixpkgs.nixlore.dev>
In-Reply-To: <432133@nixpkgs.nixlore.dev>
References: <432133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432133#issuecomment-3192669566
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why I added the nixpkgs version as the final fallback, so that we are guaranteed to always find our binary, in case no other instance has been specified.
