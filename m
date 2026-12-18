Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613898;
	b=DyD1iwikvXbYI2zVl1ts+NGwm7AIqJJYEItMGsAZJp3uVp+Gg0Z2a6dDFYPW0sy5CjVq
	 dGGsOGqQ6VA2s5vqnmTFbswYY0A6eUkfINrYP/dnUL/Ck+uzV3P4f5LslE/pO7a4dH0P4
	 9YyCFlGG79tLB4PBVdEY2QG+dbhZ0k2OhNgb1nYlLlf24EPtY0uItW6anTG1/HZHQbOdk
	 YDjGW0ficL3wawVPdhHXnNEC8u+cwVOWSt7+a0A90pqa9fizSr5U6Jxl4IDrdsk4BRvvb
	 g2pYRlmawlFUODFEp1B7J8ACZ71H4OuOgeFfnxxObWQmPqAy4Gm5PTbNG11FqjOG3/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613898;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UtX9VTSQCnvneo/JlSRCe7crFp4wC5XthY6tiVxl6Zs=;
	b=i2Z5hc73OHVsqdTQ/zJHziceGdf7vJOXopfPI/NC8fD1JgkzfUROH9nNwGn/yOdaBreI
	 P9hrTZuCUkegF0LcugG0czaHKgdUTYFWKyuLx1Bc602goq2300T7VMsASB5Ad7/7qcQkc
	 nsr3WRPDo7EAe9C1TjXx8PKDk0Og2IbhRwIIWzhirIGmQ74pmDL1h2AwRlKmCOlXXUD9i
	 soGe6fS7gdqMunVSnim4Gv9GhZijMyyMb2Ndi4U+tYl5/olnOhL4N5qkcAyHM395hEsN9
	 TdbyK0XuxcyP9FshxiB8XzU0cuLOJUmL0o7ZdB4fB3y1RhStD2cWODkpdirWhVAM1Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmjKCveK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B099F606A682;
	Fri, 18 Dec 2026 17:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmjKCveK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797613898;
	b=pQBN2D0bsa4WO4lLGex2KwoMatmbmL4xu9d6FwwJ1OBaAlIaKtCxeYhZgZnwGeKFLJIx
	 XGr29EZ8blLSXfR247zUjDoJ9H6F/kENDJjX+JEAA59sSXIIx5UzGXmmd0dst5/p99T3m
	 H55r+MOfLRX925lVbmulmal+5Sgums5GYtUSizFtMI1nKTiiGG2a7up+fG2w2+WLIg6oR
	 wAo2nd07/4zm3dfL7+WAONAey6hWrt8s7GJq93fGVHMfkJzHOw8Vm4QxC6ug7/cPvowv0
	 otSm7DTx/b8x4SZuObpdqXker/MVcVzJcMX+fpXbEyDWHz8tx2NZJYJryPwaFZiiveQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613898;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UtX9VTSQCnvneo/JlSRCe7crFp4wC5XthY6tiVxl6Zs=;
	b=o0fuPziJVDHAONTLW6oHKC5fJLgR3VzfMPgLgBw03a+njY9x70kBwvFMWHss1c+uLZXS
	 Jn0fuiWxrvtERh4rMLCfMXKq30GZWo6d3hdL0anH0NhbSDS0hqWYBizHWb9GBXSg7+5NC
	 scIX5EyKlYbyqIDGFzISZ7/uChJTke8iYFegnBx8y30OnhraNYlGqVSvYpyhjWkjuohp9
	 4M6Xz8FNwYEZZV2OxBqKw8Tvs5kVXiv5HtLyhExKHPDgPDJCYeBlk/o0r5da3xsmt8cTB
	 sbABYP5wL2yJd0+vh0bkZmPnPyz/3nSKyG50aBCLda567qRWjGlk7erbl9Lw26JYu4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 001321F00AEB;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613898;
	bh=UtX9VTSQCnvneo/JlSRCe7crFp4wC5XthY6tiVxl6Zs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MmjKCveK/PsqD3QBVdQ4+EuedRbriCcDNOb6pzK3Ofhdo1y9aC38F28gDzJPYIc9Z
	 7cD92CgRGIoWmqGZFHnK/caWceoVLr746IQi/k14Nlbeh33wvTyLFrqBmovswJ5SKs
	 PZ25kdwJHwOEQtOogFvj2jz9ACnKFRTTKvYsTkKl4PE7sq1QWCmCxcro8ht7OgP2aT
	 kmeA2E/juCnffw/wnsQVaK0Ai5JsGZzbkyGNZ8u+3ECX7FVaNzmZuzpTc5D/q8PM8K
	 LIlliS0v/Lre7HCZPent4UG5X/Pw+TYf0BMeTenMUTxZE0HwvjNNMnAYaHv0L/LE3U
	 TH0B/7B9K7ZHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 840B95540F;
	Fri, 18 Dec 2026 17:11:37 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:42 +0800
Subject: [PATCH v4 6/6] hwmon: (ds1621) add device tree support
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
Message-Id: <20261219-ds1621-v1-v4-6-e85e803966fd@qq.com>
References: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
In-Reply-To: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797613900; l=2130;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=Jk+VviwrSvgO129OXMkNXgOBeC6IM1FxoE0ja+BvRWU=;
 b=c7et+BI3A90Wrz6BVHgcUalebyBMdOos6523l8oant6HOF+1pmbQWVTbymhfOJOQycTo7pA3o
 g0uFREhm0AVBwFld8GHYJ80nKVxG+UQ75NpEyrR5chBGvjg3FYdtdRH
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
index b3e02ce8b3d7..5bf34e0b9041 100644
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
@@ -558,7 +567,7 @@ static int ds1621_probe(struct i2c_client *client)
 		return dev_err_probe(dev, err, "failed to initialize chip\n");
 
 	return PTR_ERR_OR_ZERO(devm_hwmon_device_register_with_info(dev,
-								   client->name,
+								   ds1621_names[data->kind],
 								   data,
 								   &ds1621_chip_info,
 								   NULL));
@@ -574,10 +583,21 @@ static const struct i2c_device_id ds1621_id[] = {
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


