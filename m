From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Fri, 27 Mar 2026 18:47:16 +0000
Message-ID: <493089.rc3002637039@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc3000649368@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc3000649368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3002637039
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix

Thanks, added. I've also disabled the test for `synchronicity` that asserts execution time and failed on `aarch64-darwin`.
