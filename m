From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intune: Bump intune to 1.2511.11
Date: Tue, 17 Mar 2026 22:11:06 +0000
Message-ID: <489778.c4078286970@nixpkgs.nixlore.dev>
In-Reply-To: <489778@nixpkgs.nixlore.dev>
References: <489778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489778#issuecomment-4078286970
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has something changed that required the services to be started, they have previously been activated automatically, last time I checked the upstream units they used dbus activation to start when they got a message
