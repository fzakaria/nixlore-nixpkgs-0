From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.36.0
Date: Sat, 25 Oct 2025 02:06:55 +0000
Message-ID: <454547.c3445479671@nixpkgs.nixlore.dev>
In-Reply-To: <454547@nixpkgs.nixlore.dev>
References: <454547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454547#issuecomment-3445479671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically unreviewable. It significantly disrupts the original design. Lots of useless echo and if statements. This could be split into multiple packages if needed.
