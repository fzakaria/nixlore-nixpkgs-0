From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Sat, 24 Oct 2026 08:34:20 +0000
Message-ID: <506626.c6382053681@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-6382053681
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed:

- `systemd` -> `systemdLibs` to reduce closure size
