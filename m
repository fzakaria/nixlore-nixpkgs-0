From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: build offline documentation
Date: Mon, 03 Nov 2025 19:14:30 +0000
Message-ID: <458103.c3482104493@nixpkgs.nixlore.dev>
In-Reply-To: <458103@nixpkgs.nixlore.dev>
References: <458103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458103#issuecomment-3482104493
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend adding a way to actually view it easily. Probably the easiest way is to just throw a bash script that runs static-web-server and runs xdg-open or something.
