From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: replace `systemd` with `systemdLibs`
Date: Wed, 17 Sep 2025 18:14:26 +0000
Message-ID: <441286.c3304078559@nixpkgs.nixlore.dev>
In-Reply-To: <441286@nixpkgs.nixlore.dev>
References: <441286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441286#issuecomment-3304078559
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to build it either, however I think Chromium maintainers can since they regularly build them during updates.

Alternatively, you can use nix community builders (however you can not test them easily over ssh, unless you pull the binaries)
