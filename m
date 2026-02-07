From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Sat, 07 Feb 2026 23:48:53 +0000
Message-ID: <485812.c3865770397@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3865770397
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running IDEA with Java 25 for a while now, it have behaved very well, altho today I've been experiencing really odd behavior, but I'm unsure on if it's caused by Java 25 as they are issues I've had with IntelliJ before.

Syntax highlighting while writing a gradle plugin in Kotlin has always been weird with me, but I've also had the IDE completely freezing  when opening a new project (it's inconsistent and logs show no errors). I have returned it to Java 21 to see if this issues persist.

I should note that currently I'm using IDEA 2025.2, which isn't listed as supporting Java 25, so this issues could be resolved on 2025.3, if they are caused by Java 25.
