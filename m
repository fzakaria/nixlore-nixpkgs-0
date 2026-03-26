From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprlandPlugins.hyprexpo: build failure - fatal error: HookSystemManager.hpp: No such file or directory
Date: Thu, 26 Mar 2026 07:32:12 +0000
Message-ID: <503629.c4132332396@nixpkgs.nixlore.dev>
In-Reply-To: <503629@nixpkgs.nixlore.dev>
References: <503629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503629#issuecomment-4132332396
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyprwm/hyprland-plugins fail to build currently because they weren't updated to support hyprland 0.54+. It will happen after the renderer rewrite is complete in Hyprland.
