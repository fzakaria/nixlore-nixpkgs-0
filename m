From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.jj-nvim: init at 2025-12-25
Date: Mon, 29 Dec 2025 13:27:26 +0000
Message-ID: <475014.c3696517848@nixpkgs.nixlore.dev>
In-Reply-To: <475014@nixpkgs.nixlore.dev>
References: <475014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475014#issuecomment-3696517848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it seems like you triggered a full update.
`vim-plugins-updater add ...` should only add the plugin. You have probably run it without any args.
