From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J: fails to launch on x64
Date: Sun, 07 Jun 2026 14:15:37 +0000
Message-ID: <527824.c4642923142@nixpkgs.nixlore.dev>
In-Reply-To: <527824@nixpkgs.nixlore.dev>
References: <527824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527824#issuecomment-4642923142
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it intentional that you use two different paths to hypothetical `ldconfig`?

Just adding redirection to null without changing anything else could be applied, I guess
