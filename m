From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Fri, 24 Oct 2025 14:53:20 +0000
Message-ID: <439674.c3443587186@nixpkgs.nixlore.dev>
In-Reply-To: <439674@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#issuecomment-3443587186
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, but I still think it's necessary to provide the .jar file, for those didn't intergated `jportaudio.jar` file. But there's no example.

In that case support for building the jar can be added at a later point when needed (.jar dependencies should be handled by the upstream repository in my opinion)

@acid-bong @NixOS/java What do you think?
