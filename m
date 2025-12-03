From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-vp9: init at 0.3.1
Date: Wed, 03 Dec 2025 12:06:17 +0000
Message-ID: <467448.c3606543820@nixpkgs.nixlore.dev>
In-Reply-To: <467448@nixpkgs.nixlore.dev>
References: <467448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467448#issuecomment-3606543820
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few notable downsides of svt-vp9:

- only supports 8-bit color space
- only support x86_64 Linux and Windows
- last release tag is five years old, but upstream is still actively maintained
