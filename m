From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/samba: Failed to smbc_opendir: Permission denied
Date: Tue, 27 Jan 2026 16:57:08 +0000
Message-ID: <484415.c3806349016@nixpkgs.nixlore.dev>
In-Reply-To: <484415@nixpkgs.nixlore.dev>
References: <484415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484415#issuecomment-3806349016
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahah good ^^ So I checked and the other computer had the domain/realm configured it `smb.conf`, explaining why it was working for them! Great to understand everything ^^
