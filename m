From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bar-rs: init at unstable-2025-11-19
Date: Mon, 28 Jul 2025 14:58:44 +0000
Message-ID: <429052.c3127633159@nixpkgs.nixlore.dev>
In-Reply-To: <429052@nixpkgs.nixlore.dev>
References: <429052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429052#issuecomment-3127633159
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the extra dependencies are listed [here](https://github.com/yanganto/bar-rs?tab=readme-ov-file#extra-dependencies).

If playerctl is absent, bar-rs will raise error message when it running.

I will add some suggestion to upstream, it is unstable not official release at this moment.
