From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restate: 1.4.4 -> 1.5.1
Date: Thu, 02 Oct 2025 19:23:07 +0000
Message-ID: <447772.c3362632129@nixpkgs.nixlore.dev>
In-Reply-To: <447772@nixpkgs.nixlore.dev>
References: <447772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447772#issuecomment-3362632129
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is upstream explicit about not supporting darwin?

@GaetanLepage  No, they do provide binaries for MacOS. https://docs.restate.dev/installation

It is just my flags were wrong. https://github.com/restatedev/restate/blob/main/.cargo/config.toml

Force-pushed an update for them - hopefully it should build now.
