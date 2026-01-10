From: "siphc" <siphc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: 0-unstable-2025-12-06 -> 0-unstable-2026-01-23
Date: Sat, 10 Jan 2026 05:07:55 +0000
Message-ID: <476153.c3731838914@nixpkgs.nixlore.dev>
In-Reply-To: <476153@nixpkgs.nixlore.dev>
References: <476153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476153#issuecomment-3731838914
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Arian-D Wayland dependency should be resolved now. There was a security patch committed just earlier (rev `ba4718a`, username-password login was causing platform suspensions) so I updated the PR to the newest rev. Feel free to review this again when you have the time :)
