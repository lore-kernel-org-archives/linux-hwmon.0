Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520279;
	b=5kutRqbB9TShZ4yYvaBjYLB+rSYjiLzhXd0NCzmF0nTmvaovVqm9DOj4qqunX5EpPCjX
	 kQiPHtbma+9Gl85iMPlvd0hD5srSDxkvgK5Dlu7ttS4sqN+vOdLQFHOW7bSNuzchgyYCz
	 zJhrSiS0DOuAG8y08J3HXm+nLycDdppKLL627N3LvDpM0lOayCul/4gRYYa6f4HzHO23r
	 bGcuXZ98C3fYrXYCdwsaB3qgDi0PwUJrzbcGIDK2cH6/KB5aPDidRpnhgMDHuBWSlta+6
	 ndlt7py+IZyK0KE6refy8Abn8qROtMPPYb4gSuIrxnjClI6arxey3IG4Wz77GoubqQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520279;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uxoT4kKo3fcC+RyryldQgjhzAXOrC+zXhiyKoaYWJDY=;
	b=t1kuRuZtIFXIj7I2i53HLh9baI1fpBMLw67f7NeX6SBV4kuRH2Gky/w1GuWR4gdmQ14A
	 mQC8fq1etW7lM+7yB0EXDjOCe9Wul+AVWejkGh6iRTGHcs2cp3XIXelI/lw2UML8ajzR3
	 +UpNZNUt87lwEdaqTzSyJfFGbX9e3EHmUiTMJd/GiZu8WiZdV4ZsrLox2Ixu2UrC817/E
	 prfdvwEMug/cRj2OCi2aZaijJdAtihJSyNW1DK6Ei2R2otcq3bOTQYlNVSarZhbiqKWCZ
	 7m/qGszH2s1BtMJZC0kYKBIlm7nUIAMUkpFR6+0eb2VNpT2jv7yAAcf367sJ/NmpgXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5DqK0EL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC78606A323;
	Thu, 17 Dec 2026 15:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5DqK0EL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797520279;
	b=VpJRHYssHkfl8Q9Apn6Ii5JjVtkJPYXWaQ02qLxv01vVKFoUj3HRbi2H4q0X88JOK97B
	 eO08Mo1e9WGDTwb19JAbkEiQfEqj/BH9LaQcFCCltnWn9GvjTMTC1Co30yXSZQbVpdYi8
	 oFZJNzw6N2pX6Tn1ryhpi2x1Vhr9FyXVkkNv6V/69eSDx1i5yvxIZQS65wqQU5gZkdl99
	 LsT8yDo42MYg9SCNVxS7Ckw45YmxUEGJ0E/OQpLaKlCa0C5ZBnraCg7EiaOooR0SwR9Y3
	 DyPmZ3A7sEAZrA5aSTCbrbeMJ8HKB7MukDXhTqcEcJiZHbEswZqfNlwu+ZdwTUkMjCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520279;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uxoT4kKo3fcC+RyryldQgjhzAXOrC+zXhiyKoaYWJDY=;
	b=Z0+AQbWB1it7yhkUdqA1zrs4OSfa2m8AzcgcAcGRC7mZ+vUEE7dIqzki2Db+DsuPB3VF
	 0o3zjLBjuKEjYRDvX4nP+qEHz2bWUj1aSbveS6wnsEoHu0E1IUtOX3aypNNQT1pZTmZIJ
	 hNA8iDHAnU7aJ3GMhZW9jutd7DBjQVZGVclnCr6Ce7F0h3dMk5Ur9JTKOMV2iHB2FMaIe
	 AkviAIR66AimLlGxgHKNDlBwpv5+1lR79llbhKCS/YXmQw1sv45ozUaUvfQ8VdSoJZ1ms
	 jaAffAVuyyOOpWZK776/z4CbPt8w+mI7jHqpsB/j8tr5xNufji5pOJklxKp3ta9UrNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E1F71F000DC;
	Thu, 17 Dec 2026 15:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520279;
	bh=uxoT4kKo3fcC+RyryldQgjhzAXOrC+zXhiyKoaYWJDY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E5DqK0EL6lcByJdhL0jIruYCnA/QbE5R+f/88mWFIc6PevpsL1E0ihWn3gQZO/iDw
	 a5U/K/9cu/k0ixk5GN4+n4vruO/BtrIZ+K/KFcMRF13TxhMbtgQLS26yZ4bs2wUrCA
	 eO+vuCwCQSBFcCRMIRF57XxMlpdwMs9RH8tTfsWHvYcq6+eIZn+cjI6oMPGCQTgLuY
	 IYaEigy3nfLbyV9FA86jcJ2Z66ZqffT4riMn0rlM4G233l5iBEYt/UEv7IWQEB492x
	 7VTt0qCKpEqS719PE1PmlWYdfJ9SCIca/qQVWueE9XQUaBtl3pE/oqFjEDtubjG4ao
	 9SRPEHCb5dzOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B819554D7C;
	Thu, 17 Dec 2026 15:11:16 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Thu, 17 Dec 2026 23:11:16 +0800
Subject: [PATCH v3 6/6] hwmon: (ds1621) add device tree support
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
Message-Id: <20261217-ds1621-v1-v3-6-f56f685d27f4@qq.com>
References: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
In-Reply-To: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797520272; l=2130;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=8NZJEPH1/fGVLisn7Bx41ADeG40J4WEq7ngTuMTjd3Y=;
 b=XEArIaJBeir9uyVOHVXlJB3SUkDcR4eRR+n8fo90FxODd5Yaojwn+O6XECUbv24ScQbIDUWbo
 CZPJRezO707AU/r7rT0bE+QS0Kh24GmV2E+Flu19OSRup7/mwIIpyGb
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
index cc706d5825ad..1b2998283903 100644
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
@@ -530,7 +539,7 @@ static int ds1621_probe(struct i2c_client *client)
 		return dev_err_probe(dev, err, "failed to initialize chip\n");
 
 	return PTR_ERR_OR_ZERO(devm_hwmon_device_register_with_info(dev,
-								   client->name,
+								   ds1621_names[data->kind],
 								   data,
 								   &ds1621_chip_info,
 								   NULL));
@@ -546,10 +555,21 @@ static const struct i2c_device_id ds1621_id[] = {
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


