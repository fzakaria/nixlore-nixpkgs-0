From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-kra-ora-thumbnailer: init at 1.4
Date: Sun, 14 Dec 2025 03:51:27 +0000
Message-ID: <470562.c3650164444@nixpkgs.nixlore.dev>
In-Reply-To: <470562@nixpkgs.nixlore.dev>
References: <470562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470562#issuecomment-3650164444
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example kra file: https://krita-artists.org/t/ready-made-kra-files-for-8-5-x-8-5-book-pages/106850

Can confirm nemo loads it when prepending `$outPath/share` to `XDG_DATA_DIRS`.
