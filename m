From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: 8.4.1 -> 8.4.2
Date: Thu, 02 Oct 2025 17:46:18 +0000
Message-ID: <447834.c3362335366@nixpkgs.nixlore.dev>
In-Reply-To: <447834@nixpkgs.nixlore.dev>
References: <447834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447834#issuecomment-3362335366
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple tweaks are needed for darwin builds, see https://github.com/r-ryantm/nixpkgs/pull/12
With that works for me on {x86_64,aarch64}-{linux,darwin}
