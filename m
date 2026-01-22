From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: npm build with Node is used over native
Date: Thu, 22 Jan 2026 12:12:03 +0000
Message-ID: <479344.c3784070453@nixpkgs.nixlore.dev>
In-Reply-To: <479344@nixpkgs.nixlore.dev>
References: <479344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479344#issuecomment-3784070453
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

npm and native are two different distribution channels; perhaps we can support both. I've created a new `claude-code-bin` package.

Check  `https://github.com/NixOS/nixpkgs/pull/482651`
