Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607781;
	b=HEBhdW1axrdcfWWfhWf9n9tteYSkas0QbJQUoLvlk+0qotJLC+8PLTdzTfuQLyPzbIrG
	 FW9YCuCR46+HUCo2lWjwnQbRJd4BvxTbz7r+hUpqNY1cDm5k5bQGqER//wYxA+AxQHbmT
	 lZJvmtjic+frLZlAsnntMB5H1hQs/gcNUTIRYta9PL5OK/mW0DKJ6xHu3esmz7hrbO46O
	 0nEG5SXIuWUj4yBAFrzMHMApjt1oGQ253eyif+7I7o9ZLcL8Y/BIIk00VBzWSVt+A8QLL
	 wETixqg5XJf8AuX3Os0+c4K/84fsVSrJ/yodUXylAQq7pK9Zd+xFGh8A0lJBFqdOcEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=UbfZSI6qc4jt7V8pw7aQrxCQdmQlHwSd/4UFcD8sCys=;
	b=iiSS3Op7B9QvQhhc1bEzu466/bErtNDna1It8QANvj8g4AOJRsNkEPbkR43Z/8Rf4+Yk
	 tftop8+QpU5jJlPH1TkevUcd+43bs+rMNLbpFmgmKr/56VUbVWaOdmZTPgR3yomcqqzbW
	 G3+EgHm8XQZcUA6j8rqWqDBVTXUbd+XkGffUvDkDNMGiuUWQleGkgLRY/kUYEXJsLvVrg
	 wvYW5uTgtRBFEPWD2dheqGHwvCoVkfm08LUh57YtYNvL6JUSYL9xI8W1B7m247jIS6EBT
	 FWslEVjDGONjLAmvOKt3NZW+/7LHff7nfjBH1weKEacZIkSDj1WJjL02vxJfviJoaOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ReuFEx2g;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D804606A686
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D804606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ReuFEx2g
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1274260f8f.3
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607778; x=1798212578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UbfZSI6qc4jt7V8pw7aQrxCQdmQlHwSd/4UFcD8sCys=;
        b=ReuFEx2gCCnKDQLmF+2X7b+yNDo0JfehhUh/QEvpzjWtjq6Wc/+1wXhnazr7EXn1/X
         JnQF0kfu/epi59n1tBLjDOMv9FalfsQbHanzQcY6Wo5zWe/y5Tn9M+/wjnw3WPQLAA9u
         QlJS68QaNHPMKYj6spXVDuHvm/82/2GkT/vAhIJgIVBxQLYKqSswBQiS4HuSZpD4nOqP
         X/NoEKZCJkKHUZfhE69kvyUdMdusGmSqnfMM6k3NXUtL2HPuBwEGG9lW/L2dywTjTTqU
         GkC6b+535Eo6qxU3YloDpQsCIp+GmAEVfJZ1a7YutFyeFl8LE/CLKAUgL4DAGqys9+8b
         ytWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607778; x=1798212578;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbfZSI6qc4jt7V8pw7aQrxCQdmQlHwSd/4UFcD8sCys=;
        b=K9VYO9xGSnPQ7LwCLYli6e68hmKT9bcMU+IPf5FudEsv0BSzeaBRCtpd7ox9MnWFgc
         tGVNE/oL1HCeQtU8tWJsYWmLv3AMNJmF/ADPKtIHtOoCnWAC8JE1kH2DuEUWmtzBlM+X
         IgtaXYz6ciD8VVKQbxOAweb/xLKoIxM3AygqN24+p03SRgpXt9WMdi+VWvGSEq6BFaPu
         PqNBg5xmtXNjRIN3Zj42vLH4MGm4nw8Tmf3f85qwju4iAIXn02FzWyY2OCSkeFhjtyPh
         yU4DeTQpFIQbEWz5wUtvPj+Oh5aK/hUB9tEeQfUCImbRo8MTmIMtERCpzZiE3kiNfQkL
         4utQ==
X-Forwarded-Encrypted: i=1; AL+hErG8aYWEKctmhB5wqRnzD8XoIP1mLAwssSznCZS3IrHcRjPWEM8MTJhxJdluGJT/Mvw2JwU4NZCLBVBdgw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmmt+Av2e8sYOcumUt4DXCPalTsIgIlMhj+4rzELiqkuRzkAlH
	8KBcuRo/uf+l4xO9FALIyRD66AsEVHXVi9iZOmBHggpuoiwrldQt+2OrKXN8wq+wtQ4=
