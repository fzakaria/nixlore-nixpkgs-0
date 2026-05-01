From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Fri, 01 May 2026 08:31:17 +0000
Message-ID: <514056.c4358511189@nixpkgs.nixlore.dev>
In-Reply-To: <514056@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#issuecomment-4358511189
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gstremer 1.28.2 also fixes quite a few security vulnerabilities. We're not doing ourselves any favors by not updating gstreamer, as we then have problems backporting the vulnerabilities. Opinion @NixOS/nixos-release-managers?
