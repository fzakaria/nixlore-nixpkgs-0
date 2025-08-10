From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: Do not remove bundled-python.
Date: Sun, 10 Aug 2025 11:01:34 +0000
Message-ID: <431428.c3172547480@nixpkgs.nixlore.dev>
In-Reply-To: <431428@nixpkgs.nixlore.dev>
References: <431428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431428#issuecomment-3172547480
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given we wrap the cli tools to use python from nixpkgs, I'm not sure how this would change anything. Do you have an example of a gcloud cli command that is broken and gets fixed by this PR?
