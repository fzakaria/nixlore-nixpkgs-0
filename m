From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j: bump to java 25 & add update script
Date: Wed, 30 Sep 2026 07:24:00 +0000
Message-ID: <566103.c5906283369@nixpkgs.nixlore.dev>
In-Reply-To: <566103@nixpkgs.nixlore.dev>
References: <566103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566103#issuecomment-5906283369
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't need that tag unless to disclose AI usage. Anyways, I see you have 2 commits. Please squash the latest one

But shouldn't commits be atomic?

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
> Create one commit for each logical unit.

Adding an update script and upgrading to Java 25 are two different things
