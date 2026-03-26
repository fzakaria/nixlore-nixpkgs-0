From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnutar: enable strictDeps, cleanup
Date: Thu, 26 Mar 2026 04:35:22 +0000
Message-ID: <503199.c4131599186@nixpkgs.nixlore.dev>
In-Reply-To: <503199@nixpkgs.nixlore.dev>
References: <503199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503199#issuecomment-4131599186
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait for the "did you remove it from the stdenv" question to be answered.

What's your suggestion for this?  Should we satisfy nixpkgs-vet?  I tested building a few packages and it doesn't seem like gnugar is removed from stdenv.
