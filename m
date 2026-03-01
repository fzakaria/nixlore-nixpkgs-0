From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}light: drop
Date: Sun, 01 Mar 2026 13:20:16 +0000
Message-ID: <493773.r3872076173@nixpkgs.nixlore.dev>
In-Reply-To: <493773@nixpkgs.nixlore.dev>
References: <493773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493773#pullrequestreview-3872076173
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using `light` for a few months where my WM called a script that read and changed the backlight. For my simple use case `brightnessctl` is a great replacement (haven't tried `acpilight` but I'm sure it works just as well).
