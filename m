From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: 1.1.7 -> 1.1.8
Date: Tue, 25 Nov 2025 07:21:10 +0000
Message-ID: <446826.c3574087349@nixpkgs.nixlore.dev>
In-Reply-To: <446826@nixpkgs.nixlore.dev>
References: <446826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446826#issuecomment-3574087349
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the last patch since it doesn't work. The actual issue seems to be `qqmusic`'s Electron does not support VF fonts. I don't think there is a way to fix this from qqmusic side.
