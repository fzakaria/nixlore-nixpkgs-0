From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Shuffle definitions and deprecate system.extraSystemBuilderCmds
Date: Wed, 12 Nov 2025 19:55:23 +0000
Message-ID: <460976.r3455206046@nixpkgs.nixlore.dev>
In-Reply-To: <460976@nixpkgs.nixlore.dev>
References: <460976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460976#pullrequestreview-3455206046
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait we need to retarget this to `staging-nixos` I think. As it causes rebuild of all tests
