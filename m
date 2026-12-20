Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797746726;
	b=GqujGteMABpGYYu5Su9YbWPwQbmek0RQYOzNxFU99Yie3zlKcAnk2ZRCX9GUi9k1V+/3
	 cXFZEJ4Vg4Q3VKAwB6G5892ow/d2mfFLlBKDZqq2mvUut0G4nyhBTDOVYL3HC84WMnsQl
	 hlkj5eDiiwiSCrYirqU6kQS7/OOlQA09anBkg19zimtRMp3+hfq1s2TmOKQ4hmgENdlZl
	 snfueMwFdZf6uWG9Zdsi75UWF9/IuKV9IXC5LcQY1jPcp4tk+sYAter/TE638RVEZIbfE
	 cvkpZzqdMU0ccTmmm9Uj8iLiV85ty74jBlWkZ8aO24HZsSsn4TDNCPStAK8ZW4Wkhxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746726;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9B89DQ5TRx2cyAuMCWXYLc3pih5LqU4XhvQHFbRklcc=;
	b=oa4mHV2yU5jRGtKur1w2uCzdEi5R4qU0OU8VtzcVOOcC3B7ZdNV/+2yTRtzG09LF7YvL
	 Oxplgw4I60wx/mAeKrfBx3zIcO76fcpK054n9kS4ab09Bmo5oZLiMUydeVnoA3QUO6bkZ
	 QrzFmRk2PQQRC9RNdYZHGQuGCDclW6/Tpxkr2QE7nK5n2/khUMZe1OngtGe8Sbk/Ps5uY
	 nHUKaBtif0Fktyn3z1sJZ6iiVqLb1l5FrcdIjlFd0zwePFIc1d75HcF/+ADq5nHIhwRqC
	 WasmbzOvi+EwyQsbwW+HZeFqpncvu/E39lqvhh11373wor4AD3GSgjPF42tyl4SVzAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5bP3Jjw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C41B606A336;
	Sun, 20 Dec 2026 06:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5bP3Jjw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797746725;
	b=mGGGhJ1aY5xpyf1xxBCEcClJOo09j675lY1QM7uXAeq3Q7u2DinaZ2MX/hkOMgYofIiH
	 vrAw3aoXLWxYEW/TIrJpY9iBNmRqq/DBTy7XVezy+MW6XVIF1ULkSpANG7fLo5FFOLOpt
	 E3pUPc7Q4qwVxTSK8xlppN8tUcGr0uj+vX/ijGzYOFwuHX8y6Oq4rCe8EriQ8ErP8R5F8
	 SAOae1dAj3KP2DVUqdHER5C0/NtO4moYzkhxPKk1EBs/cGyRrj9PE/OpsaF1Hx9moz8gO
	 0wjTbXBloIJ6Eg5Tia0ecqA6TVYk6sF/571wQ9Q8HpBWdA7l/YMZOcE0mZZ21phI08w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797746725;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9B89DQ5TRx2cyAuMCWXYLc3pih5LqU4XhvQHFbRklcc=;
	b=2xWPizG37Qx4ftJl0ADnnpCUh9Gq/jF55g9IsC3Ia0SEHfNMrxyVNG9y050L8caJjWPo
	 22dTJCQD221a62vsjv3JmHb5CISlYCyupiMqlM9Bs3qeQUz8YZoFB6kyS+pUq8LtDkC18
	 cqowPdOPtVaMBO2eaUwBKT4D73prKSneSldmVhyPsqmnb+yZx6Z0rJT1rInWGeMscRpM7
	 2E22HAtElcE9jv9fI4qq//1opTeVuZNXJTWw6QuMLCHMeVKu8BR3WcH9NChY5FNc7dwis
	 XCHWct0TcU9R32rhQojCr/3zXJcqhNJZueLHDZJVJfZqb7pGVgNd4HTKQYJbrnOIKDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CD2E1F000D9;
	Sun, 20 Dec 2026 06:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746725;
	bh=9B89DQ5TRx2cyAuMCWXYLc3pih5LqU4XhvQHFbRklcc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N5bP3JjwHjNFLhrrDlquxuQZaFJZ9s/ufo7Vbo3iNcIIyJk5lCP95tBKz2gDp4UuT
	 8+zfKlej4rGFN3qCVyMjF6DgT7SH+JL52nOCnJPtvOU9CsnTDpI2ImwhezgDk8/Jqa
	 Eaqko5Yv85Tr76Wg2SobpUqQkedpdyfbJE3Su6whk6xmT/D59Z9k6ahsLXd6S8qDhr
	 zEdl/AaIS9gMgnV+ZxRP2MEdx8DNp3ck4/D+ZQHQCf+Lm16FZHQ+gwS4+ABDuqART/
	 VylTTC8t4oG8gtk9xFIGwhdzzetQIOiiBqIrDUZfSAgLzh2jDL23bemddRqAXeLyq3
	 vqCMtpEq643vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE63855B45;
	Sun, 20 Dec 2026 06:05:24 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 14:05:33 +0800
