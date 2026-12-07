Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632998;
	b=SP+kkYCdGOAtKkPN+JBhOdyf4U481ztHrVyzrZxKdbJ0Re+ZsVrPy6F7kuMpKD71t4s5
	 VGeJUD8nz1a/e6OoxeJa9Gq1Hi8G6o6bVGqqJDnVI3tQpyg6XpE9MGtngHnUTRJ3uU25a
	 wdARPusKpv0LSHSoQxkyIMx2uLh8jKP0j39NA10BQC+sDYRzFv4OHyENZaeKA/dnkda6b
	 VjKQ8ILPJveaNpLulBJBovub2L/g4nnTEZF+XWVk6DJfCH08aK9xyVccG6UjGlYONiZq/
	 pGFFIGoOvRe17MIemShiIiwRidlL0hcRhu0gaOyT0L0311p/c4oT94uzvsEVjgSLAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Qbm4CdaZLEjkBNUcqoubBjqGyUq7dht6nVBhbz0dBhw=;
	b=a+SWOhyUknfPGZakp068xDAOKBx/T59i/GYtHRgeXrLEY+CEvlnJ6n2pk7Sazx/1On08
	 t1a+g4NTwYwcxpK5jGNS8TK3QMy4y6EYr3q8yM3L5la7F2hFfAK53xWGYDaRhYzptJGjM
	 PSJig1Sq7G8vIrLG9Cjqb7Ruc0Rsh5G+tJUt9BKvrBUAyrDXEpGKZ+Q1JZBDfQvBzY+Kg
	 CfILXgzxgPLq39EHAg2mo0AY13vZXHKN8nCemRVymg960IHV6KCuAzQJFGTlR7D18TUEV
	 zqXYVk0mj1b8f/edrfhGxcZtw2J4mG3f77uqSMIlJjVA4c4ZZcUpRsLITRdqzWCIbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=l8EPCjYT;
	arc=none smtp.remote-ip=220.197.32.19
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FC3606A333;
	Mon,  7 Dec 2026 08:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FC3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=l8EPCjYT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Qb
	m4CdaZLEjkBNUcqoubBjqGyUq7dht6nVBhbz0dBhw=; b=l8EPCjYT3wGgh2wDtN
	ghF5ygZ0ErIZ9w/abcXJLl3n3KAczqGKDUfUZPMGuxbLaU+vqpokZX1mte/brGLg
	yH//BQozGVg7BqUKZvtdHMHQ1fL3zOxIlsu5M2j5/5ZRAY0OLxiDRs1MzZpYTzFN
	fzvc4S6K71cQQwgZ8zviz2s7I=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgD3D6BfcRZrn6YSBg--.38288S3;
	Mon, 07 Dec 2026 16:42:15 +0800 (CST)
From: wenswang@yeah.net
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux@roeck-us.net,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org
Cc: devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH 2/2] hwmon: add MPQ8746 driver
Date: Mon,  7 Dec 2026 16:42:02 +0800
Message-Id: <20261207084202.1430938-2-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207084202.1430938-1-wenswang@yeah.net>
References: <20261207084012.1430605-1-wenswang@yeah.net>
 <20261207084202.1430938-1-wenswang@yeah.net>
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
X-CM-TRANSID:Ms8vCgD3D6BfcRZrn6YSBg--.38288S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3ur4UZw1UCrWkAF18tFy8Grg_yoWDZr47pa
	yrZrW3Aw4UJr47Ww4vkFsrZF13Aw1xWwsFkFnFk3WrZF1UWrykZF17KF98ZF9rGrZ8Ga1a
	vw4FvayDuFs8tFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiIQfVemsWcWfX7AAA3Z

From: Wensheng Wang <wenswang@yeah.net>

Add support for MPS mpq8746 controller. This driver exposes
telemetry and limit value readings and writtings.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
 Documentation/hwmon/index.rst   |   1 +
 Documentation/hwmon/mpq8746.rst |  73 ++++++++++
 MAINTAINERS                     |   7 +
 drivers/hwmon/pmbus/Kconfig     |   9 ++
 drivers/hwmon/pmbus/Makefile    |   1 +
 drivers/hwmon/pmbus/mpq8746.c   | 247 ++++++++++++++++++++++++++++++++
 6 files changed, 338 insertions(+)
 create mode 100644 Documentation/hwmon/mpq8746.rst
 create mode 100644 drivers/hwmon/pmbus/mpq8746.c

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 199ca79621e9..9319daf01086 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -209,6 +209,7 @@ Hardware Monitoring Kernel Drivers
    mp9945
    mpq82d00
    mpq8646
