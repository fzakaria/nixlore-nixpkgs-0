From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psutil_7_1: init at 7.1.2, home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Fri, 03 Apr 2026 02:35:13 +0000
Message-ID: <505924.r4053993456@nixpkgs.nixlore.dev>
In-Reply-To: <505924@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924#pullrequestreview-4053993456
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd rather fix this upstream than rebuild so many Python packages just for Home Assistant:
https://github.com/home-assistant/core/pull/167263
