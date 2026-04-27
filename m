From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Mon, 27 Apr 2026 23:47:17 +0000
Message-ID: <488057.r4184847731@nixpkgs.nixlore.dev>
In-Reply-To: <488057@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#pullrequestreview-4184847731
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I'll leave it up to others to decide if we should gate `ReadWritePaths` behind `stateVersion`, I'm fine with not doing it.

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
