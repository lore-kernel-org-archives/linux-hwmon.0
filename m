Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.130.44.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192061;
	b=KIfQonjRDX39N7zIgtcOzvre7yyg4RzVWpiIXqSE5l1JudaqKgFmpvmPkMF5ibAxBS98
	 a7kLIQMCc6wux4nQuOO9J1Ra7rGYFwhGLW1clwY3yVSyqu1mgi/46f+Ap42Ucow9rNxn0
	 2/T2OS905DdzpHSgk0dvt8+CD2J3Xv06BCdAUFVwO+UjUJ1Tid0E0ypeGfnpf6C5FkKC0
	 Wyg1t/VXn2++0/tM5lW3VxJe5WMG/2pRnRGndq4cfGeYYWuRXHvOUyPGLjoRpmYWNJLPu
	 jt93/pVW46AMxz5N5sdGi8sQe4QvO/dQkLJEACFW6JjxStbDLAmqJLWUKNuhG9HiOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192061;
	h=DMARC-Filter:X-MailGates:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=0sbYoKsvQYgXne4jjRVJpuOtQbm7oekHnuBmHO4Hbqk=;
	b=VS1xpbvONLKCcK7n7kK7fSF6HVV1fNYh/OleARB6hFSm4Hs9rXJ7bLiI4bm4THp2Nqop
	 T+Pi2QFyst+mzzO7ynyEb9K79Xh2iKiKqZ0OFoDcqMqCOh3boiSIQBzEzNOXKSm6vuwvV
	 YqNAEHGyQNWLWZyrWD64gWt2Tb8Xcw4iUB5GDFejxGXQKXZXsvFHu21dzWb6GfkLjaQaF
	 o3MnU+Bn38QCuCoM0LIrFa/hkZrk3B17IJqG7bSAK/AxQjRZzAMTBLTej8DwN9H53JHom
	 yCeindBx75qPDIcZ42+VGNcm/2w5KKfeat5LVPpUfAXsmQvkvvYZ+EvxpKhc/agd+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=richtek.com;
	spf=pass smtp.mailfrom=richtek.com;
	dkim=pass header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=tefGUllA;
	arc=none smtp.remote-ip=220.130.44.152
