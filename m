From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.paho-mqtt
Date: Thu, 16 Jul 2026 17:49:47 +0000
Message-ID: <542586.c4994955815@nixpkgs.nixlore.dev>
In-Reply-To: <542586@nixpkgs.nixlore.dev>
References: <542586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542586#issuecomment-4994955815
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In OP's case this would be

* `ERROR at teardown of test_03_publish_helper_qos0`
* `ERROR at teardown of test_03_publish_helper_qos0_v5`
* `ERROR at teardown of test_08_ssl_fake_cacert`
* `TestCompatibility.test_callback_v1_mqtt3[unix]`
* `TestCompatibility.test_callback_v2_mqtt3[tcp]`
