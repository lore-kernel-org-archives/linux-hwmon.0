Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787441;
	b=KbEuCuxy92uDdiKk/ZqheU9/j9fFuH9rmK0EE9Bj8YsdFojQ9/4/+ahw5iqtxCmmVK6U
	 +tQF2RcVL2YxM1iTNukzCz6rmd+tolrbr4OgsAERkbvLT9dgJtyrbQiEzFoKdQ28a4vtN
	 p3HRYR3eREAraOk99zTtDC4Q7PMCuHJZa6zKsUs+xdokRSIt5sMjOY30oSozKmglsIeCi
	 g68VDEEZELRC9sEyaG98QI473z+9PooNaR6xEO6HrcglWVMMJnhgEGLad/5N7zR7jknS7
	 1gZrpKOPt4OJdyuBRsQzXzM9+sw140a19B+J0VCUe7xQmERYVV8xckKqdFD1foARFGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787441;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=j5GnfHWFgHZR+ChOtF+QfMYaeCqI4x2zhbQsoe8rvzM=;
	b=JvqgrLLr+UWrPrfRIoT4kh7ILdTWqCgV4tO61nR/War6MBkc5pM558QaCaQ7Nobn3S+S
	 HzOcg5TNwzt2R0RSVC/ssVd+ZirUaubCNHobLHvE/+W2j1gQi6aDcLiSha/oU8SfkOc4t
	 RdwxQIo/qciNz0mzmBi3Fed8tB5Eq9XP7aXirjXSZFbAXcw6Iec+AxeFqPnZnSP7aYKu2
	 PiA9wbtGdGgVkMb+T+2E9GmOETiCoksRMDpFn7xuwFAqGFMusI8STftWbDZWqpAu81l2y
	 H6Ht3NLapcm/IUzFTfpasYZo+0NS5tkoY4NXdvEDcRyJBwe4DKY5HUljKr46sh+YQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=BdxKCAM5;
	arc=none smtp.remote-ip=1.95.21.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7119606A31D;
	Wed,  9 Dec 2026 03:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7119606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=BdxKCAM5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=j5
	GnfHWFgHZR+ChOtF+QfMYaeCqI4x2zhbQsoe8rvzM=; b=BdxKCAM5Egc0qNVoJe
	sj0Mn5p5XiqQwmAfyFcF+gbx6uapWP9Tc4S7PikTVpCnmGiMP+F0tI0TpFNkSmcy
	EH0rXgyIQWRS+LhSd6SwLeTJLgPQeYFJG1UhA7aKOOxHGVwYsd09UsJDDx5Epfv9
	wYFN/5Tn7YFDYZ5obuwhkRXSk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgD3V4TGzBhrgaMyBg--.42425S3;
	Wed, 09 Dec 2026 11:36:41 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	vjardin@free.fr,
	carl.lee@amd.com,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v2 2/2] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Date: Wed,  9 Dec 2026 11:36:36 +0800
Message-Id: <20261209033636.1481658-2-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209033636.1481658-1-wenswang@yeah.net>
References: <20261209033521.1481417-1-wenswang@yeah.net>
 <20261209033636.1481658-1-wenswang@yeah.net>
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
X-CM-TRANSID:Ms8vCgD3V4TGzBhrgaMyBg--.42425S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF4rWrW3tFW7Zw4DJr17Awb_yoWrCFWxpr
	W5Cw45tr1aqF17C39a9rZ3ZFn8Zw1xX39rKFZFk3WxCay7Wry0vFyxKFyqvF17KryYvw4F
	9w4IvayDWanrtrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiOQpG6msYzMp7TwAA3e

From: Wensheng Wang <wenswang@yeah.net>

The mpq8746 has same pmbus register with mpq8785, so adding
support for mpq8746 in mpq8785.c.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
v1 -> v2:
	add support for mpq8746 in mpq8785.c

 drivers/hwmon/pmbus/mpq8785.c | 85 ++++++++++++++++++++++++++++++++++-
 1 file changed, 84 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index bbde55028290..db07b1ae9471 100644
--- a/drivers/hwmon/pmbus/mpq8785.c
+++ b/drivers/hwmon/pmbus/mpq8785.c
@@ -12,13 +12,17 @@
 
 #define MPM82504_READ_TEMPERATURE_1_SIGN_POS	9
 
-enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
+#define MPQ8785_VIN_OV_UNIT	8
+#define MPQ8785_IOUT_OC_UNIT	16
+
+enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785, mpq8746 };
 
 static u16 voltage_scale_loop_max_val[] = {
 	[mpm3695] = GENMASK(9, 0),
 	[mpm3695_25] = GENMASK(11, 0),
 	[mpm82504] = GENMASK(9, 0),
 	[mpq8785] = GENMASK(10, 0),
+	[mpq8746] = GENMASK(10, 0),
 };
 
 static int mpq8785_identify(struct i2c_client *client,
@@ -88,6 +92,80 @@ static int mpm82504_read_word_data(struct i2c_client *client, int page,
 	return sign_extend32(ret, MPM82504_READ_TEMPERATURE_1_SIGN_POS) & 0xffff;
 }
 
+static int mpq8785_read_word_data(struct i2c_client *client, int page,
+				  int phase, int reg)
+{
+	int ret;
+
+	switch (reg) {
+	case PMBUS_VIN_OV_FAULT_LIMIT:
+	case PMBUS_VIN_OV_WARN_LIMIT:
+		/*
+		 * The resolution of PMBUS_VIN_OV_FAULT_LIMIT and PMBUS_VIN_OV_WARN_LIMIT
+		 * is 200 mV per LSB, which is 8 times that of PMBUS_READ_VIN (25 mV per LSB).
+		 */
+		ret = pmbus_read_word_data(client, page, phase, reg);
+		if (ret < 0)
+			return ret;
+
+		ret = (ret & GENMASK(6, 0)) * MPQ8785_VIN_OV_UNIT;
+		break;
+	case PMBUS_IOUT_OC_FAULT_LIMIT:
+	case PMBUS_IOUT_OC_WARN_LIMIT:
+		/*
+		 * The resolution of PMBUS_IOUT_OC_FAULT_LIMIT and PMBUS_IOUT_OC_WARN_LIMIT
+		 * is 1A per LSB, which is 16 times that of PMBUS_READ_IOUT (62.5 mA per LSB).
+		 */
+		ret = pmbus_read_word_data(client, page, phase, reg);
+		if (ret < 0)
+			return ret;
+
+		ret = (ret & GENMASK(9, 0)) * MPQ8785_IOUT_OC_UNIT;
+		break;
+	default:
+		/*
+		 * These registers are not explicitly handled by the driver,
+		 * as a result, return -ENODATA directly.
+		 */
+		ret = -ENODATA;
+		break;
+	}
+
+	return ret;
+}
+
+static int mpq8785_write_word_data(struct i2c_client *client, int page, int reg,
+				   u16 word)
+{
+	int ret;
+
+	switch (reg) {
+	case PMBUS_VIN_OV_FAULT_LIMIT:
+	case PMBUS_VIN_OV_WARN_LIMIT:
+		ret = pmbus_write_word_data(client, page, reg,
+					    clamp_val(DIV_ROUND_CLOSEST(word,
+									MPQ8785_VIN_OV_UNIT),
+									0, 0x7F));
+		break;
+	case PMBUS_IOUT_OC_FAULT_LIMIT:
+	case PMBUS_IOUT_OC_WARN_LIMIT:
+		ret = pmbus_write_word_data(client, page, reg,
+					    clamp_val(DIV_ROUND_CLOSEST(word,
+									MPQ8785_IOUT_OC_UNIT),
+									0, 0x3FF));
+		break;
+	default:
+		/*
+		 * These registers are not explicitly handled by the driver,
+		 * as a result, return -ENODATA directly.
+		 */
+		ret = -ENODATA;
+		break;
+	}
+
+	return ret;
+}
+
 static struct pmbus_driver_info mpq8785_info = {
 	.pages = 1,
 	.format[PSC_VOLTAGE_IN] = direct,
@@ -114,6 +192,7 @@ static const struct i2c_device_id mpq8785_id[] = {
 	{ .name = "mpm3695-25", .driver_data = mpm3695_25 },
 	{ .name = "mpm82504", .driver_data = mpm82504 },
 	{ .name = "mpq8785", .driver_data = mpq8785 },
+	{ .name = "mpq8746", .driver_data = mpq8746 },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mpq8785_id);
@@ -123,6 +202,7 @@ static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
 	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
 	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
 	{ .compatible = "mps,mpq8785", .data = (void *)mpq8785 },
+	{ .compatible = "mps,mpq8746", .data = (void *)mpq8746 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, mpq8785_of_match);
@@ -155,8 +235,11 @@ static int mpq8785_probe(struct i2c_client *client)
 		info->read_word_data = mpm82504_read_word_data;
 		break;
 	case mpq8785:
+	case mpq8746:
 		info->identify = mpq8785_identify;
 		info->read_byte_data = mpq8785_read_byte_data;
+		info->read_word_data = mpq8785_read_word_data;
+		info->write_word_data = mpq8785_write_word_data;
 		break;
 	default:
 		return -ENODEV;
-- 
2.25.1

