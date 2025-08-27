From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop gm6k
Date: Wed, 27 Aug 2025 06:51:35 +0000
Message-ID: <437082.c3226983806@nixpkgs.nixlore.dev>
In-Reply-To: <437082@nixpkgs.nixlore.dev>
References: <437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3226983806
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've not yet found a working mechanism to get automatically pinged about broken packages (subscribing to hydra notifications did nothing last time I checked).

Hydra does indeed have email notifications disabled, which really is unfortunate. I frequently check https://zh.fail/failed/overview.html, a third party tool which also does not seem to work for his maintainer entry.

---

What I have truly yet to understand is why you (@zeuner) goes to such a length to not add your github id to `maintainer-list.nix`. What do you gain from not doing so?
