From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb_{6_23,7_10,8_11,8_3,9_10}: moved to by-name, rocksdb_11_8: init at 11.8.1
Date: Mon, 16 Nov 2026 17:51:02 +0000
Message-ID: <587443.c6924432918@nixpkgs.nixlore.dev>
In-Reply-To: <587443@nixpkgs.nixlore.dev>
References: <587443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587443#issuecomment-6924432918
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also restored `rocksdb_<versioned>.override` by following the pattern in `pkgs/by-name/gr/grub2_efi/package.nix`.
