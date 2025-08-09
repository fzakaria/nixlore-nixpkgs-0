From: "jixxed" <jixxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: remove sentry
Date: Sat, 09 Aug 2025 20:31:24 +0000
Message-ID: <432209.c3172080271@nixpkgs.nixlore.dev>
In-Reply-To: <432209@nixpkgs.nixlore.dev>
References: <432209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432209#issuecomment-3172080271
X-GitHub-Login: jixxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can imagine the rabbit hole we would go down to figure out why users do not have certain UI elements visible or why the app is not functioning in a way that matches with the code for a given version. This just frustrates support. If you left the the original source code untouched it would be less of an issue, even though the main application is not intended to be distributed through package managers, but the auto updater is. I need it to clear to users and to us during support inquiries that this is an unsupported distribution.
