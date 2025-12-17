From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hue: init at 1.0.0
Date: Wed, 17 Dec 2025 17:52:24 +0000
Message-ID: <427730.c3666501601@nixpkgs.nixlore.dev>
In-Reply-To: <427730@nixpkgs.nixlore.dev>
References: <427730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427730#issuecomment-3666501601
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the version that was originally used did not support nixos properly (i think it needed stuff to be dynamically linked)
the newer versions fixed that, but came with api changes, so I had to patch those too
