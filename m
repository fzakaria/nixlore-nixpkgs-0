From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] toxvpn: fix a warning and update to latest master
Date: Sun, 01 Nov 2026 13:20:44 +0000
Message-ID: <581289.c6558514260@nixpkgs.nixlore.dev>
In-Reply-To: <581289@nixpkgs.nixlore.dev>
References: <581289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581289#issuecomment-6558514260
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after further testing, i found that creating routes was broken, but the fix already existed in toxvpn master
bumping the version fixes things
