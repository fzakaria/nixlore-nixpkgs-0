From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Thu, 26 Feb 2026 20:39:43 +0000
Message-ID: <491595.r3863429512@nixpkgs.nixlore.dev>
In-Reply-To: <491595@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595#pullrequestreview-3863429512
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good to me now + package builds on `x86_64-linux`!

Nit: Maybe don't remove all newlines between the individual attrs (as done [on your last push](https://github.com/NixOS/nixpkgs/compare/957903f0295c9be7d05b77964b7f2de0c622ab6c..34cccd5b31d5231588a82f0ca4a43edbbda8bffc)) for consistency with most other derivations in nixpkgs.

Reviewed-by: thunze <thunze@users.noreply.github.com>
