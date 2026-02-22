From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Sun, 22 Feb 2026 13:07:51 +0000
Message-ID: <476020.c3940908835@nixpkgs.nixlore.dev>
In-Reply-To: <476020@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#issuecomment-3940908835
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to allow `services.sandhole.settings.no-domain` instead of `services.sandhole.settings.domain`, and changed the settings to accept `types.submodule`.
