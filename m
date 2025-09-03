From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf: don't source automatically
Date: Wed, 03 Sep 2025 22:05:39 +0000
Message-ID: <433661.c3250961232@nixpkgs.nixlore.dev>
In-Reply-To: <433661@nixpkgs.nixlore.dev>
References: <433661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433661#issuecomment-3250961232
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Align with fzf: We could adopt fzf's combined approach by replacing cfg.fuzzyCompletion and cfg.keybindings with cfg.enable<shell>Integration options, similar to the Home Manager module.

Sounds reasonable to me.

I'd merge this as fix already, feel free to create a follow-up.
