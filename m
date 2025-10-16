From: "Hasnep" <Hasnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Thu, 16 Oct 2025 02:26:10 +0000
Message-ID: <446292.rc2434387937@nixpkgs.nixlore.dev>
In-Reply-To: <446292.patch.697e7ab15444@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.patch.697e7ab15444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2434387937
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix

I commented out this line and the tests seemed to pass on `aarch64-darwin`, is it still necessary?
