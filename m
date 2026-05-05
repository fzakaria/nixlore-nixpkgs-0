From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wf-config
Date: Tue, 05 May 2026 09:50:10 +0000
Message-ID: <516641.c4378176180@nixpkgs.nixlore.dev>
In-Reply-To: <516641@nixpkgs.nixlore.dev>
References: <516641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516641#issuecomment-4378176180
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an issue in `doctest` 2.5.0 (see: https://github.com/NixOS/nixpkgs/issues/514722).
So it'll be fixed when https://github.com/NixOS/nixpkgs/pull/514727 is merged.
