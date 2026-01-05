From: "Squawkykaka" <Squawkykaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitrolaunch: init at 0.28.0
Date: Mon, 05 Jan 2026 03:38:01 +0000
Message-ID: <476478.c3708831495@nixpkgs.nixlore.dev>
In-Reply-To: <476478@nixpkgs.nixlore.dev>
References: <476478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476478#issuecomment-3708831495
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would i make this PR work without copying the `Cargo.lock` file? the `Cargo.lock` file is in the source but its not in the `gui/src-tauri` directory where the tauri hook can read