+   mpq8746
    mpq8785
    nct6683
    nct6775
diff --git a/Documentation/hwmon/mpq8746.rst b/Documentation/hwmon/mpq8746.rst
new file mode 100644
index 000000000000..5963cb00ad1f
--- /dev/null
+++ b/Documentation/hwmon/mpq8746.rst
@@ -0,0 +1,73 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Kernel driver mpq8746
+======================
+
+Supported chips:
+
+  * MPS mpq8746
+
+    Prefix: 'mpq8746'
+
+Author:
+
+	Wensheng Wang <wenswang@yeah.net>
+
+Description
+-----------
+
+This driver implements support for Monolithic Power Systems, Inc. (MPS)
+MPQ8746 Step-Down Controller.
+
+Device compliant with:
+
+- PMBus rev 1.3 interface.
+
+The driver exports the following attributes via the 'sysfs' files
+for input voltage:
+
+**in1_input**
+
+**in1_label**
+
+**in1_max**
+
+**in1_max_alarm**
+
+**in1_crit**
+
+**in1_crit_alarm**
+
+The driver provides the following attributes for output voltage:
+
+**in2_input**
+
+**in2_label**
+
+**in2_alarm**
+
+The driver provides the following attributes for output current:
+
+**curr1_input**
+
+**curr1_label**
+
+**curr1_max**
+
+**curr1_max_alarm**
+
+**curr1_crit**
+
+**curr1_crit_alarm**
+
+The driver provides the following attributes for temperature:
+
+**temp1_input**
+
+**temp1_max**
+
+**temp1_max_alarm**
+
+**temp1_crit**
+
+**temp1_crit_alarm**
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d08850c45b96 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19019,6 +19019,13 @@ S:	Maintained
 F:	Documentation/hwmon/mpq8646.rst
 F:	drivers/hwmon/pmbus/mpq8646.c
 
+MPS MPQ8746 DRIVER
+M:	Wensheng Wang <wenswang@yeah.net>
+L:	linux-hwmon@vger.kernel.org
+S:	Maintained
+F:	Documentation/hwmon/mpq8746.rst
+F:	drivers/hwmon/pmbus/mpq8746.c
+
 MR800 AVERMEDIA USB FM RADIO DRIVER
 M:	Alexey Klimov <alexey.klimov@linaro.org>
 L:	linux-media@vger.kernel.org
diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index 6a4a1ab257de..804794e9c0c1 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -639,6 +639,15 @@ config SENSORS_MPQ82D00
 	  This driver can also be built as a module. If so, the module will
 	  be called mpq82d00.
 
+config SENSORS_MPQ8746
+	tristate "MPS MPQ8746"
+	help
+	  If you say yes here you get hardware monitoring functionality support
+	  for power management IC MPS MPQ8746.
+
+	  This driver can also be built as a module. If so, the module will
+	  be called mpq8746.
+
 config SENSORS_MPQ8785
 	tristate "MPS MPQ8785"
 	help
diff --git a/drivers/hwmon/pmbus/Makefile b/drivers/hwmon/pmbus/Makefile
index b67ec382328e..68057de10130 100644
--- a/drivers/hwmon/pmbus/Makefile
+++ b/drivers/hwmon/pmbus/Makefile
@@ -61,6 +61,7 @@ obj-$(CONFIG_SENSORS_MP9941)	+= mp9941.o
 obj-$(CONFIG_SENSORS_MP9945)	+= mp9945.o
 obj-$(CONFIG_SENSORS_MPQ7932)	+= mpq7932.o
 obj-$(CONFIG_SENSORS_MPQ82D00)	+= mpq82d00.o
+obj-$(CONFIG_SENSORS_MPQ8746)	+= mpq8746.o
 obj-$(CONFIG_SENSORS_MPQ8785)	+= mpq8785.o
 obj-$(CONFIG_SENSORS_MPQ8646)	+= mpq8646.o
 obj-$(CONFIG_SENSORS_PLI1209BC)	+= pli1209bc.o
