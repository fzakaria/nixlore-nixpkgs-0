From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.syntax-highlighting: init at version 2.0.2
Date: Thu, 08 Jan 2026 02:36:41 +0000
Message-ID: <477596.c3721637943@nixpkgs.nixlore.dev>
In-Reply-To: <477596@nixpkgs.nixlore.dev>
References: <477596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477596#issuecomment-3721637943
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just done everything you said, and it seems to work just fine in my dotfiles.

However, there is an issue when using the addon with a dark theme, as the default style is in light mode, making code snippets unreadable. I wanted to ask how I can use this package in my dotfiles before it gets merged, so I can configure it myself with `.withConfig` and change the style (just to make sure it's a configuration issue).
