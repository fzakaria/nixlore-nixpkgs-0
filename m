From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.17.0 -> 8.18.0
Date: Thu, 08 Jan 2026 16:53:18 +0000
Message-ID: <477844.c3724764474@nixpkgs.nixlore.dev>
In-Reply-To: <477844@nixpkgs.nixlore.dev>
References: <477844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477844#issuecomment-3724764474
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl.tests` built, except pycurl, as something deep in its chain failed due to OOM. I will try rebuilding it
