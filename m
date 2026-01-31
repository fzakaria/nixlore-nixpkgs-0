From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Sat, 31 Jan 2026 22:58:01 +0000
Message-ID: <441173.c3829528102@nixpkgs.nixlore.dev>
In-Reply-To: <441173@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#issuecomment-3829528102
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say yes, since some plugins' upstreams are very, very slow with updating. I have two PRs open for 7 months now:
- https://github.com/devyn/nu_plugin_dbus/pull/12
- https://github.com/fennewald/nu_plugin_net/pull/32
