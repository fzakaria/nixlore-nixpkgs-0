From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stardust-xr-*: <many> -> 0.51.1 & various improvements
Date: Sun, 05 Jul 2026 22:05:59 +0000
Message-ID: <457027.c4887747495@nixpkgs.nixlore.dev>
In-Reply-To: <457027@nixpkgs.nixlore.dev>
References: <457027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457027#issuecomment-4887747495
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex would you mind re-reviewing? The main changes are that I made a minimal wayland client, packaged it, and used that in test, and also added a patch to the stardust server where it made some incorrect assumptions. There's also the various minor fixes.
