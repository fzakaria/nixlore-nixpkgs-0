From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegis-rs: init at 0.5.0
Date: Tue, 18 Nov 2025 01:35:31 +0000
Message-ID: <462318.r3475150642@nixpkgs.nixlore.dev>
In-Reply-To: <462318@nixpkgs.nixlore.dev>
References: <462318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462318#pullrequestreview-3475150642
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM, but here are some small details that need to be changed.

In addition, you can consider adding a `nix-update-script` to `passthru.updateScript`.
