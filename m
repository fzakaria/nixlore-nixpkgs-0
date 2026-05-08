From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-hyprland: add grim dependency
Date: Fri, 08 May 2026 12:18:37 +0000
Message-ID: <518010.r4252147541@nixpkgs.nixlore.dev>
In-Reply-To: <518010@nixpkgs.nixlore.dev>
References: <518010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518010#pullrequestreview-4252147541
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be added to the wrapper's `PATH` prefix instead of `buildInputs`.
