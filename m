From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable libudev support in userspace
Date: Wed, 11 Nov 2026 10:43:44 +0000
Message-ID: <578121.c6793696622@nixpkgs.nixlore.dev>
In-Reply-To: <578121@nixpkgs.nixlore.dev>
References: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121#issuecomment-6793696622
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to bisect a hydra failure down to this PR: https://hydra.nixos.org/build/352890060
