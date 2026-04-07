From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iloader: init at 2.2.6
Date: Tue, 07 Apr 2026 10:11:40 +0000
Message-ID: <492692.c4198220078@nixpkgs.nixlore.dev>
In-Reply-To: <492692@nixpkgs.nixlore.dev>
References: <492692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492692#issuecomment-4198220078
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated package to 2.2.1 and switched to building from source, now this supports all the same platforms as upstream (except windows).
Functionality should be tested on all platforms except `x86_64-linux` which I have tested myself.
