From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nvidia driver backports [buildregression fix] [release-25.05]
Date: Fri, 10 Oct 2025 16:30:15 +0000
Message-ID: <447560.c3391073914@nixpkgs.nixlore.dev>
In-Reply-To: <447560@nixpkgs.nixlore.dev>
References: <447560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447560#issuecomment-3391073914
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only saw this now unfortunately. I'm currently working on updating the driver in 25.05 to the latest release in the 570 line. I'm not sure if we should backport entirely new production driver lines when the one 25.05 is shipping with is still receiving updates.
