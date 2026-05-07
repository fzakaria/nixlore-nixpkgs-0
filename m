From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdePackages: add signon-plugin-oauth2, signon-ui, signond wrapper, nixos/signond module
Date: Thu, 07 May 2026 07:27:09 +0000
Message-ID: <517355.c4395055751@nixpkgs.nixlore.dev>
In-Reply-To: <517355@nixpkgs.nixlore.dev>
References: <517355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517355#issuecomment-4395055751
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did use Claude to help write the PR description (Is there a policy on AI use in nixpkgs?), because I wanted to document the issues leading up to this for the future - esp. The KDE gdrive blocking was worth linking to imho. The code largely came from https://github.com/NixOS/nixpkgs/pull/343023, which I rebased and trimmed down, and then made sure everything worked on my system.
