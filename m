From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.python-etcd
Date: Wed, 14 Jan 2026 15:52:03 +0000
Message-ID: <480064.c3750226596@nixpkgs.nixlore.dev>
In-Reply-To: <480064@nixpkgs.nixlore.dev>
References: <480064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480064#issuecomment-3750226596
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`etcd` is advertised as an optional dependency of Patroni; we use Zookeeper instead. But I can maybe take a look at this at a later date.
