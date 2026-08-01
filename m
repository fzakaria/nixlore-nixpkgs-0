From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Sat, 01 Aug 2026 04:52:38 +0000
Message-ID: <467982.c5149871559@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#issuecomment-5149871559
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaiax  Hey I just saw this. I have enabled issues on my fork (not sure why it's disabled?). 
I just merged some PRs from the old package because it seemed kinda unmaintained, and added some of my own fixed. I have noticed the OOM problem as well (haven't looked into it yet), and yes the default provided dashboards were still from the parent and are probably unmaintained.

Edit: I will be fixing some of these problems this weekend
