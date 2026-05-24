From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistral-common: 1.8.8 -> 1.11.0
Date: Sun, 24 May 2026 17:40:06 +0000
Message-ID: <512667.c4529501701@nixpkgs.nixlore.dev>
In-Reply-To: <512667@nixpkgs.nixlore.dev>
References: <512667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512667#issuecomment-4529501701
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I added them since they were listed in the `pyroject.toml`'s `build-system.requires`, but you're right. It builds without both of those so I've removed them.