Received: from mg.richtek.com (mg.richtek.com [220.130.44.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF40606A33C;
	Wed,  2 Dec 2026 06:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF40606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=richtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=richtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=tefGUllA
X-MailGates: (SIP:2,PASS,NONE)(compute_score:DELIVER,40,3)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=richtek.com;
	s=richtek; t=1796192057;
	bh=0sbYoKsvQYgXne4jjRVJpuOtQbm7oekHnuBmHO4Hbqk=; l=9511;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=tefGUllAELYEcapEBiu4l4zlPiY9BEPTREPCdUckJ+HxH471qK46WMYavda9vj8CI
	 I26h385/M10JWvHHLb9K+FmymWRhD++2UVhkCq1UeaRruHRHdkdsbpR7UMPYP29Yky
	 App32gUbibCbEkz/1mj1adFRZTxTZbPa7C8+djlTSMo3G4PvKqZUsmxqFb30WwbgEt
	 SRpVGo7FxgVjbRjlLIrChxvzs4alhYaO6Yuf3ffU4bViuGnxC10EY5meUp9AR6P5p8
	 VFPjApSCnlRstu251hBopMke28GPy7lkALAEcmlfEng+ErOTj6B7ZuzdCtnpQNloKQ
	 MUMuYTWR4OITg==
Received: from 192.168.10.47
	by mg.richtek.com with MailGates ESMTPS Server V6.0(2325296:0:AUTH_RELAY)
	(envelope-from <cy_huang@richtek.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256); Wed, 02 Dec 2026 14:13:11 +0800 (CST)
Received: from ex4.rt.l (192.168.10.40) by ex6.rt.l (192.168.10.47) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.53; Wed, 2 Dec
 2026 14:13:11 +0800
Received: from ex5.rt.l (192.168.10.46) by ex4.rt.l (192.168.10.40) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.26; Wed, 2 Dec
 2026 14:13:11 +0800
Received: from git-send.richtek.com (192.168.10.154) by ex5.rt.l
 (192.168.10.45) with Microsoft SMTP Server id 15.2.2562.53 via Frontend
 Transport; Wed, 2 Dec 2026 14:13:11 +0800
From: <cy_huang@richtek.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
CC: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, Alexis Czezar Torreno
	<alexisczezar.torreno@analog.com>, Sanman Pradhan <psanman@juniper.net>,
	Ashish Yadav <ashish.yadav@infineon.com>, Matti Vaittinen
	<mazziesaccount@gmail.com>, Colin Huang <u8813345@gmail.com>, Vincent Jardin
	<vjardin@free.fr>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>, Ziming Zhu
	<ziming.zhu@silergycorp.com>, Carlos Jones Jr <carlosjr.jones@analog.com>,
	Wensheng Wang <wenswang@yeah.net>, Charles Hsu <hsu.yungteng@gmail.com>,
	Brian Chiang <chiang.brian@inventec.com>, ChiYuan Huang
	<cy_huang@richtek.com>, <oliver_tai@richtek.com>, <lucas_tsai@richtek.com>,
	<linux-hwmon@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 2/2] hwmon: (pmbus/rtq2886b) Add driver for Richtek RTQ2886B
Date: Wed, 2 Dec 2026 14:13:06 +0800
Message-ID: <54aeb8c233f43c695394f38327c07dd8af462932.1796191596.git.cy_huang@richtek.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <cover.1796191594.git.cy_huang@richtek.com>
References: <cover.1796191594.git.cy_huang@richtek.com>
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
Content-Type: text/plain

From: ChiYuan Huang <cy_huang@richtek.com>

Add a PMBus driver for the Richtek RTQ2886B single-output
synchronous buck regulator.

The RTQ2880B and RTQ2882B are register-compatible derivatives of
the RTQ2886B and are supported by the same driver.

Signed-off-by: ChiYuan Huang <cy_huang@richtek.com>

---
v3
- Add comment lines to explain VOUT_MAX/VOUT_MIN
- Check I2C adapter capability for PEC
- Add comment lines to explian why need PEC

v2
- Document the rtq2886 variant
- Move the default config into probe
- Remove weak MFR_ID identification
- Directly pass the rtq2886_info into pmbus_do_probe
- Add named initializaion for i2c_device_id
---
 Documentation/hwmon/index.rst    |   1 +
 Documentation/hwmon/rtq2886b.rst |  58 +++++++++++++++
 MAINTAINERS                      |   8 +++
 drivers/hwmon/pmbus/Kconfig      |  19 +++++
 drivers/hwmon/pmbus/Makefile     |   1 +
 drivers/hwmon/pmbus/rtq2886b.c   | 118 +++++++++++++++++++++++++++++++
 6 files changed, 205 insertions(+)
 create mode 100644 Documentation/hwmon/rtq2886b.rst
 create mode 100644 drivers/hwmon/pmbus/rtq2886b.c

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 199ca79621e9..ca8f30a48695 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -240,6 +240,7 @@ Hardware Monitoring Kernel Drivers
    q54sj108a2
    qnap-mcu-hwmon
    raspberrypi-hwmon
+   rtq2886b
    sbrmi
    sbtsi_temp
    sch5627
diff --git a/Documentation/hwmon/rtq2886b.rst b/Documentation/hwmon/rtq2886b.rst
new file mode 100644
index 000000000000..061199e0ce08
--- /dev/null
+++ b/Documentation/hwmon/rtq2886b.rst
@@ -0,0 +1,58 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+====================================
+Kernel driver rtq2886b
+====================================
+
+Supported chips:
+  * Richtek RTQ2886B
+  * Richtek RTQ2882B
+  * Richtek RTQ2880B
+
+Only the B variants are supported by this driver. The corresponding
+RTQ2886A, RTQ2882A, and RTQ2880A devices support analog control only
+and do not provide a PMBus interface.
+
+    Prefix: 'rtq2886b'
+
+    Addresses scanned: -
+
+Author: ChiYuan Huang <cy_huang@richtek.com>
+
+Description
+-----------
+
+The RTQ2886B is a single-output synchronous buck regulator with a PMBus
+interface. It exposes voltage, current, power, and temperature telemetry through
+the standard PMBus hwmon interface.
+
+The primary difference among the devices in this series is their maximum load
+current capability. The RTQ2880B, RTQ2882B, and RTQ2886B support maximum load
+currents of 20 A, 16 A, and 8 A, respectively.
+
+Sysfs entries
+-------------
+
+======================= =======================================================
+curr1_crit		Critical output current limit
+curr1_crit_alarm	Output current critical alarm
+curr1_input		Measured output current
+curr1_label		"iout1"
+
+in1_alarm		Input voltage alarm
+in1_input		Measured input voltage
+in1_label		"vin"
+
+in2_alarm		Output voltage alarm
+in2_input		Measured output voltage
+in2_label		"vout1"
+in2_rated_max           Maximum rated output voltage
+in2_rated_min           Minimum rated output voltage
+
+power1_input		Measured output power
+power1_label		"pout1"
+
+temp1_alarm             Temperature alarm
+temp1_input		Measured chip temperature
+======================= =======================================================
+
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..0bc9ee8c2b9d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24074,6 +24074,14 @@ F:	include/linux/rhashtable.h
 F:	lib/rhashtable.c
 F:	lib/test_rhashtable.c
 
+RICHTEK RTQ2886B HARDWARE MONITOR DRIVER
+M:	ChiYuan Huang <cy_huang@richtek.com>
+L:	linux-hwmon@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
+F:	Documentation/hwmon/rtq2886b.rst
+F:	drivers/hwmon/pmbus/rtq2886b.c
+
 RICOH R5C592 MEMORYSTICK DRIVER
 M:	Maxim Levitsky <maximlevitsky@gmail.com>
 S:	Maintained
diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index fd6641316454..876e389a7ec9 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -728,6 +728,25 @@ config SENSORS_Q54SJ108A2
 	  This driver can also be built as a module. If so, the module will
 	  be called q54sj108a2.
 
+config SENSORS_RTQ2886B
+	tristate "Richtek RTQ2886B"
+	help
+	  If you say yes here, you get hardware monitoring support for the
+	  Richtek RTQ2886B and compatible PMBus regulators.
+
+	  This driver can also be built as a module. If so, the module will
+	  be called rtq2886b.
+
+config SENSORS_RTQ2886B_REGULATOR
+	bool "Regulator support for Richtek RTQ2886B and compatible devices"
+	depends on SENSORS_RTQ2886B && REGULATOR
+	help
+	  If you say yes here, the driver registers a regulator device for
+	  the Richtek RTQ2886B through the PMBus regulator framework.
+
+	  This allows the regulator output to be controlled through the
+	  regulator subsystem.
+
 config SENSORS_STEF48H28
 	tristate "ST STEF48H28"
 	help
diff --git a/drivers/hwmon/pmbus/Makefile b/drivers/hwmon/pmbus/Makefile
index b67ec382328e..88fbde32f212 100644
--- a/drivers/hwmon/pmbus/Makefile
+++ b/drivers/hwmon/pmbus/Makefile
@@ -67,6 +67,7 @@ obj-$(CONFIG_SENSORS_PLI1209BC)	+= pli1209bc.o
 obj-$(CONFIG_SENSORS_PM6764TR)	+= pm6764tr.o
 obj-$(CONFIG_SENSORS_PXE1610)	+= pxe1610.o
 obj-$(CONFIG_SENSORS_Q54SJ108A2)	+= q54sj108a2.o
+obj-$(CONFIG_SENSORS_RTQ2886B)	+= rtq2886b.o
 obj-$(CONFIG_SENSORS_STEF48H28)	+= stef48h28.o
 obj-$(CONFIG_SENSORS_SQ24860)	+= sq24860.o
 obj-$(CONFIG_SENSORS_STPDDC60)	+= stpddc60.o
diff --git a/drivers/hwmon/pmbus/rtq2886b.c b/drivers/hwmon/pmbus/rtq2886b.c
new file mode 100644
index 000000000000..46e1dcd3da4c
--- /dev/null
+++ b/drivers/hwmon/pmbus/rtq2886b.c
@@ -0,0 +1,118 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Hardware monitoring driver for Richtek RTQ2886B
+ *
+ * Copyright (C) 2026 Richtek Technology Corp.
+ */
+
+#include <linux/errno.h>
+#include <linux/i2c.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include "pmbus.h"
+
+#define RTQ2886B_PMBUS_VOUT_MIN	0x2B
+#define RTQ2886B_ONOFF_DEFAULT	0x1E
+#define RTQ2886B_N_VOLTS	65535
+#define RTQ2886B_STEP_UV	(1000000 / 1024)
+
+#if IS_ENABLED(CONFIG_SENSORS_RTQ2886B_REGULATOR)
+static const struct regulator_desc rtq2886b_reg_desc[] = {
+	PMBUS_REGULATOR_STEP_ONE("regulator", RTQ2886B_N_VOLTS, RTQ2886B_STEP_UV, 0),
+};
+#endif
+
+static int rtq2886b_read_word_data(struct i2c_client *i2c, int page, int phase, int reg)
+{
+	switch (reg) {
+	case PMBUS_MFR_VOUT_MIN:
+		/*
+		 * RTQ2886B does not implement PMBUS_MFR_VOUT_MIN.
+		 * Vendor command 0x2b reports the minimum supported
+		 * output voltage capability of the device.
+		 */
+		return pmbus_read_word_data(i2c, page, phase, RTQ2886B_PMBUS_VOUT_MIN);
+	case PMBUS_MFR_VOUT_MAX:
+		/*
+		 * RTQ2886B does not implement PMBUS_MFR_VOUT_MAX.
+		 * PMBUS_VOUT_MAX reports the maximum supported
+		 * output voltage capability of the device.
+		 */
+		return pmbus_read_word_data(i2c, page, phase, PMBUS_VOUT_MAX);
+	default:
+		return -ENODATA;
+	}
+}
+
+static struct pmbus_driver_info rtq2886b_info = {
+	.pages = 1,
+	.format[PSC_VOLTAGE_IN] = linear,
+	.format[PSC_VOLTAGE_OUT] = linear,
+	.format[PSC_CURRENT_OUT] = linear,
+	.format[PSC_POWER] = linear,
+	.format[PSC_TEMPERATURE] = linear,
+	.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT | PMBUS_HAVE_POUT |
+		   PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_VOUT | PMBUS_HAVE_STATUS_IOUT |
+		   PMBUS_HAVE_STATUS_INPUT | PMBUS_HAVE_STATUS_TEMP,
+	.read_word_data = rtq2886b_read_word_data,
+#if IS_ENABLED(CONFIG_SENSORS_RTQ2886B_REGULATOR)
+	.num_regulators = ARRAY_SIZE(rtq2886b_reg_desc),
+	.reg_desc = rtq2886b_reg_desc,
+#endif
+	.have_pmbus_revision = true,
+	.pmbus_revision = PMBUS_REV_14,
+};
+
+static int rtq2886b_probe(struct i2c_client *i2c)
+{
+	struct device *dev = &i2c->dev;
+	int ret;
+
+	if (!i2c_check_functionality(i2c->adapter, I2C_FUNC_SMBUS_PEC))
+		return dev_err_probe(dev, -ENODEV, "SMBus PEC support is required\n");
+
+	/*
+	 * RTQ2886B enables PEC by default after power-up. Enable PEC on the
+	 * host side before programming PMBUS_ON_OFF_CONFIG, otherwise the
+	 * write transaction will be rejected by the device.
+	 */
+	i2c->flags |= I2C_CLIENT_PEC;
+
+	/*
+	 * The device powers up with PMBUS_ON_OFF_CONFIG configured for
+	 * hardware control. Configure it for PMBus-controlled operation
+	 * to allow regulator output enable/disable management.
+	 */
+	ret = i2c_smbus_write_byte_data(i2c, PMBUS_ON_OFF_CONFIG, RTQ2886B_ONOFF_DEFAULT);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure device\n");
+
+	return pmbus_do_probe(i2c, &rtq2886b_info);
+}
+
+static const struct i2c_device_id rtq2886b_id[] = {
+	{ .name = "rtq2886b" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, rtq2886b_id);
+
+static const struct of_device_id rtq2886b_of_match[] = {
+	{ .compatible = "richtek,rtq2886b" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, rtq2886b_of_match);
+
+static struct i2c_driver rtq2886b_driver = {
+	.driver = {
+		.name = "rtq2886b",
+		.of_match_table = rtq2886b_of_match,
+	},
+	.probe = rtq2886b_probe,
+	.id_table = rtq2886b_id,
+};
+module_i2c_driver(rtq2886b_driver);
+
+MODULE_AUTHOR("ChiYuan Huang <cy_huang@richtek.com>");
+MODULE_DESCRIPTION("PMBus driver for Richtek RTQ2886B");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("PMBUS");
-- 
2.43.0

