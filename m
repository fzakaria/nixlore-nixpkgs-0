From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: remove redundant zlib.override
Date: Sun, 15 Feb 2026 09:16:45 +0000
Message-ID: <490601.c3903900460@nixpkgs.nixlore.dev>
In-Reply-To: <490601@nixpkgs.nixlore.dev>
References: <490601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490601#issuecomment-3903900460
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin note the 0 rebuilds happening here. I would like to merge this before opening a `staging` PR for zlib removing the `static` & `shared` arguments completely.
