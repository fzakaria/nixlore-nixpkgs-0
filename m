From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undmg: use shared zlib build
Date: Fri, 27 Feb 2026 22:34:06 +0000
Message-ID: <493695.c3975548326@nixpkgs.nixlore.dev>
In-Reply-To: <493695@nixpkgs.nixlore.dev>
References: <493695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493695#issuecomment-3975548326
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval on staging, revert in https://github.com/NixOS/nixpkgs/pull/495005
