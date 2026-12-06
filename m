From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Sun, 06 Dec 2026 18:43:31 +0000
Message-ID: <432725.r6212453460@nixpkgs.nixlore.dev>
In-Reply-To: <432725@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#pullrequestreview-6212453460
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `updateScript` is a little bit more complicated than the standard `nix-update-script { }` but is by no means the most complicated `updateScript` I've seen and it's easy to follow; and the layout of the package is different than most but the logic behind it is clear and, again it's easy to follow. This is fine atp.

Reviewed-by: Pandapip1 <Pandapip1@users.noreply.github.com>
