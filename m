From: "jaanonim" <jaanonim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuffed: init at 0.13.2
Date: Thu, 27 Nov 2025 22:44:01 +0000
Message-ID: <463547.c3587443482@nixpkgs.nixlore.dev>
In-Reply-To: <463547@nixpkgs.nixlore.dev>
References: <463547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463547#issuecomment-3587443482
X-GitHub-Login: jaanonim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong sorry for bothering you.
But i have no idea on how can i get this meged? 
I see that ofBorg "failed" on x86_64-darwin. I have no idea how to fix it and don't have mac to test it.
https://logs.ofborg.org/?key=nixos/nixpkgs.463547&attempt_id=0cd54878-31d5-4129-91f1-605b41a854be

Shoudl i set `meta.badPlatforms = [ lib.platforms.x86_64-darwin ]`?
