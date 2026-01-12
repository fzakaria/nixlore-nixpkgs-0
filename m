From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: remove /nix/store paths in macro file
Date: Mon, 12 Jan 2026 10:50:12 +0000
Message-ID: <478948.c3737938207@nixpkgs.nixlore.dev>
In-Reply-To: <478948@nixpkgs.nixlore.dev>
References: <478948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478948#issuecomment-3737938207
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffoscope depends on rpm and pulls gcc into my system. Then I thought this file should be removed from python3Packages.rpm?