X-Gm-Gg: AZFdTZeHuCSJhQAJKP4YVOhwAygXeNqWXtR4pVR6pcYQ/NB/j/3DyWboiLiHYhM+Zth
	F0KFqhYhgusZN9Z9gT5RAx8TrGF/mBy2D4pjfa1Iu/q6AmBQ85UHARRAnu7JA65S4gtPssqNT3w
	rhIW1UDqjWtUD5btazetF/Sc0OCFNUjQ1+kiKbEL8kK19sXLpMf4BPcys88e3g6saAGS7NcW3dg
	tke4FIKwgFRBveSlwh/9W5ZbHdbDZAIJH4yvkhByC+slIC2cobkLtuec8IBcuMMfUrrRs7eKPwe
	dFo0duvJjjAPVY8fq5jRnq6WtNu4Q1Tc9egzg0y9sbWGPvRg5nJbNKah/l98zrVMAnpL0VulkwS
	kiT3B3Y07sJRvolFjDxrTH2FLuW9R0BN/8V0zLMDvxyC2kZdUQx2B+3jk6fSEul1FVJ4wyeqEQF
	8m6cExFBSiGvWU7i2b4y/1Ux7pUIoN1GyXEv+q9HN/ZUxe/hc7MFMTXwEd2BW89rHWGFtMIKJYG
	EonASza8kTP2nEX4/4Oam6YB3d+3+XLBGUXsSwvZkXmg1C6UtiTImmNueM3PfE+qiyFuWfNkscV
	AUaL/gsdtBOTx8U27f0m74axd+XQsPWRot9Q7pHMHtK6vNjCVWU3Hu/c1ubS3Va+TihJx/SOwlF
	1k/sDJf785BICYJCZsC+MVONby6/Bz3wggi3dWQ==
X-Received: by 2002:a05:6000:2002:b0:4eb:1151:b332 with SMTP id ffacd0b85a97d-4ec1d6a6215mr10980672f8f.37.1797607778571;
        Fri, 18 Dec 2026 07:29:38 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm20544945f8f.58.2026.12.18.07.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:38 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Delphine CC Chiu <Delphine_CC_Chiu@Wiwynn.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Sanman Pradhan <psanman@juniper.net>,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 14/20] hwmon: Use designated initializers for i2c_device_id arrays
Date: Fri, 18 Dec 2026 16:28:10 +0100
Message-ID:  <e536d336142177165a825bc1ef2d9ccb84698a36.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=4779; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=X5NFRVLdjpRzyBD5VrFbRRtKDk3HS+/M0kdsQtvth2Q=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEthbUqbjLRqk5pdie0kDSZ3QtEkiHiUZC4Z j+UgrK6pfCJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRLQAKCRCPgPtYfRL+ TtVXB/wK7YjJ3goBGo40U09cbLTolzRvcRQ4GIQAdB6ZDIcuqEUu6yVn2MbeJCIwztd+sbdiubM J/Jkgo3wp2rkBj4TXNJg7gBbvq+nkyiADKZaDlr9ESCipYeCXdqS3dsN6piokgmDNe1mDO/7KEq uuS0pg2FGzvo5HlOjhOEhfUNNQJnnc1RYORkyuAcpZdukfPCgoCVbhhC6Ut1jLSKnlxOdQkCJIM gwgFRebAy5jRwoEdAEVEVWQH7UFmynhiOVPhydU/Qg/xvl24SmiAzFUph9xtbkKskTKFuBZbncN 8mn97kJM4rcAet6ZHFGRn3ZjtFxbGXDb8mgDUh0F7JC2xsLe
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition. This robustness is relevant for a planned change to
struct i2c_device_id replacing .driver_data by an anonymous union.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/ltc4283.c         |  2 +-
 drivers/hwmon/pmbus/d1u74t.c    |  2 +-
 drivers/hwmon/pmbus/ltc4286.c   |  4 ++--
 drivers/hwmon/pmbus/lx1308.c    |  2 +-
 drivers/hwmon/pmbus/max20826.c  | 10 +++++-----
 drivers/hwmon/pmbus/max20830.c  |  2 +-
 drivers/hwmon/pmbus/max20860a.c |  2 +-
 drivers/hwmon/pmbus/sq24860.c   |  2 +-
 8 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/hwmon/ltc4283.c b/drivers/hwmon/ltc4283.c
