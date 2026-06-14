From: "IOKernel" <IOKernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wallos: init at 4.9.5
Date: Sun, 14 Jun 2026 08:17:32 +0000
Message-ID: <531454.rc3409238932@nixpkgs.nixlore.dev>
In-Reply-To: <531454.rc3408816993@nixpkgs.nixlore.dev>
References: <531454@nixpkgs.nixlore.dev> <531454.rc3408816993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531454#discussion_r3409238932
X-GitHub-Login: IOKernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallos/sources.json b/pkgs/by-name/wa/wallos/sources.json

Done, removed sources.json and the update script.

I was using a a nix package as a reference (Dawarich) which had sources.json. After giving it a second look, I realize how uncommon it is to have sources.json and the use-case.
