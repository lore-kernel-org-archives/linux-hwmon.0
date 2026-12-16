Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408065;
	b=iSjTfwLh5A2uvTZvvXtA5HMsEA+dEenCEBE+qC0CVK7txNlXCsmUk+MIgPVvYLajLZ/h
	 Bd2mvWBlnnUiFZNa/gm+zyEHfHAHvx1z9vg7QZ7imGU09ZyeRT+1EI4kHHnC+9Ioj/pTo
	 /Woa8nG/ZizRIPW9sINEO2y2qZcGqyPnAnkgaCwGhrzIz5i5Kl5CcoKDspXa4inwMQrTA
	 CfJoRE3Kw1rQ3R82HTUrb0tPQqa3El216tSCzVrBGWOY/qJLk2iVHPnVKqCtreoMjUEFL
	 cZ34zfNJhfmSs/Fm4CEQRIsCbDjlkRKg7tgfGYFCIsbTL8uyoMVZVvkLVe/7qF7Lf4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408065;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bammVPWUjhQ171O5ikk/NDY9Lfj8Ne4werOXKTa1ts0=;
	b=hCzcR79Hrds0b1/Iqlf8jefgGrJrFzLdYtqADwZKt+BAMztTyi5pH+2Y8KkaweYUdkng
	 onTWn+Oig+gNQTUMv8HaTrXPdU41N0xLv8NudxWkuuU1nGg+OIRPFspkKXAn1IL6t2N0b
	 5y9Bm/hZNpwlCZKQ1szFkZQdxcT69wUmLDK75ftugofDHcdFrdQ4efYqZAPjcWaGqmOnf
	 BqkWi5UfjaT/+kUqVVDsvflRjnLgn5evJ6zeyRQQlDtrDRP8lIq7vZDYr2ZcoM838M+OC
	 hDR/o5xlnyWbbAfz6CIAl3XNHKAzDQaJUGAZ9gGCy1ENJB11kj1WV3Iegcn/zRf9U+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EyDfBtJb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915B9606A322;
	Wed, 16 Dec 2026 08:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EyDfBtJb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797408065;
	b=RDU7IQo74nb62EF6nbdBggf29Sq8i/98eAMycw6z0vUIhDj1YMdI+vd/3wlQu4MwXknw
	 pRAXZ14a3mowGApSl2MzAIlbHUd+ll+IpeUl3OHcBX6/iSvosVEG9+8d0d+R/Gt+pkxKJ
	 GAYvVA/h5GcUzuZ4TZcK/DptQUO2sElXUUpFpWFsKp4Udj4/zPBbHJ/EuOa6aVV1BuWgl
	 UsCMHeJpBCNyWYYEOWZjnd9PCAB4kivTM//f3i6a4gWJ4Gx1dF7U8aWkzoSFEaFoxRIR9
	 EKi0spw/fxEKp/apX5nC8/yYAXDkd21uU7d7T8UJ7DsKK3+wsY5mgITIqLmo0c9UaAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797408065;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bammVPWUjhQ171O5ikk/NDY9Lfj8Ne4werOXKTa1ts0=;
	b=wb9lMXBbaAoYjkuHj8i2W4sUyO0XLZDFsSsQ0HXBuEdolRLq78OoD8Z+mFqmEzYL9tkb
	 iR/DWZ/sycQCI9K5x6IezVjXlfLPjJSUcql9RwsA9sLBfdlAA1DZg3+H/r7L/cU2nw23n
	 c2VLnNJSYlgDBEKVDJentlKKpHwEHMUzngzk4Af+qyUrAwKj2GWtA4ck5xxLkg/wXkKmn
	 0ECWVuPw4Zsz7vsVPlD7oz2wu2vqhNjGvF3ODEArvCwUxKlPHAW+xzZ9TEojH/lvbsSAx
	 c5IrH+ldQz+ZsubKHdcLr8zQgdSAMWOGOfh1daObIeH1rt2OOquHscM0HygYvb/VKYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAFB71F01566;
	Wed, 16 Dec 2026 08:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408065;
	bh=bammVPWUjhQ171O5ikk/NDY9Lfj8Ne4werOXKTa1ts0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EyDfBtJbmfPINaoL9c17JWjNtCQzY961RQqb2PgaYR8Fw9FxiGOX/WyEy8OkRYhWo
	 xFXVbi4rDS2OTbDHty6hE9yE09Ok0wtsDKQ0IsJir1ksaech67HiUywweV3yHvFZ85
	 HSm1ZXUHjKWjzFb+a+6p1gBdF7jdhm8Di2d12muudzTxLTNvoHPFqONvNo4w70BNG+
	 v1lKMY8OA6u6GR/DssmMxs/LK5VHEkhLnZg3jPfwTtqkAkudLp+X6OFXpv+mDzXvvP
	 37dkd7Rm0U4xDvRYCU9HSaHfZPMjf2LJ/wGUsAqRokE3cgXB6DZf13hv3hjteKPpHx
	 wYhkVbS5Z/GAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68ECA5456D;
	Wed, 16 Dec 2026 08:01:04 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 16:01:02 +0800
Subject: [PATCH v2 3/3] hwmon: (ds1621) add device tree support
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
Message-Id: <20261216-ds1621-v1-v2-3-1d1a96cfb392@qq.com>
References: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
In-Reply-To: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797408062; l=2019;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=LtATccWPYuwyTgSK7oAp+sKdvQw5ESynkzPvwp17Fms=;
 b=BvnLK4fcs6Xu0/6KezuNNZorYnQVC1qW01IM5MkvAlRgM+XlyUhgG/ky82Q86ab2pQAACmSMm
 mA6pSUZfnkUCKT129u7AmzghpjxXdDhOuDJiXWNppJFjNGm2QlC6jnw
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

Add an of_match_table for the supported chips and derive the hwmon name
from the chip type, so that a device tree instantiation gets the same
name as the other instantiation methods.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 drivers/hwmon/ds1621.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index a13b3e0acff1..73298764e085 100644
--- a/drivers/hwmon/ds1621.c
+++ b/drivers/hwmon/ds1621.c
@@ -34,6 +34,14 @@
 /* Supported devices */
 enum chips { ds1621, ds1625, ds1631, ds1721, ds1731 };
 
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
@@ -527,7 +535,7 @@ static int ds1621_probe(struct i2c_client *client)
 		return dev_err_probe(dev, err, "failed to initialize chip\n");
 
 	return PTR_ERR_OR_ZERO(devm_hwmon_device_register_with_info(dev,
-								   client->name,
+								   ds1621_names[data->kind],
 								   data,
 								   &ds1621_chip_info,
 								   NULL));
@@ -543,10 +551,21 @@ static const struct i2c_device_id ds1621_id[] = {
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


