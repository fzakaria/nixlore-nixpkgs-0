From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: thread integration cannot find python_otbr_api
Date: Fri, 04 Dec 2026 20:50:24 +0000
Message-ID: <597552.c7423877826@nixpkgs.nixlore.dev>
In-Reply-To: <597552@nixpkgs.nixlore.dev>
References: <597552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597552#issuecomment-7423877826
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reproducible on a new clean instance when trying to enable the thread integration: `ERROR (MainThread) [homeassistant.components.thread] Error occurred loading flow for integration thread: No module named 'python_otbr_api'`
