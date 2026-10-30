From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 4.0.0 -> 4.3.0
Date: Fri, 30 Oct 2026 02:36:27 +0000
Message-ID: <577969.r5707452437@nixpkgs.nixlore.dev>
In-Reply-To: <577969@nixpkgs.nixlore.dev>
References: <577969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577969#pullrequestreview-5707452437
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be in working order. I did not dive deeply into how SQLite is being used so I didn't confirm that there are no issues with not generating artifacts in that package, but a superficial test showed that the parts of Bruno I've used are still functional.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