index a7436ea87ec5..1b7f5306d68e 100644
--- a/drivers/hwmon/ltc4283.c
+++ b/drivers/hwmon/ltc4283.c
@@ -1775,7 +1775,7 @@ static const struct of_device_id ltc4283_of_match[] = {
 MODULE_DEVICE_TABLE(of, ltc4283_of_match);
 
 static const struct i2c_device_id ltc4283_i2c_id[] = {
-	{ "ltc4283" },
+	{ .name = "ltc4283" },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ltc4283_i2c_id);
diff --git a/drivers/hwmon/pmbus/d1u74t.c b/drivers/hwmon/pmbus/d1u74t.c
index 758464a6362d..a15a4d684743 100644
--- a/drivers/hwmon/pmbus/d1u74t.c
+++ b/drivers/hwmon/pmbus/d1u74t.c
@@ -12,7 +12,7 @@
 #include "pmbus.h"
 
 static const struct i2c_device_id d1u74t_id[] = {
-	{ "d1u74t" },
+	{ .name = "d1u74t" },
 	{},
 };
 MODULE_DEVICE_TABLE(i2c, d1u74t_id);
diff --git a/drivers/hwmon/pmbus/ltc4286.c b/drivers/hwmon/pmbus/ltc4286.c
index 2f730a6707fa..ffd46a53c514 100644
--- a/drivers/hwmon/pmbus/ltc4286.c
+++ b/drivers/hwmon/pmbus/ltc4286.c
@@ -139,8 +139,8 @@ static struct pmbus_driver_info ltc4286_info = {
 };
 
 static const struct i2c_device_id ltc4286_id[] = {
-	{ "ltc4286", },
-	{ "ltc4287", },
+	{ .name = "ltc4286" },
+	{ .name = "ltc4287" },
 	{}
 };
 MODULE_DEVICE_TABLE(i2c, ltc4286_id);
diff --git a/drivers/hwmon/pmbus/lx1308.c b/drivers/hwmon/pmbus/lx1308.c
index 37519bda594f..0b88c47c2a2a 100644
--- a/drivers/hwmon/pmbus/lx1308.c
+++ b/drivers/hwmon/pmbus/lx1308.c
@@ -139,7 +139,7 @@ static const struct of_device_id lx1308_of_match[] = {
 MODULE_DEVICE_TABLE(of, lx1308_of_match);
 
 static const struct i2c_device_id lx1308_id[] = {
-	{ "lx1308" },
+	{ .name = "lx1308" },
 	{ }
 };
 
diff --git a/drivers/hwmon/pmbus/max20826.c b/drivers/hwmon/pmbus/max20826.c
index 47ec2be2f3a2..c7f474c34723 100644
--- a/drivers/hwmon/pmbus/max20826.c
+++ b/drivers/hwmon/pmbus/max20826.c
@@ -1009,11 +1009,11 @@ static const struct max20826_chip_info chip_info_max20916 = {
 };
 
 static const struct i2c_device_id max20826_id[] = {
-	{ "max20826", (kernel_ulong_t)&chip_info_max20826 },
-	{ "max20855b", (kernel_ulong_t)&chip_info_max20855b },
-	{ "max20908", (kernel_ulong_t)&chip_info_max20908 },
-	{ "max20912", (kernel_ulong_t)&chip_info_max20912 },
-	{ "max20916", (kernel_ulong_t)&chip_info_max20916 },
+	{ .name = "max20826", .driver_data = (kernel_ulong_t)&chip_info_max20826 },
+	{ .name = "max20855b", .driver_data = (kernel_ulong_t)&chip_info_max20855b },
+	{ .name = "max20908", .driver_data = (kernel_ulong_t)&chip_info_max20908 },
+	{ .name = "max20912", .driver_data = (kernel_ulong_t)&chip_info_max20912 },
+	{ .name = "max20916", .driver_data = (kernel_ulong_t)&chip_info_max20916 },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max20826_id);
diff --git a/drivers/hwmon/pmbus/max20830.c b/drivers/hwmon/pmbus/max20830.c
index 57bc29c8d82b..b677214a25e0 100644
--- a/drivers/hwmon/pmbus/max20830.c
+++ b/drivers/hwmon/pmbus/max20830.c
@@ -138,7 +138,7 @@ static int max20830_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id max20830_id[] = {
-	{"max20830"},
+	{ .name = "max20830" },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max20830_id);
diff --git a/drivers/hwmon/pmbus/max20860a.c b/drivers/hwmon/pmbus/max20860a.c
index 905f916f6c08..b14e8df57467 100644
--- a/drivers/hwmon/pmbus/max20860a.c
+++ b/drivers/hwmon/pmbus/max20860a.c
@@ -39,7 +39,7 @@ static int max20860a_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id max20860a_id[] = {
-	{"max20860a"},
+	{ .name = "max20860a" },
 	{}
 };
 MODULE_DEVICE_TABLE(i2c, max20860a_id);
diff --git a/drivers/hwmon/pmbus/sq24860.c b/drivers/hwmon/pmbus/sq24860.c
index 30202a4b34cf..7bbf312b1dd6 100644
--- a/drivers/hwmon/pmbus/sq24860.c
+++ b/drivers/hwmon/pmbus/sq24860.c
@@ -383,7 +383,7 @@ static const struct pmbus_driver_info sq24860_base_info = {
 };
 
 static const struct i2c_device_id sq24860_i2c_id[] = {
-	{ "sq24860" },
+	{ .name = "sq24860" },
 	{}
 };
 MODULE_DEVICE_TABLE(i2c, sq24860_i2c_id);
-- 
2.53.0

