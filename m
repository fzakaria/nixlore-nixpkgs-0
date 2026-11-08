From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_5: init at 5.14.4
Date: Sun, 08 Nov 2026 14:51:23 +0000
Message-ID: <496402.c6722956216@nixpkgs.nixlore.dev>
In-Reply-To: <496402@nixpkgs.nixlore.dev>
References: <496402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496402#issuecomment-6722956216
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some time has passed since I made this PR. I concluded that JUnit 5 is not needed to bootstrap the Java ecosystem tools, and that if someone really needs JUnit 5, they should package it using Ant instead.
