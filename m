From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenwallet: 4.2.4 -> 4.4.1
Date: Sun, 12 Apr 2026 15:01:36 +0000
Message-ID: <509052.c4231757585@nixpkgs.nixlore.dev>
In-Reply-To: <509052@nixpkgs.nixlore.dev>
References: <509052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509052#issuecomment-4231757585
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to [add `wrapGAppsHook3` to `nativeBuildInputs`](https://github.com/NixOS/nixpkgs/commit/61fad81e20dc93ae26fdcaf6d5ed9a2b89323fc1)?

In my Hyprland environment, eigenwallet has graphical issues that make it unusable without such a tweak.
