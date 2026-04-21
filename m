From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim: wrapper.nix doesn't check `share/applications` folder before handling
Date: Tue, 21 Apr 2026 14:18:55 +0000
Message-ID: <512052.c4289261457@nixpkgs.nixlore.dev>
In-Reply-To: <512052@nixpkgs.nixlore.dev>
References: <512052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512052#issuecomment-4289261457
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> neovim is an application why would it be different than others ?

It is a terminal application, so when executed, it just spawns a new terminal in `~` with Neovim open. I personally prefer to spawn it from a console in the project directory

But that is a question about personal taste, let's not get off-topic
