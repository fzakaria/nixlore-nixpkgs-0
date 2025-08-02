From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: disable analytics/telemetry which is on by default since `v4.30` (since NixOS 25.05)
Date: Sat, 02 Aug 2025 19:36:07 +0000
Message-ID: <426771.c3146687327@nixpkgs.nixlore.dev>
In-Reply-To: <426771@nixpkgs.nixlore.dev>
References: <426771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426771#issuecomment-3146687327
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may introduce issues running liquibase in (Nix) sandboxes etc otherwise.

I apologize, it's my fault for reading that wrong. I thought the package would break if telemetry is disabled, opposite of which was conveyed here.
