From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kiro: fails to launch
Date: Sat, 08 Nov 2025 18:44:45 +0000
Message-ID: <459817.c3506793812@nixpkgs.nixlore.dev>
In-Reply-To: <459817@nixpkgs.nixlore.dev>
References: <459817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459817#issuecomment-3506793812
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to reproduce. My system is on 25.05, using flakes. Added kiro through the nixpkgs-unstable channel to my `environment.systemPackages`. Application runs as expected, both through the `kiro` and `.kiro-wrapped` scripts.
- system: `"x86_64-linux"`
- host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250626.a676066`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.3`
- channels(root): `""`
- nixpkgs: `/nix/store/i56fkj8igf4wdvm6dglcj3lzi2j1r7pq-source`
