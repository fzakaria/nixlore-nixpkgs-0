From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: install shells into well-known paths
Date: Sun, 26 Oct 2025 22:06:07 +0000
Message-ID: <448947.c3448958571@nixpkgs.nixlore.dev>
In-Reply-To: <448947@nixpkgs.nixlore.dev>
References: <448947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448947#issuecomment-3448958571
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the need for this in many freeipa deployments, but I do wonder if this behavior belongs within the ipa module itself since it changes something that's pretty fundamental to nixos.  Can we get someone else to chime in here?
