From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sun, 09 Nov 2025 18:18:00 +0000
Message-ID: <460052.c3508654599@nixpkgs.nixlore.dev>
In-Reply-To: <460052@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#issuecomment-3508654599
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically, I need to include [github:zensical/zensical `dist/`](https://github.com/zensical/ui/tree/master/dist) as `python/zensical/templates/`.

or use `fetchPypi`, cuz the Pypi archive already includes the template