diff --git a/drivers/hwmon/pmbus/mpq8746.c b/drivers/hwmon/pmbus/mpq8746.c
new file mode 100644
index 000000000000..e16b8cb0a174
--- /dev/null
+++ b/drivers/hwmon/pmbus/mpq8746.c
@@ -0,0 +1,247 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Hardware monitoring driver for MPS Synchronous Step-Down Converter(MPQ8746)
+ */
+
+#include <linux/bitfield.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include "pmbus.h"
+
+#define MPQ8746_VOUT_DIV	64
+#define MPQ8746_VIN_OV_UINT	8
+#define MPQ8746_IOUT_OC_UINT	16
+
+#define MPQ8746_PAGE_NUM	1
+
+#define MPQ8746_RAIL1_FUNC	(PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT | \
+							PMBUS_HAVE_IOUT | PMBUS_HAVE_TEMP | \
+							PMBUS_HAVE_STATUS_VOUT | \
+							PMBUS_HAVE_STATUS_IOUT | \
+							PMBUS_HAVE_STATUS_TEMP | \
+							PMBUS_HAVE_STATUS_INPUT)
+
+struct mpq8746_data {
+	struct pmbus_driver_info info;
+	int vout_scale;
+};
+
+#define to_mpq8746_data(x) container_of(x, struct mpq8746_data, info)
+
+static int mpq8746_read_byte_data(struct i2c_client *client, int page, int reg)
+{
+	int ret;
+
+	switch (reg) {
+	case PMBUS_VOUT_MODE:
+		/*
+		 * The MPQ8746 does not follow standard PMBus protocol completely,
+		 * and the calculation of vout in this driver is based on direct
+		 * format. As a result, the format of vout is enforced to direct.
+		 */
+		ret = PB_VOUT_MODE_DIRECT;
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
+static int mpq8746_read_word_data(struct i2c_client *client, int page,
+				  int phase, int reg)
+{
+	const struct pmbus_driver_info *info = pmbus_get_driver_info(client);
+	struct mpq8746_data *data = to_mpq8746_data(info);
+	int ret;
+
+	switch (reg) {
+	case PMBUS_STATUS_WORD:
+	case PMBUS_READ_VIN:
+	case PMBUS_READ_IOUT:
+	case PMBUS_READ_TEMPERATURE_1:
+	case PMBUS_OT_FAULT_LIMIT:
+	case PMBUS_OT_WARN_LIMIT:
+		/*
+		 * These registers are not explicitly handled by the driver,
+		 * as a result, return -ENODATA directly.
+		 */
+		ret = -ENODATA;
+		break;
+	case PMBUS_READ_VOUT:
+		ret = pmbus_read_word_data(client, page, phase, reg);
+		if (ret < 0)
+			return ret;
+
+		ret = DIV_ROUND_CLOSEST(ret * data->vout_scale, MPQ8746_VOUT_DIV);
+		break;
+	case PMBUS_VIN_OV_FAULT_LIMIT:
+	case PMBUS_VIN_OV_WARN_LIMIT:
+		ret = pmbus_read_word_data(client, page, phase, reg);
+		if (ret < 0)
+			return ret;
+
+		ret = ret * MPQ8746_VIN_OV_UINT;
+		break;
+	case PMBUS_IOUT_OC_FAULT_LIMIT:
+	case PMBUS_IOUT_OC_WARN_LIMIT:
+		ret = pmbus_read_word_data(client, page, phase, reg);
+		if (ret < 0)
+			return ret;
+
+		ret = ret * MPQ8746_IOUT_OC_UINT;
+		break;
+	default:
+		/*
+		 * The MPQ8746 do not support other telemetry and limit
+		 * value reading, so, return -EINVAL directly.
+		 */
+		ret = -EINVAL;
+		break;
+	}
+
+	return ret;
+}
+
+static int mpq8746_write_word_data(struct i2c_client *client, int page, int reg,
+				   u16 word)
+{
+	int ret;
+
+	switch (reg) {
+	case PMBUS_OT_FAULT_LIMIT:
+	case PMBUS_OT_WARN_LIMIT:
+		/*
+		 * These registers are not explicitly handled by the driver,
+		 * as a result, return -ENODATA directly.
+		 */
+		ret = -ENODATA;
+		break;
+	case PMBUS_VIN_OV_FAULT_LIMIT:
+	case PMBUS_VIN_OV_WARN_LIMIT:
+		ret = pmbus_write_word_data(client, page, reg,
+					    DIV_ROUND_CLOSEST(word,
+							      MPQ8746_VIN_OV_UINT));
+		break;
+	case PMBUS_IOUT_OC_FAULT_LIMIT:
+	case PMBUS_IOUT_OC_WARN_LIMIT:
+		ret = pmbus_write_word_data(client, page, reg,
+					    DIV_ROUND_CLOSEST(word,
+							      MPQ8746_IOUT_OC_UINT));
+		break;
+	default:
+		/*
+		 * The MPQ8746 do not support other limit value configuration,
+		 * so, return -EINVAL directly.
+		 */
+		ret = -EINVAL;
+		break;
+	}
+
+	return ret;
+}
+
+static int mpq8746_identify(struct i2c_client *client, struct pmbus_driver_info *info)
+{
+	struct mpq8746_data *data = to_mpq8746_data(info);
+	int ret;
+
+	ret = i2c_smbus_write_byte_data(client, PMBUS_PAGE, 0);
+	if (ret < 0)
+		return ret;
+
+	ret = i2c_smbus_read_byte_data(client, PMBUS_VOUT_MODE);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * The MPQ8746 supports three vout mode. If PMBUS_VOUT_MODE
+	 * bit[6:5] is 0, the vout scale is 1.953125mV/LSB. If bit[6:5]
+	 * is not 0, the vout scale is 1.5625mV/LSB
+	 */
+	if (FIELD_GET(GENMASK(6, 5), ret))
+		data->vout_scale = 100;
+	else
+		data->vout_scale = 125;
+
+	return 0;
+}
+
+static struct pmbus_driver_info mpq8746_info = {
+	.pages = MPQ8746_PAGE_NUM,
+	.format[PSC_VOLTAGE_IN] = direct,
+	.format[PSC_CURRENT_OUT] = direct,
+	.format[PSC_TEMPERATURE] = direct,
+	.format[PSC_VOLTAGE_OUT] = direct,
+
+	.m[PSC_VOLTAGE_IN] = 40,
+	.R[PSC_VOLTAGE_IN] = 0,
+	.b[PSC_VOLTAGE_IN] = 0,
+
+	.m[PSC_CURRENT_OUT] = 16,
+	.R[PSC_CURRENT_OUT] = 0,
+	.b[PSC_CURRENT_OUT] = 0,
+
+	.m[PSC_TEMPERATURE] = 1,
+	.R[PSC_TEMPERATURE] = 0,
+	.b[PSC_TEMPERATURE] = 0,
+
+	.m[PSC_VOLTAGE_OUT] = 1,
+	.R[PSC_VOLTAGE_OUT] = 3,
+	.b[PSC_VOLTAGE_OUT] = 0,
+
+	.func[0] = MPQ8746_RAIL1_FUNC,
+	.read_word_data = mpq8746_read_word_data,
+	.read_byte_data = mpq8746_read_byte_data,
+	.write_word_data = mpq8746_write_word_data,
+	.identify = mpq8746_identify,
+};
+
+static int mpq8746_probe(struct i2c_client *client)
+{
+	struct mpq8746_data *data;
+
+	data = devm_kzalloc_obj(&client->dev, *data);
+	if (!data)
+		return -ENOMEM;
+
+	memcpy(&data->info, &mpq8746_info, sizeof(mpq8746_info));
+
+	return pmbus_do_probe(client, &data->info);
+}
+
+static const struct i2c_device_id mpq8746_id[] = {
+	{.name = "mpq8746"},
+	{}
+};
+MODULE_DEVICE_TABLE(i2c, mpq8746_id);
+
+static const struct of_device_id __maybe_unused mpq8746_of_match[] = {
+	{.compatible = "mps,mpq8746"},
+	{}
+};
+MODULE_DEVICE_TABLE(of, mpq8746_of_match);
+
+static struct i2c_driver mpq8746_driver = {
+	.driver = {
+		.name = "mpq8746",
+		.of_match_table = mpq8746_of_match,
+	},
+	.probe = mpq8746_probe,
+	.id_table = mpq8746_id,
+};
+
+module_i2c_driver(mpq8746_driver);
+
+MODULE_AUTHOR("Wensheng Wang <wenswang@yeah.net");
+MODULE_DESCRIPTION("PMBus driver for MPS MPQ8746 device");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("PMBUS");
-- 
2.25.1

