Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349071;
	b=qWmetOPLJw/nT2TVZIXbvSwoUwJrZ89XttSNI3eDC515+J/nETHoBO/n2BytThLkpkNr
	 SM4kv1UqQYGbmKpjO/EN1CO9r4db/+S2FfUWuCyVuuieQBCFPltLolJqG5zX7bSQkr2Ku
	 ge2PMONas0gGEGB5VTi3TdtvyKzM1x8Mh9Wn8Gew7lXzuuPfnjJK2e9+oZ35svDuZay5Y
	 HCPlRkkXGDckNSn1mza5FyQ+A6EzpEIW+q9hIk+kGVDpnN4kBnx3f1tBWLcY9c6Q5OU0P
	 6keim8s/r5CGd8Sb/0W9VyKteLzT7sP8RgPcCEYTNRAuphVmh0xWCTcdUdQ3NOD/WJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349071;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3UmUrXu9ANrn5S9TJKLpJLU//7oscMZ1OCCdnJHf3h8=;
	b=Eiyx8MsV3l4D4forsEEgRANjWIqkKR7PzDlqJQomsOrJGjBgAEG/uEFA9NCg1+m/KCEv
	 7mhsXxAidXMEA9Y3tW2c+y3WnOuCE+KBoJrYySgaaHbGi1WjzRZ+zR8J5pJfsofmFwM7D
	 J0H5uwV2SGw6aB9AslrPG6HiW5od4ooSLKCh1277P6/QkwUxL1wFxGPRfsl/SfhK8fRE6
	 aHVjxK09vaj87tbNVT85Bsop/i96SrDGG/fRJivh65nP3/zsewlT8cdFvJMysQtAPdDMB
	 TtHRJdRAIKpv0/h5bGD9eA9IWtDACgu9C3yWi8dIRFa3yxaqrAdN4zMWuxyT5mtcQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JOymTSFj;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927CC606A322;
	Fri,  4 Dec 2026 01:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JOymTSFj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3U
	mUrXu9ANrn5S9TJKLpJLU//7oscMZ1OCCdnJHf3h8=; b=JOymTSFjDjpqBL3pc+
	IqDaExJQl9mLzA37HM2Nni4teTwbJ7V/lM6ZSK/hnOtJg+FhKc7wGHxAIjLUDw9q
	y5YQ9+ZbUAR8+UMuspko6a0eYRRqkfMqrXwJSLyjT51zyadYlQySjWX5VlekiXcn
	2GhEH0bAVUCqbEo4XPeAxyO44=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wA3r6JwHBJrbXjPLw--.31381S2;
	Fri, 04 Dec 2026 09:50:47 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Delphine CC Chiu <Delphine_CC_Chiu@Wiwynn.com>,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] hwmon: (pmbus/ltc4286) support building the sensor as a module
Date: Fri,  4 Dec 2026 09:50:38 +0800
Message-ID: <179634903882.74470.12607115542458648726@163.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wA3r6JwHBJrbXjPLw--.31381S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww1UXw1fWr1kWFy8ZF1UKFg_yoW5Jr1fpa
	n3JayYkrW8Gr4xZrsruan5WFW5Wan3XrWYkF1q9ayFvFy3AryI9r15tryUAa1DCrs5JF1a
	9rZ5Jr1vgF4xA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pinqXkUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hiETWsSHHgxbwAA38

With PMBUS=m, Kbuild descends into pmbus/ for modules. An ltc4286 object
placed in obj-y by the boolean sensor option is not part of that build.

Make the sensor option tristate. Export its existing OF match table as
well: an I2C client instantiated from a device tree can produce an OF
modalias rather than an i2c modalias. Keep the existing I2C IDs for
other clients.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 0c459759ca97 ("hwmon: (pmbus) Add ltc4286 driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built ltc4286.o on x86-64 with GCC 11.4 and W=1 (CONFIG_PMBUS=m,
CONFIG_SENSORS_LTC4286=m). The object contains both I2C and OF
device-table symbols. No runtime or hardware test was performed.

 drivers/hwmon/pmbus/Kconfig   | 5 ++++-
 drivers/hwmon/pmbus/ltc4286.c | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index fd6641316454f00eef8d7b7502da9d76c7ed2c4e..6a4a1ab257deaad79da021115fab83b990803358 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -320,7 +320,7 @@ config SENSORS_LTC3815
 	  be called ltc3815.
 
 config SENSORS_LTC4286
-	bool "Analog Devices LTC4286"
+	tristate "Analog Devices LTC4286"
 	help
 	  LTC4286 is an integrated solution for hot swap applications that
 	  allows a board to be safely inserted and removed from a live
@@ -329,6 +329,9 @@ config SENSORS_LTC4286
 	  If you say yes here you get hardware monitoring support for Analog
 	  Devices LTC4286.
 
+	  This driver can also be built as a module. If so, the module will
+	  be called ltc4286.
+
 config SENSORS_LX1308
 	tristate "Luxshare LX1308 DC/DC Power Module"
 	help
diff --git a/drivers/hwmon/pmbus/ltc4286.c b/drivers/hwmon/pmbus/ltc4286.c
index ea2f9a5a4b24973b577a2292ce76ab70e4430cdc..7e6c2e911d1647758d01a4931ca1b75b18dad43a 100644
--- a/drivers/hwmon/pmbus/ltc4286.c
+++ b/drivers/hwmon/pmbus/ltc4286.c
@@ -246,6 +246,7 @@ static const struct of_device_id ltc4286_of_match[] = {
 	{ .compatible = "lltc,ltc4287" },
 	{}
 };
+MODULE_DEVICE_TABLE(of, ltc4286_of_match);
 
 static struct i2c_driver ltc4286_driver = {
 	.driver = {

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

