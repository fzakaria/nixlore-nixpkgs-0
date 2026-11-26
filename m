From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: fix patch hash
Date: Thu, 26 Nov 2026 11:22:50 +0000
Message-ID: <593423.c7190651298@nixpkgs.nixlore.dev>
In-Reply-To: <593423@nixpkgs.nixlore.dev>
References: <593423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593423#issuecomment-7190651298
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't invalidate the path.  But it'll trigger a rebuild so I would least know the hash is wrong.
