Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225409;
	b=jt9IWB6AdUdj+Iw2JcbvjsutMr4FsRqf5RO6C4kb1k5ZOk2rak8vBBb0dVbxzIk6Brl7
	 iJUb1DjjL+e41oP7eumZAV2+wBWCGN2egHx4eQ3/YSyndDdP8DhvkE+SmB6eumQ39nM/v
	 eytm8exVDQgpGCzMhrGQjNElWGLTagaJEfr5jgtrZ1mAIGFh2gysy0ZdTi1KQ23RkC3XU
	 yiyr9kFzb2ADxkQzO3IVtV0CLKFaBQDqi8Go9mMGBx6hMFfIowbdtVC96pjgSMZkduQiY
	 AiWTeW4zlMLw/SAwYwwGMT1mFD+3fVdt09nGbfI3Cnz/1aRnzt2pJEzSA0kURY9GLkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225409;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vHQ42Qng1bVY0N0fnTzYOJrTBzwYfMXj9ppp0jNkvis=;
	b=a6h/Jirw4G0E82ht5Mv7ZdIFtVkA/FiPiejFkxqC6jCjEaasO1arofHrqeS1P/E4uh+w
	 2bwIcCeYhg+KizG0fVurMuNb1P7rP1zj9xxEb66d4/UUCBcT5duP5tMnbgzfrded1+yXQ
	 3e59oti3NaXCx4omY0IqEOMXSWCg5LKPWI2myctqowQxCXvIrljqWnflV4wVZ2FJdHe3M
	 y3HJz2cxXJd1s9x2raQlFI+Z771KdU/QOWdks6LZhJf3lPnXXwhO+kPiUFVlC2ZgCOMBt
	 PP+gg1KnUr35egIuPHCvsOfubMLYWe8ZTQkKV3GT/hYjqhbooILayRNCqJSmdbAueqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjGYOrkN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC40C606A31D;
	Mon, 14 Dec 2026 05:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjGYOrkN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797225409;
	b=UfAA2cCu9bZ52MBtv/UGyf1Ji/crvzmza04IaEhJej54rMM9kmRYH35aZCwjPRrdoIgG
	 fOYU8c4DyfblHj8wy41D5kQdjmlaoDIM8FgzoJrTiRehMFHOIKRk7Axj6rEiPkg10RiDr
	 nxhSTGuX0QQ1xmehfzr3iJ3Uj4FX3z3thdOIZhoSW4/Udk2vlhSG3TOzGaGQWqRIG71i/
	 3NwY9fX+LBZi6udUP+rfpRAXEPMEIUv+AB5kGm+lAFtxbIBFG6MLu3ZJrv7KxZRqjThzE
	 ZSUfyLTteOdOibZSdymAA1rYXW+CJ4gZZVapkDv+eN9Z736Y62AfiJ8nfHDw4KVjKig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797225409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vHQ42Qng1bVY0N0fnTzYOJrTBzwYfMXj9ppp0jNkvis=;
	b=jvXD/Dy54JppnTWEX1zLb+zqyH2HSAYzWkBabyGNVCQ5MU0AhRsu/QiAOgQqcbPYgDrF
	 9HP/w9Wo5Y+NtajCAXMydTGKtXmVbmJDLQMwPxFbeCxG9bJJ8AzXkibHpvB+7gfusdENB
	 FlXPg7mEBB5ljnus8yP65zfW81FMy+35lyUUmTj6t+Sl2fYr1VYSzquyAI0mLAlLZ63qR
	 CxyGo1VGp2T7vkiPB9o9p4r+oFByGDnb8pXoy8aJaIQke7bApYQ9LwevnTA9MTZLCmm6O
	 4Qn/bfJ9kzdvOcKc5+vEiiXb+j2XsioGxp2vf7XODiZfATaVPvqX8RDQB/nmXVBnm+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2A9D1F00936;
	Mon, 14 Dec 2026 05:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225409;
	bh=vHQ42Qng1bVY0N0fnTzYOJrTBzwYfMXj9ppp0jNkvis=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MjGYOrkNWESu6N6T8E9j80qHRkCFfg3lc7Y7eAbiOxVNlAiEXRSOZ/vUxiv+sjfA9
	 1wcmYYZCCULAGQE/DAEBWzJGvyBGYRCnOb/Be1Jlrs9Ob8x8K8EQxT7WbDFax+CoSo
	 jOEERq8S5rVPbvqn/I6Y8VMEvHVKtd2ruWrqm0Md5rfQ+BJMkzKdNqrJKZiNieuPi/
	 d49BAd+svEQGs+xyxjoh/K1QpEYntvKelU/+2drNvbCwUkqpwiWK5Af1MSiGWQIvKT
	 6XwjLZ5TUnrHYd+3G0l3sl+5YX6OdAhHdGzbpvwOPL0oFQtkw3TboaWfEZo3LRXh2M
	 4nAp7vPa56Ijw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61CEB5393E;
	Mon, 14 Dec 2026 05:16:48 +0000 (UTC)
From: Sourajyoti Basak via B4 Relay <devnull+wiz28.protonmail.com@kernel.org>
Date: Mon, 14 Dec 2026 10:46:46 +0530
Subject: [PATCH] hwmon: (yogafan) Drop nonexistent second fan on IdeaPad 3
 15ALC6 Ub
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-yogafan-single-fan-v1-1-d2d40702b7b1@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBCF4VeRWTdg4g18ldJFNDNxRKJkWlHEd
 zfW3fkW5z9AMDIKtNkBEVcWnkOCfmXQDzZ4VOySweSm1kaXap+9JRuUcPATqnsWjiqipukcFpC
 OS0Ti7R99fx7Lrxux/94lOM8L/c5ZvHYAAAA=
