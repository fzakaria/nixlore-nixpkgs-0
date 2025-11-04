From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-path-of-building: add X11 support
Date: Tue, 04 Nov 2025 06:54:19 +0000
Message-ID: <458236.c3484157143@nixpkgs.nixlore.dev>
In-Reply-To: <458236@nixpkgs.nixlore.dev>
References: <458236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458236#issuecomment-3484157143
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The conditional is most definitely overkill.

Removed. And it seemed like it would compile just fine without xorg in build inputs.
