From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octelium: init at 0.27.0
Date: Mon, 11 May 2026 04:00:42 +0000
Message-ID: <491553.rc3216286759@nixpkgs.nixlore.dev>
In-Reply-To: <491553.patch.2294c16f65c3@nixpkgs.nixlore.dev>
References: <491553@nixpkgs.nixlore.dev> <491553.patch.2294c16f65c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491553#discussion_r3216286759
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octelium/package.nix b/pkgs/by-name/oc/octelium/package.nix

Would it be possible to add at least a [`versionCheckHook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) so that there's some level of testing?
