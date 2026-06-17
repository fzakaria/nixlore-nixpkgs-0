From: "vollate" <vollate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-singbox: 1.23.2 -> 1.25.4
Date: Wed, 17 Jun 2026 08:28:03 +0000
Message-ID: <529168.c4727676750@nixpkgs.nixlore.dev>
In-Reply-To: <529168@nixpkgs.nixlore.dev>
References: <529168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529168#issuecomment-4727676750
X-GitHub-Login: vollate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Hi, could you take a look at this PR when you have time?

I have tested all functionality locally and everything works as expected. This update also fixes the `OpenURI` path handling that was missed last time, so the app can correctly open plugin files.
