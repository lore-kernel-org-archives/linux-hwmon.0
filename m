Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082875;
	b=1CH11xm994Aj4A2mdT0GcleYZPEPjvhvWhVofmBNKzT6KQsyyahsS1+E6JNaReL4KCPd
	 kIqcKauXdiWkbpLfRjGoGg3ArY6vWCU7a3Z7Ka32YM4nZwY4PVKFZ/k6/ngNG0RWlt7Rh
	 nPBfbwppdsf1YXKxmJhq2KC0xnQEHX2OOzkAYVWZ6GnK3AIOzGgoJS7jVrH994hKh91rP
	 5u9vNGns6ritoXyx0wWoJ8Eught0JG2RInd5ROr541PHXyDpmDv1d87q6MoQJpEY8KRRI
	 4VUQp2WqSfGVz5n1m1/xlYLFQ+rqA9/AVuyXWdZ7jXu63mYvkfhdEp72aFbZA48iZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082875;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=0rWXpx7AqEoV0aEeVHXItCftOddcCLO7U4CH/xho2CQ=;
	b=ie5VYZoTrnrD9pCOCEhvxYERYRr1DWbRfYRosWSxT3grkXs/bFNl5ohE4TzOgDi1jrIr
	 B+DeI6jsfGaUxfg6dS0ccgaSrUz3r4IDP2ccS0yBePFZt6Fu5dMAIIHcRJQB8B6goh+zU
	 s7Z3uhJe24s1sACGN35zAyHM8d4H3+gD3YhQ0IYrwAI1/bQMRKA9zV/NUJgW++JRO4bCQ
	 t7cxSybe9t6ewvCMtWmof3OGAsGws5spPfYHWf9NjAnBC2sq02AA2HKArBgGkP0QvrPvz
	 7CrL6Nhj5UADiR2gTUpR2xTuKgAUiYzpVBearumRmsUNP3exKHevp9O3xwqOp/qwJoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b="STf6/QQ8";
	arc=none smtp.remote-ip=220.197.32.19
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2830606A31F;
	Thu, 24 Dec 2026 03:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2830606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=STf6/QQ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0r
	WXpx7AqEoV0aEeVHXItCftOddcCLO7U4CH/xho2CQ=; b=STf6/QQ8wtiYVNWCFL
	k3SDLf1OgTbR+Biy5fgIlZbaFo8xhSV+fQ1/NDLC3bOstw6/W/2Ccat/d5fB3WvZ
	tdwGf6N4T5QbTKerX13pTSXthgQyagZ+zRui09ddzVFUZg/0ktm4OLL8PxbydysO
	L5syYHcplp9HTErZIuzybqdAM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgD3X9X9kCxru3Y1Bw--.28440S3;
	Thu, 24 Dec 2026 11:26:56 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v4 2/3] hwmon: (pmbus/mpq8785) Fix MPQ8785 telemetry and fault limit issue
Date: Thu, 24 Dec 2026 11:26:50 +0800
Message-Id: <20261224032651.1906296-2-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224032651.1906296-1-wenswang@yeah.net>
References: <20261224032542.1906112-1-wenswang@yeah.net>
 <20261224032651.1906296-1-wenswang@yeah.net>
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
X-CM-TRANSID:Ms8vCgD3X9X9kCxru3Y1Bw--.28440S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr18ZFW8CF1rWw1kCry8Krg_yoWruFy7p3
	yrCrW3tr17tF17W39FkFs3ZFn8Zw1xJwsFyFZFk3Wru3W7CryrZFy2gF9IvF17GryYka1r
	Ww47ZayDuF1ayrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiNQFK7msskQFMkwAA3Y

From: Wensheng Wang <wenswang@yeah.net>

The mpq8785 vin_ov/iout_oc resolution is different from
vin/iout telemetry, vin_ov/iout_oc need to be handled
separately. And for registers not supported by the MPQ8785,
the driver should return-EINVAL directly.

Fixes: f20b4a931130 ("hwmon: Add driver for MPS MPQ8785 Synchronous Step-Down Converter")
Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
v3 -> v4:
    1. Remove useless sysfs in mpq8785.rst
    2. Fix data overflow issue when writing a negtive limit value

v2 -> v3:
	Fix mpq8785 telemetry and fault limit issue

 Documentation/hwmon/mpq8785.rst |   4 --
 drivers/hwmon/pmbus/mpq8785.c   | 101 ++++++++++++++++++++++++++++++++
 2 files changed, 101 insertions(+), 4 deletions(-)

diff --git a/Documentation/hwmon/mpq8785.rst b/Documentation/hwmon/mpq8785.rst
index 198d5dfd7c30..bd522f262b4a 100644
--- a/Documentation/hwmon/mpq8785.rst
+++ b/Documentation/hwmon/mpq8785.rst
@@ -66,10 +66,6 @@ for input voltage:
 
 **in1_max_alarm**
 
-**in1_min**
-
-**in1_min_alarm**
-
 **in1_crit**
 
 **in1_crit_alarm**
diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index bbde55028290..002df320a371 100644
--- a/drivers/hwmon/pmbus/mpq8785.c
+++ b/drivers/hwmon/pmbus/mpq8785.c
@@ -12,6 +12,9 @@
 
 #define MPM82504_READ_TEMPERATURE_1_SIGN_POS	9
 
+#define MPQ8785_VIN_OV_UNIT	8
+#define MPQ8785_IOUT_OC_UNIT	16
+
 enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
 
 static u16 voltage_scale_loop_max_val[] = {
@@ -88,6 +91,102 @@ static int mpm82504_read_word_data(struct i2c_client *client, int page,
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
+					    clamp_val(DIV_ROUND_CLOSEST((s16)word,
+									MPQ8785_VIN_OV_UNIT),
+									0, 0x7F));
+		break;
+	case PMBUS_IOUT_OC_FAULT_LIMIT:
+	case PMBUS_IOUT_OC_WARN_LIMIT:
+		ret = pmbus_write_word_data(client, page, reg,
+					    clamp_val(DIV_ROUND_CLOSEST((s16)word,
+									MPQ8785_IOUT_OC_UNIT),
+									0, 0x3FF));
+		break;
+	case PMBUS_SMBALERT_MASK:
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
@@ -157,6 +256,8 @@ static int mpq8785_probe(struct i2c_client *client)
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

