From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.1-9669 -> latest rolling release; fix build
Date: Tue, 28 Oct 2025 23:41:52 +0000
Message-ID: <456015.c3459008768@nixpkgs.nixlore.dev>
In-Reply-To: <456015@nixpkgs.nixlore.dev>
References: <456015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456015#issuecomment-3459008768
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like this is another component that needs to explicitly be added to the `LD_LIBRARY_PATH` wrap. I've done so and can you check again to make sure it doesn't fail.

Working now! Thank you!
