From: "zkourouma" <zkourouma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ivpn-service: Add v2ray support
Date: Sun, 28 Dec 2025 00:02:15 +0000
Message-ID: <474377.c3694309195@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377#issuecomment-3694309195
X-GitHub-Login: zkourouma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> iproute2
> ```

i had used the ivpn client to connect so i'm not sure from the logs what exact command it used. but i added the iproute2 makebinpath dep and removed the build tags. no we just wait for the wireguard patch to merge?
