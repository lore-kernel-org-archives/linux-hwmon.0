Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184638;
	b=gvgtVgmgKJKp41JQmnWoSKUcyITJb4lCTRDYNRH5wxXZAmPDUkDWa/I814idwZHTJNLK
	 w2mCt/cnuitetKdCo2RcBaVSO5GzxtP6Zyvb7Pm8Jh9BgLXL7cSzeWsgFkwk9YyGUkyPg
	 2cbBFszB3KjJPQBjR0ESo4wS5y6PAJL0Rp6No41GNxfjttcwOtUw97BhwhihKgJU8xHq7
	 oXxr8cCK5esnkOEVg3qJQIyXfWcYLiK3PLbKJKPFRi90zw6v0cFIDyUL6ARPPqqqOcffA
	 dn1vhLUC4RcQyfl9BEfdYQJQqVtzp+IjKTmu2ml/OHkSEZsreJj6+BmVZMyrEAJY3+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184638;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=ZjC7tJ5S1q4uFk/rbd03mIrD+Hm+7ljlJ2Um49E2HBg=;
	b=5hY8UkturkaiAHQx5zMbz2Gr6xQYH1Q46QDVLMHK6kO9NsGIJncXuf/8ByAPaBtMoVW6
	 u6OIxOFTdBo/XivH+d+sdtlyUUjpOMrGjuK+n+VYMHAINHpUyG3w3IEMFSvI8YcOANJHg
	 10rOpGtB+zRTeq/donXCXpBwZGkBOFm7OHgJuxDOybzi/KCc6RDwpSLpqpT4SM9H+1DNp
	 +EhiHBvfROJamVR2C/8OvVgcqxSiNhBW0oQnc7+KWDoeVLAB4evJTvLyXrPhCabm0QxmT
	 katF9e3VXfurhWgUVUD0XDvx+30Ez3eX5JWm3VeI0z/IUkFeA6LVK/7BprcQJI8IIaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=DnZCJR0H;
	arc=none smtp.remote-ip=220.197.32.18
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BA5606A31A;
	Fri, 25 Dec 2026 07:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=DnZCJR0H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Zj
	C7tJ5S1q4uFk/rbd03mIrD+Hm+7ljlJ2Um49E2HBg=; b=DnZCJR0H+WM5EVjMOL
	ADNI/pvSr7XMCZN03mk0mno+BuDuvv/4OWIt6x2bBq1qaCs6lB42tAul9aOkCZDR
	JzvED/IStfUcBLs8ovSIZds3e+Y/CueLEFebobOA7wiJ4cV/JAPBD7snoEk5crKK
	AmpGbmtzS/jM//wnDl0FzJsYM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgCHxUeBHi5rOatwCQ--.52898S3;
	Fri, 25 Dec 2026 15:43:03 +0800 (CST)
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
Subject: [PATCH v5 2/3] hwmon: (pmbus/mpq8785) Fix MPQ8785 telemetry and fault limit issue
Date: Fri, 25 Dec 2026 15:42:49 +0800
Message-Id: <20261225074250.1915662-2-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074250.1915662-1-wenswang@yeah.net>
References: <20261225074131.1915454-1-wenswang@yeah.net>
 <20261225074250.1915662-1-wenswang@yeah.net>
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
X-CM-TRANSID:Mc8vCgCHxUeBHi5rOatwCQ--.52898S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr18ZFW8CF1rWw1kCry8Krg_yoWruFy7p3
	yrCrW3tr17tF17W39FkFs3ZFn8Zw1xJwsFyFZFk3Wru3W7CryrZFy2gF9IvF17GryYka1r
	Ww47ZayDuF1ayrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiOAcPs2suHoeshAAA33

From: Wensheng Wang <wenswang@yeah.net>

The mpq8785 vin_ov/iout_oc resolution is different from
vin/iout telemetry, vin_ov/iout_oc need to be handled
separately. And for registers not supported by the
MPQ8785, the driver should return -EINVAL directly.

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

