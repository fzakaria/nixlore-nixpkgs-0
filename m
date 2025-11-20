From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Thu, 20 Nov 2025 09:05:43 +0000
Message-ID: <458544.c3556746593@nixpkgs.nixlore.dev>
In-Reply-To: <458544@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#issuecomment-3556746593
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 0.42 is already out.
Regarding the /tmp thing, try doing `export TMPDIR=$(mktemp -d)`
