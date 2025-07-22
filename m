From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Add warning when Rust JSON format is used
Date: Tue, 22 Jul 2025 18:10:42 +0000
Message-ID: <427521.c3104183668@nixpkgs.nixlore.dev>
In-Reply-To: <427521@nixpkgs.nixlore.dev>
References: <427521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427521#issuecomment-3104183668
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe we should use Nix evaluation as a warning system in this way.
