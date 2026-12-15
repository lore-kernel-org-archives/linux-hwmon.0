Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304440;
	b=Wp1WabHyMeFSAg+GXO4PW3tgglE8cMgUx6Q78SXKpmLB7b1ppIRsqgkKvyqyoco+XYQT
	 Y5+LGG8HpL4jNCApvzHwP7y+hOjYSTopPJ6honuJWl/4kdMnLRWo6FMcLpB16ZUHh6faM
	 ru4EY8O0Uix/d4Dk5AIa127HrcAo37K74rXTWLcrbL0/ZbKv0kiaVTqMsU6Qsw6e7aRKl
	 qfQX8/rkbj6oBXZHBgFx4YwPFVYjZkMeXzKRQjE5g815TKMvgYh+XOIPvBIVKn+x/QAJJ
	 PtnYs3fApxyloHoR3BJf0ZZwV1GryJLDeBvFkgJ0I5O69D4uK5rcT267AXAb8ryeOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304440;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=ARNjfqzV2KUtoCyGRqR84uZg9wUM3EuqZJ2ScrXFfR4=;
	b=257i0PsbtnotjqgKGdXnZV5lDvr1DK48nBRSOLp71Kw+hznoSlRZ8qTHwIfuZjyuIZD9
	 V1/j59NNMSydLeM5nSpVdxW4g2k29ikoaSt0TjrVkSZFP3ZFabz/9zh/lJWtDtCUlskoH
	 9F4BAF9DcdulBmfxrZ/EPtCUYlk+SngTmMjbczN5nPTOuPWQb/T1DGR+2LWNEtSfEVeCT
	 y5kscJ0t+XJNjIbXVe9+BW8XinrAiwpwEqgbny3fCG6O93WbpuSpl1Vs9dsw5Y6PvTr4p
	 Qq5og8UZOCfEUGd9aApXPYqQ7vuy0gKxuRuGcXwiHwqHQ3EsNnnz6tbGXcy18Y8TUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=pvRJxJS3;
	arc=none smtp.remote-ip=220.197.32.18
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EFE606A31F;
	Tue, 15 Dec 2026 03:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=pvRJxJS3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=AR
	NjfqzV2KUtoCyGRqR84uZg9wUM3EuqZJ2ScrXFfR4=; b=pvRJxJS30QqxS03pqM
	moTly9468cBqegKE+y2iQmw+sEGsvua2/Irdi/kfYqwMN0Stqnh8Jlk0VMullCl2
	oQrC93GD9VKV5x9OE43gevn/eBFhweOqyTC/MAplHam8NJ+9gw0WX8LA7cypD0H9
	+8+o38AaIoapBfxLTMkLNxvO4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgC3viw6sCBr28_RCA--.42106S3;
	Tue, 15 Dec 2026 11:13:02 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	vjardin@free.fr,
	u.kleine-koenig@baylibre.com,
	carl.lee@amd.com,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v3 2/3] hwmon: (pmbus/mpq8785) Fix MPQ8785 telemetry and fault limit issue
Date: Tue, 15 Dec 2026 11:12:53 +0800
Message-Id: <20261215031254.1532369-2-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215031254.1532369-1-wenswang@yeah.net>
References: <20261215031056.1532069-1-wenswang@yeah.net>
 <20261215031254.1532369-1-wenswang@yeah.net>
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
X-CM-TRANSID:Mc8vCgC3viw6sCBr28_RCA--.42106S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr18ZFWkXFWkurW8GF18Grg_yoWrXr4fp3
	yfCrs8tr17tr17C39IkFs3Z3W5Zw1xJwsrtrZF93Wkua47CryrZa42gF9xZF13GryYyw1r
	uw47Xa1DuFnIyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiIh8ewmsgsD8n1QAA3X

From: Wensheng Wang <wenswang@yeah.net>

The mpq8785 vin_ov/iout_oc resolution is different from vin/iout
telemetry, vin_ov/iout_oc need to be handled separately. And for
registers not supported by the MPQ8785, the driver should return
 -EINVAL directly.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
v2 -> v3:
	Fix mpq8785 telemetry and fault limit issue

 drivers/hwmon/pmbus/mpq8785.c | 100 ++++++++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index bbde55028290..fd7fe89d058e 100644
--- a/drivers/hwmon/pmbus/mpq8785.c
+++ b/drivers/hwmon/pmbus/mpq8785.c
@@ -12,6 +12,9 @@
 
 #define MPM82504_READ_TEMPERATURE_1_SIGN_POS	9
 
+#define MPQ8785_VIN_OV_UNIT	8
+#define MPQ8785_IOUT_OC_UNIT	16
+
 enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
 
 static u16 voltage_scale_loop_max_val[] = {
@@ -88,6 +91,101 @@ static int mpm82504_read_word_data(struct i2c_client *client, int page,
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
+	case PMBUS_STATUS_WORD:
+	case PMBUS_READ_VIN:
+	case PMBUS_READ_IOUT:
+	case PMBUS_READ_VOUT:
+	case PMBUS_READ_TEMPERATURE_1:
+	case PMBUS_OT_FAULT_LIMIT:
+	case PMBUS_OT_WARN_LIMIT:
+		/*
+		 * These registers are not explicitly handled by the driver,
+		 * as a result, return -ENODATA directly.
+		 */
+		ret = -ENODATA;
+		break;
+	default:
+		/*
+		 * The MPQ8785 do not support other telemetry and limit
+		 * value reading, so, return -EINVAL directly.
+		 */
+		ret = -EINVAL;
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
+	case PMBUS_OT_FAULT_LIMIT:
+	case PMBUS_OT_WARN_LIMIT:
+		/*
+		 * These registers are not explicitly handled by the driver,
+		 * as a result, return -ENODATA directly.
+		 */
+		ret = -ENODATA;
+		break;
+	default:
+		/*
+		 * The MPQ8785 do not support other limit value configuration,
+		 * so, return -EINVAL directly.
+		 */
+		ret = -EINVAL;
+		break;
+	}
+
+	return ret;
+}
+
 static struct pmbus_driver_info mpq8785_info = {
 	.pages = 1,
 	.format[PSC_VOLTAGE_IN] = direct,
@@ -157,6 +255,8 @@ static int mpq8785_probe(struct i2c_client *client)
 	case mpq8785:
 		info->identify = mpq8785_identify;
 		info->read_byte_data = mpq8785_read_byte_data;
+		info->read_word_data = mpq8785_read_word_data;
+		info->write_word_data = mpq8785_write_word_data;
 		break;
 	default:
 		return -ENODEV;
-- 
2.25.1

