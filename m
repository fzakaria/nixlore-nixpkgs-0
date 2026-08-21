From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-hub: fix "unknown command" for migration
Date: Fri, 21 Aug 2026 12:44:35 +0000
Message-ID: <539583.c5369951835@nixpkgs.nixlore.dev>
In-Reply-To: <539583@nixpkgs.nixlore.dev>
References: <539583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539583#issuecomment-5369951835
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and then update the module? https://github.com/henrygd/beszel/releases/tag/v0.18.8

It requires `go >= 1.26.6` which till has to land in unstable. But when it lands, the module will be automatically updated via a PR :)
