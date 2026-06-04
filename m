From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix shellcheck for bridge reload
Date: Thu, 04 Jun 2026 09:30:29 +0000
Message-ID: <527817.c4620845130@nixpkgs.nixlore.dev>
In-Reply-To: <527817@nixpkgs.nixlore.dev>
References: <527817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527817#issuecomment-4620845130
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, should I just wrap with $(...) and disable that specific shellcheck info message?
