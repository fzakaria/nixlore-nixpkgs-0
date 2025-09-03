From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayfire: 0.9.0 -> 0.10.0
Date: Wed, 03 Sep 2025 14:06:32 +0000
Message-ID: <439439.c3249412466@nixpkgs.nixlore.dev>
In-Reply-To: <439439@nixpkgs.nixlore.dev>
References: <439439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439439#issuecomment-3249412466
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we remove the firedecor plugin?

With https://github.com/mate-desktop/caja/commit/b0fb727c62ef9f45865d5d7974df7b79bcf0d133 it should be fine to bump mate-wayland-session and then remove firedecor.

- #439858
