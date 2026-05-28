From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Thu, 28 May 2026 07:52:15 +0000
Message-ID: <508573.c4561871018@nixpkgs.nixlore.dev>
In-Reply-To: <508573@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573#issuecomment-4561871018
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check is not working because we have OpenSearch 3.5.0, but Graylog needs a 2.x and hence is not starting up
