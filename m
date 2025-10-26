From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Sun, 26 Oct 2025 16:36:35 +0000
Message-ID: <455735.c3448681033@nixpkgs.nixlore.dev>
In-Reply-To: <455735@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#issuecomment-3448681033
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: throw '' '' (aka multiline) need to be replaced with default throw " " for keep sorted to work
