From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: agents sandboxing
Date: Sat, 12 Sep 2026 08:53:38 +0000
Message-ID: <562324.c5644857056@nixpkgs.nixlore.dev>
In-Reply-To: <562324@nixpkgs.nixlore.dev>
References: <562324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562324#issuecomment-5644857056
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added bwrap in the above PR and confirmed that makes sandboxing work, no further changes needed in home-manager or elsewhere.
