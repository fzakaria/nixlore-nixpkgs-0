From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Tue, 06 Oct 2026 17:18:08 +0000
Message-ID: <557198.rc4198341352@nixpkgs.nixlore.dev>
In-Reply-To: <557198.r5431907797@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.r5431907797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4198341352
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/update.sh b/pkgs/by-name/pr/proton-drive-cli/update.sh

Use `uname -m` to get architecture for Linux? Saying this for `aarch64-linux`. Although, moot point with the suggested changes in `package.nix`
