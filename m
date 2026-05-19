From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 16:07:42 +0000
Message-ID: <521761.c4489680558@nixpkgs.nixlore.dev>
In-Reply-To: <521761@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#issuecomment-4489680558
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something we don't do here, is expose a symlink to the bin or similar so it can work under `nix run` -- any qualms with me adding that? Don't know if it's done for linux somehow.
