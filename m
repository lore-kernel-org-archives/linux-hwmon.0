Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606325;
	b=krreZEhQqTewFYG8i2jmC4X+zirVURfXyvXdNoohWu23a5wEqKVXlJZEpcJFMi3kmqI9
	 WlFttLidY+Vi/vA9qaUNl/yEhf4bQA05gagLNVIo06VF4k/qz+Ta8VH2+vNSo9t0E1svE
	 tnrhIsQoW06jkut5vNmSzMaiw+hNXEXLkJnDaENLrfMXWQkEEPsl2/SyVaD3a22j9kFZq
	 0rGYzChbedB8UtVPmL98S8p8i/mJo4y/Nkd5k7nUsJcxgAhEvAfIwVFdHdaGbnLN2dJbz
	 6Jw4NDKptThFTIt9mmpR9Li5CeozLSiSWD61bM2ftc/mXJjLbGVp3A5bglWYuHBCNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606325;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=A1acJ7VF3Hrt2LgEx1K+1VpzWU0ta3+EV1NmKAwS8ao=;
	b=qx5QhGgowgNgL9/VFS0P74Y19Y4jk1kkt+4MDVAR5z0SYoSpInXzK1jtSM2I7v/uhLib
	 4sKzxtqQ47HOB3dtFvA+fXIUCj82jCddcbtBISoPuIfITo4Gba89r8E+xYpn2utNfZkhW
	 7Yq6M1f0Q6fJ+k5MHqIxw4o8iftpYEZn+qIepZjNkdZCQZ+oV4o1QenJqdImHP+O3te82
	 uL+IU2fI5jGee8SmHxQYWqPgWLsbqJhCipU02+Q5hrrn586xSBwRRImkbGim7Liak5Rk2
	 FOjzZge9XjTFntvbFpJmhGTmqrOjx6SzLvUnQmkyxrwQ4tl0jEkaJGbgMapQ8EWVaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=vE9EO7o3;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5230606A32D;
	Fri, 18 Dec 2026 15:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5230606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=vE9EO7o3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=A1acJ7VF3Hrt2LgEx1K+1VpzWU0ta3+EV1NmKAwS8ao=; t=1797606324; x=1798815924; 
	b=vE9EO7o3WHn6QORt3Xt9UcMVXYjXTgMUS/6C+BIBZgEr2Cm0uwVMeYaiON39cosLp95YQH4hx4I
	rsaHUdXt8Aj6oIMozGqauvXZm+NSypVswCMBNZHHPIDABWuSbtSyLL2AsHunY1OdQr8t777dLM2nu
	9V0RLcQGSvRgV6CogfmmjF8uO+7ERqy5A0pMeLvrwW2BdOqCnpy53Qrdxzdkn2XBLNe8/fhZzamO9
	GQR2lcwA0ex1Zj5fSnVGc29/5mdCYx0paQl8mX7SvUP6AInH7Ti6yL+fgDOYc9aADiI6VEPazciIJ
	Llhzc2zcr5m2bbiSNOCBAh8oUn8vqStHQo4Q==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 18 Dec 2026 16:04:27 +0100
Subject: [PATCH 2/2] hwmon: (democonsumer) example NOT TO MERGE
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-hwmon-readout-v1-2-8d4cdeb2c2d1@kemnade.info>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
In-Reply-To: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Michiel van Beers <michielvanbeers@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, hrdl <git@hrdl.eu>, antoine@ayakael.net, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=4162; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=O1aM3hp2dOG/6dRHhqx/3rvni4753mPjA62VOi4gcGQ=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrJUuUCAgR05lNxTv/FSUsdrtvNDirAh92TuUA3
 GHWtCxlPtyJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayVLlAAKCRCEYUX6QCjc
 8eQCD/wMbYTifxw24lOFDdWo6O0OLTsBFP1WvZJk3RFEHgiHRFQwiN3JwPhMocAt7Z11AQ/rHSq
 dS3yO+emy614kSU22B6Brag2WAUJ+M9DWVnl03t3yTtqipEpHGKKBK9TioMqlNk4bhnbklcBLK9
 RWo7HcpKQ7sHRY1V42pP/WBpVm4LbgfIQwNQyFf2lF7WGbMGgw78ULrvbNXg+Bp8un2p4K6AIGh
 xSUUi5hD+wAZAgumsG8wNnkNoM8xPmcem+cWPFcJ0bTuHrY8ofLVR+bLpGBkxFVzm0A28M9K9f3
 jOc0Am6YC+jmX2wOdIP5iBgB8fwfkCqXYRTWqsyBTsd1cN9jl6qSYgdZ/C/+0k/hz2TuVpniI89
 kNd7N07/HLC4EL6Y0TIdb2MBYULzkyvhz8DBCPq5XdVFxR8QDwydG7rOjEnMYA9FEa3IcJ4dNUo
 xoJ/aFK/fKTW2TVWRDRPvetyZzv3MURSFXe90WDANiiClaCkW4hiOgpYERTxAQs63NBzKW/PZHz
 LDbv3+ujBJjs08vYEv6dRqJRnhr1BplAoC1zhzKrDkrFNFdPb7QYuA8uNGlLBVAKFI7F27qtpJl
 YuZOXH97/vlJqwSXlN8EEDPwKp9oSO/Dcp5A5/x9mb6lwMiIcrkQtZa3wBwAQOSioEoO7uEjA1w
 p/T0UQwqWozPccA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Add a demo consumer to test until real consumers are there.
