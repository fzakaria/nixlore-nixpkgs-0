From: "agersant" <agersant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder-gtk: cannot record, `kms server died or never started`
Date: Wed, 18 Mar 2026 18:58:10 +0000
Message-ID: <500936.c4084924715@nixpkgs.nixlore.dev>
In-Reply-To: <500936@nixpkgs.nixlore.dev>
References: <500936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500936#issuecomment-4084924715
X-GitHub-Login: agersant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you again! I do have `programs.nushell.enable` turned on, but it's the [home-manager option](https://github.com/nix-community/home-manager/blob/release-25.11/modules/programs/nushell.nix) of the same name. Sorry for the beginner question: I'm not sure if this is user-error of if I should expect the home-manager option to update `environment.shells` (in which case I can open a ticket there).
