From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crlite: init at 1.0.45-unstable-2026-11-30
Date: Tue, 24 Nov 2026 14:52:34 +0000
Message-ID: <580602.c7135092785@nixpkgs.nixlore.dev>
In-Reply-To: <580602@nixpkgs.nixlore.dev>
References: <580602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580602#issuecomment-7135092785
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Skyb0rg007 Do you think this is ready to go?

For the most part, though I kinda want to see what upstream thinks of https://github.com/mozilla/crlite/issues/404: if they make a Cargo workspace we should probably rename this to just "crlite" and include both Rust binaries.
