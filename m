From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.53.0 -> 2.54.0
Date: Thu, 30 Apr 2026 07:07:30 +0000
Message-ID: <512021.c4350372217@nixpkgs.nixlore.dev>
In-Reply-To: <512021@nixpkgs.nixlore.dev>
References: <512021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512021#issuecomment-4350372217
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git is a somewhat relevant dependency for a couple of packages. :upside_down_face: :sweat_smile: 

So yeah, unfortunately it needs to go through staging so that master/unstable isn't stopping to advance for other (less rebuilds causing) updates and changes until hydra has crunched the next staging-next iteration.
