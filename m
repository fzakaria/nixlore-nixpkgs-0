From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librechat: 0.8.0 -> 0.8.3
Date: Sun, 15 Mar 2026 17:45:50 +0000
Message-ID: <500160.c4063491771@nixpkgs.nixlore.dev>
In-Reply-To: <500160@nixpkgs.nixlore.dev>
References: <500160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500160#issuecomment-4063491771
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails to build on Linux (but passes on Darwin) because `vite` fails to exec