It outputs temperature every 10s of the connected sensor
To use it, add #hwmon-sensor-cells to your hwmon device.
Add to some root node:

hwmontest {
	compatible = "hwmondemoconsumer";
	hwmon-sensors = <&sensor>;
};

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/hwmon/Kconfig        |  6 +++
 drivers/hwmon/Makefile       |  2 +
 drivers/hwmon/democonsumer.c | 91 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 99 insertions(+)

diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 37d8611932f1c..b24d366c9a207 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -36,6 +36,12 @@ config HWMON_DEBUG_CHIP
 	  a problem with I2C support and want to see more of what is going
 	  on.
 
+
+config HWMON_DEMOCONSUMER
+	tristate  "Hardware Monitoring demo consumer"
+	help
+	  Demo consumer
+
 comment "Native drivers"
 
 config SENSORS_ABITUGURU
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed7261f..b108238f6706e 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -6,6 +6,8 @@
 obj-$(CONFIG_HWMON)		+= hwmon.o
 obj-$(CONFIG_HWMON_VID)		+= hwmon-vid.o
 
+obj-$(CONFIG_HWMON_DEMOCONSUMER) += democonsumer.o
+
 # ACPI drivers
 obj-$(CONFIG_SENSORS_ACPI_POWER) += acpi_power_meter.o
 obj-$(CONFIG_SENSORS_ATK0110)	+= asus_atk0110.o
diff --git a/drivers/hwmon/democonsumer.c b/drivers/hwmon/democonsumer.c
new file mode 100644
index 0000000000000..573ed3a3ba847
--- /dev/null
+++ b/drivers/hwmon/democonsumer.c
@@ -0,0 +1,91 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/hwmon.h>
+#include <linux/workqueue.h>
+#include <linux/slab.h>
+#include <linux/devm-helpers.h>
+
+struct hwmonconsumer_drvdata {
+	struct device *dev;
+	struct delayed_work work;
+	struct hwmon_device_attribute_ext *hwmon;
+};
+
+static void hwmonconsumer_worker(struct work_struct *work)
+{
+	struct hwmonconsumer_drvdata *drvdata = container_of(work,
+							     struct hwmonconsumer_drvdata,
+							     work.work);
+	long val;
+	int err;
+	/*
+	 * this could be drm_pipe_update handler preparing for an
+	 * EPD display update
+	 */
+	dev_info(drvdata->dev, "scheduling read\n");
+	/*
+	 * power_on_epd(); some sensors work only if EPD PMIC also enables power
+	 * read_temperature();
+	 */
+	err = hwmon_read_attribute(drvdata->hwmon, &val);
+	if (err)
+		dev_err(drvdata->dev, "get temperature failed: %d\n", err);
+
+	dev_info(drvdata->dev, "temperature %ld\n", val);
+	/*
+	 * tune_update_to_temperature(val);
+	 * do_update();
+	 * power_off_epd();
+	 */
+	schedule_delayed_work(&drvdata->work, secs_to_jiffies(10));
+}
+
+static int hwmonconsumer_probe(struct platform_device *pdev)
+{
+	struct hwmonconsumer_drvdata *drvdata = devm_kzalloc(&pdev->dev,
+							     sizeof(*drvdata),
+							     GFP_KERNEL);
+	int ret;
+
+	if (!drvdata)
+		return -ENOMEM;
+
+	platform_set_drvdata(pdev, drvdata);
+
+	drvdata->dev = &pdev->dev;
+	drvdata->hwmon = devm_hwmon_get_attribute(&pdev->dev, 0, hwmon_temp, hwmon_temp_input);
+	if (IS_ERR(drvdata->hwmon))
+		return dev_err_probe(&pdev->dev, PTR_ERR(drvdata->hwmon),
+				     "failed to get hwmon attribute");
+
+	ret = devm_delayed_work_autocancel(&pdev->dev, &drvdata->work, hwmonconsumer_worker);
+	if (ret < 0)
+		return ret;
+
+	schedule_delayed_work(&drvdata->work, secs_to_jiffies(10));
+	return 0;
+}
+
+static const struct of_device_id hwmonconsumer_dt_ids[] = {
+	{
+		.compatible = "hwmondemoconsumer",
+	}, {
+		/* sentinel */
+	}
+};
+MODULE_DEVICE_TABLE(of, hwmonconsumer_dt_ids);
+
+static struct platform_driver hwmonconsumer_driver = {
+	.probe = hwmonconsumer_probe,
+	.driver = {
+		.of_match_table = hwmonconsumer_dt_ids,
+		.name = "hwmonconsumer",
+	},
+};
+module_platform_driver(hwmonconsumer_driver);
+
+MODULE_DESCRIPTION("HWMon Demo consumer");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("HWMON_CONSUMER");
+

-- 
2.47.3

