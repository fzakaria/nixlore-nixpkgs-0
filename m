From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Mon, 15 Dec 2025 16:26:53 +0000
Message-ID: <464650.c3656536781@nixpkgs.nixlore.dev>
In-Reply-To: <464650@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#issuecomment-3656536781
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin seems to work (mostly). Just some libraries need to be provided as the UI looks a bit glitchy (blur doesn't work) and some pages crash because of libGL errors. I might give that a shot in another PR :)
