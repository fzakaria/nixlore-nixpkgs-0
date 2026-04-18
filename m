From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Sat, 18 Apr 2026 11:32:38 +0000
Message-ID: <505237.rc3105075890@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc3104651857@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc3104651857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r3105075890
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix

Do you have a hard requirement for sdformat v15 or can you update to sdformat v16 (Jetty)? If you can update to v16 I'd be happy to review and help land your PR, and then I can remove sdformat from my PR.
