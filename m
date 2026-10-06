From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Tue, 06 Oct 2026 15:44:05 +0000
Message-ID: <568263.c6019923427@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#issuecomment-6019923427
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/568263/commits/ffaf84bbfaf4cc7d2f03f43d08015c6bc80644d8 adds an entry to the Release Notes for 26.11, mentioning the drop of elasticsearch 7 support. Could someone take a look if it's good enough to understand?

Otherwise [I'd post it here as well](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/) when merged. Sadly we don't have an option for elasticsearch with which we could throw an error.
