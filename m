From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firezone: remove provisioning
Date: Mon, 08 Jun 2026 18:56:04 +0000
Message-ID: <529428.c4652387800@nixpkgs.nixlore.dev>
In-Reply-To: <529428@nixpkgs.nixlore.dev>
References: <529428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529428#issuecomment-4652387800
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this also means that the tests cannot actually test the full tunnels anymore. But since the provisioning is broken anyway right now its not like we lose something that worked.

Would be nice to look at this again in a year time or so when firezone hopefully has a more stable codebase.