Subject: [PATCH v5 6/6] hwmon: (ds1621) add device tree support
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
Message-Id: <20261220-ds1621-v1-v5-6-fedbd9ed7771@qq.com>
References: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
In-Reply-To: <20261220-ds1621-v1-v5-0-fedbd9ed7771@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797746730; l=2130;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=0nPs2XjWPqCXrRByGqtJmN29CyfkOeT3gOlkma5MQqM=;
 b=BQvvhL51EJzZi92eC/tcoMTI3EbFqrDOwJNf/Rb2V50Ot4Uz2Qxeluck4CbEpbtDtpe7x30iE
 CuDuf3iDezWCKX4gDE+xJeyqvBdVt2+Zra1n/kII8hHYVlWygzYAUKQ
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

Add an of_match_table for the supported chips and use the chip type as
the hwmon name, matching the other instantiation methods.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/hwmon/ds1621.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index 2c12741982a6..5c129796a56f 100644
--- a/drivers/hwmon/ds1621.c
+++ b/drivers/hwmon/ds1621.c
@@ -27,12 +27,21 @@
 #include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
+#include <linux/of.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
 /* Supported devices */
 enum chips { ds1621 = 1, ds1625, ds1631, ds1721, ds1731 };
 
+static const char * const ds1621_names[] = {
+	[ds1621] = "ds1621",
+	[ds1625] = "ds1625",
+	[ds1631] = "ds1631",
+	[ds1721] = "ds1721",
+	[ds1731] = "ds1731",
+};
+
 /* Insmod parameters */
 static int polarity = -1;
 module_param(polarity, int, 0);
@@ -563,7 +572,7 @@ static int ds1621_probe(struct i2c_client *client)
 		return dev_err_probe(dev, err, "failed to initialize chip\n");
 
 	return PTR_ERR_OR_ZERO(devm_hwmon_device_register_with_info(dev,
-								   client->name,
+								   ds1621_names[data->kind],
 								   data,
 								   &ds1621_chip_info,
 								   NULL));
@@ -579,10 +588,21 @@ static const struct i2c_device_id ds1621_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, ds1621_id);
 
+static const struct of_device_id ds1621_of_match[] = {
+	{ .compatible = "dallas,ds1621", .data = (void *)ds1621 },
+	{ .compatible = "dallas,ds1625", .data = (void *)ds1625 },
+	{ .compatible = "dallas,ds1631", .data = (void *)ds1631 },
+	{ .compatible = "dallas,ds1721", .data = (void *)ds1721 },
+	{ .compatible = "dallas,ds1731", .data = (void *)ds1731 },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ds1621_of_match);
+
 /* This is the driver that will be inserted */
 static struct i2c_driver ds1621_driver = {
 	.driver = {
 		.name		= "ds1621",
+		.of_match_table	= ds1621_of_match,
 	},
 	.probe		= ds1621_probe,
 	.id_table	= ds1621_id,

-- 
2.56.1


