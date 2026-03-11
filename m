From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: direct pre-signed download link
Date: Wed, 11 Mar 2026 13:18:59 +0000
Message-ID: <498820.c4039159484@nixpkgs.nixlore.dev>
In-Reply-To: <498820@nixpkgs.nixlore.dev>
References: <498820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498820#issuecomment-4039159484
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding an assertion for the case where this is enabled on versions before 33 makes sense.
