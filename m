From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ente: migrate test from minio to garage, minor fixes
Date: Thu, 16 Apr 2026 18:34:04 +0000
Message-ID: <509708.c4262522619@nixpkgs.nixlore.dev>
In-Reply-To: <509708@nixpkgs.nixlore.dev>
References: <509708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509708#issuecomment-4262522619
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be good to add a test to ensure `ente-web` builds with non-null `enteMainUrl`.

You could also rename this PR to be more accurate now that it contains a couple other commits, but I'm not sure that's too important to be honest.
