From: "Jeansidharta" <Jeansidharta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Thu, 23 Oct 2025 03:28:23 +0000
Message-ID: <454600.c3434933930@nixpkgs.nixlore.dev>
In-Reply-To: <454600@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#issuecomment-3434933930
X-GitHub-Login: Jeansidharta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Thanks for packaging this. I'm also interested in using it.

How about also providing shell completions? Those really improve software usability. Nylon provides shell completions through the `nylon completion` command. It provides completions for Bash, Zsh, and Fish. Here's an example of another package (direnv) that also provides completions:

https://github.com/NixOS/nixpkgs/blob/481cf557888e05d3128a76f14c76397b7d7cc869/nixos/modules/programs/direnv.nix#L35-L43

https://github.com/NixOS/nixpkgs/blob/481cf557888e05d3128a76f14c76397b7d7cc869/nixos/modules/programs/direnv.nix#L120-L139
