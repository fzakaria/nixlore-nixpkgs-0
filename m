From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Fri, 16 Oct 2026 12:31:50 +0000
Message-ID: <568263.c6215561828@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#issuecomment-6215561828
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot to respond to your last ping.

Anyways: I don't think that it would be possible to "downgrade" to Zammad because it one major version below, and I don't know if downgrading is supported even on the same major version of Zammad.

Given the current situation, I would also prefer to just merge this and break ElasticSearch support for some time.
