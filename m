From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wox: 2.2.0 -> 2.3.0
Date: Thu, 30 Jul 2026 09:30:16 +0000
Message-ID: <541522.c5129072372@nixpkgs.nixlore.dev>
In-Reply-To: <541522@nixpkgs.nixlore.dev>
References: <541522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541522#issuecomment-5129072372
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nodejs runtime fails to load, but this was the case with the previous version as well. I'll investigate and fix this in a followup, but in the meantime this bump doesn't seem breaking from what I can see, so I'm going to merge it.
