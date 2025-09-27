From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Sat, 27 Sep 2025 16:38:17 +0000
Message-ID: <446033.c3341907878@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#issuecomment-3341907878
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I don't think you need to override anything, Go will interpret `true` and `1` the same if the flag is boolean
