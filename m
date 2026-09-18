From: "daemonfire300" <daemonfire300@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.18.30 -> 1.18.31
Date: Fri, 18 Sep 2026 08:24:44 +0000
Message-ID: <564320.c5727318154@nixpkgs.nixlore.dev>
In-Reply-To: <564320@nixpkgs.nixlore.dev>
References: <564320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564320#issuecomment-5727318154
X-GitHub-Login: daemonfire300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also fix a breaking bug in opencode 1.18.30 (https://github.com/anomalyco/opencode/issues/48372) but the ticket is not exactly clear on what fixed it - or at least I cannot spot it immediately. 

1.18.30 is basically broken, at least for me and users in the ticket. Not sure if this is a general thing and whether we could/have to mark 1.18.30 as broken somehow?