X-Change-ID: 20261214-yogafan-single-fan-3df5ff77bde3
To: Sergio Melas <sergiomelas@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 Sourajyoti Basak <wiz28@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2730;
 i=wiz28@protonmail.com; h=from:subject:message-id;
 bh=h932/Wk6mCzRD9kXrzdDEVvyPYz8M3t3pP2XCYtAxM4=;
 b=owEBbQKS/ZANAwAKAVFIHiywO/RaAcsmYgBrH3u/RSBpdWK7llcWwDjHsNuxR1JGjj2o/znCJ
 CprYJ3Hmi2JAjMEAAEKAB0WIQQgHAwNVCJBw6uKChlRSB4ssDv0WgUCax97vwAKCRBRSB4ssDv0
 Wrj+EACVZdei7I6w0x1lyA4LP+txzjf/w1zFNxIbM5e75ut0sBCeuKKayT3KmLovce7byPBalG1
 ANdD97EU2klonpHtqecVeH40Kz65MAji0SkJQam5iK/Os0vF1400omON6eKYX9es5AAAfJ3l9Nw
 Qckrf6GbW2+wk3cqmAEJ39oXNLb3BwFptKYtHqw4ovwOvFtM4ZxpXYKDgTGzXlrrhQTg/JeHOOe
 BBcOiC+4OFEKY2fF4lSH5To3GcIYlQnKmV6hgVfcOK/IfdmnbRD7HDPD/Nl1qVXkqZfeGOUKV0d
 sEzQpaUUrO73AheMvQm3YBmnUYJnqhJhqOEJP9rkL5gYSc0Dp6JWA1FUnpA3lMAEpKcipQqvCW8
 FEhVLS52wm3FdYtt+e0heDph0/qyrv/0Xr+vjMMe6IT3/FMpoPJgsb1FVxhALkCBJ5m/+UaoerC
 AbGjBnSCXwc7PDFjnbE3UI9snh/ed2PvfnkxP2L7HGS97w6R/3GYzi1JQ00Ap+gN0PdzBdJ8itF
 NRrhoAjkCHOAvC4Y5hH6zMTTYToWyv7xcM10hU+6NeR21yM8feH+3/xzbcmMkJog/0UNexa3D80
 bToCyYmMnNtiBuGO135mZ6gd7fJTrKB6A5t4DcQebw0Y9oV9fVtPItKidRxQ27oQEHubGgzNbZv
 MqOxaKND0EOLPng==
X-Developer-Key: i=wiz28@protonmail.com; a=openpgp;
 fpr=201C0C0D542241C3AB8A0A1951481E2CB03BF45A
X-Endpoint-Received: by B4 Relay for wiz28@protonmail.com/default with
 auth_id=1862
X-Original-From: Sourajyoti Basak <wiz28@protonmail.com>
Reply-To: wiz28@protonmail.com
Content-Transfer-Encoding: 7bit

From: Sourajyoti Basak <wiz28@protonmail.com>

The Lenovo IdeaPad 3 15ALC6 Ub (82KU) entry is configured with two fans,
read from the FANS and FA2S EC fields. The machine has only one, so the
driver exposes a fan2_input that always reads 0.

Lenovo's part replacement guide for type 82KU lists a single system fan.
Under CPU load, fan1 rose from 1900 to 3200 RPM while fan2 stayed at 0.

Use the single fan configuration, which reads only FANS, and update the
documentation table to match.

Tested on my IdeaPad 3 15ALC6 Ub with hwmon-next (7.4-rc6): only fan1 is
exposed.

An AI assistant (Claude) helped draft this commit message.

Fixes: b1c986faa7a9 ("hwmon: (yogafan) Add support for new Lenovo models")
Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
---
Earlier report, with the DSDT dump:
https://github.com/sergiomelas/lenovo-linux-drivers/issues/11
---
 Documentation/hwmon/yogafan.rst | 2 +-
 drivers/hwmon/yogafan.c         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index 4cbcd1258..b49dbb3ad 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -89,7 +89,7 @@ immediately to ensure the user knows the fan has stopped.
  -------------------------------------------------------------------------------------------------------
  82N7           | Yoga 14cACN 2021    | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  81TD           | Yoga 740-15IML      | 0x06      | \_SB.PCI0.LPCB.EC0.FANS        |  8-bit | 100
- 82KU           | IdeaPad 3 15ALC6 Ub | 0x06      | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 82KU           | IdeaPad 3 15ALC6 Ub | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  80V2 / 81C3    | Yoga 710/720        | 0x06      | \_SB.PCI0.LPC0.EC0.FAN0        |  8-bit | 100
  83E2           | Yoga Pro 7          | 0xFE      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  83DN           | Yoga Pro 9 16IMH9   | 0x06/0xFE | \_SB.PC00.LPCB.EC0.FANS/FA2S   |  8-bit | 100
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index c54102028..6fb7960dd 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -249,7 +249,7 @@ static const struct dmi_system_id yogafan_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_PRODUCT_FAMILY, "IdeaPad 3 15ALC6 Ub"),
 		},
-		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+		.driver_data = (void *)&yoga_8bit_fans_cfg,
 	},
 	{
 		.ident = "Lenovo IdeaPad 3 15ADA6",

---
base-commit: d68da30432cbe77e9daf2f95e84d9aa3900e0cf0
change-id: 20261214-yogafan-single-fan-3df5ff77bde3

Best regards,
--  
Sourajyoti Basak <wiz28@protonmail.com>


