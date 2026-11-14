From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Sat, 14 Nov 2026 12:53:35 +0000
Message-ID: <577887.c6877544553@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#issuecomment-6877544553
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj this experiment spun out of the modular services working group, whose @lassulus had originally implemented RFC 78 (system-agnostic configuration file generators) externally in their [wrappers](https://github.com/Lassulus/wrappers) repo, whose users i think have mostly come from outside of NixOS (Home Manager, nix-darwin, ...). This is also why I asked him for initial feedback here, as someone with more of a history in that space.
