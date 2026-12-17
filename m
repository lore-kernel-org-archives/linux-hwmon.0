Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538185;
	b=zhnIEQUnKy8eOemQcI+XTKmlxUp3bJzIhilZUXwbG2XeuEvfzWlgT5CBEQRjo4LpYYry
	 GWbk9Q7dLJ/iVw6TLjilNtfUhjCJOovmU2ZWcUU/533YwWrAcYI5PueCZhUj/u+JsGMxl
	 Lgz6cpDhaaOZR8Her/ALKWQAt1CG+1haDcWElcpQIwkpQWItYDf1RO8jYd7mkZ4ps+uxp
	 PTaD17W6t/OJ4JH8VFQ8ZuEQqx+uRtBJ/wiH1sY96Y17xjKO/qnhWLFKIEdwPGMtPqinZ
	 gCIw9+5VDEwLVNM3NmDGjC80DyFTjOf6S30QHEGD9j+1b3RHwtC4Jqw+Zk6g5S3mfhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538185;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=7h+s8zSx6d4cBXMpascsBOdPPNo3NEFIEp5YTbyOupU=;
	b=34Ju+jy1k0XW4ma3XmNWb5DUUpCQCrHAqRbjIntYyrbNHp29NUI0BjxK4CCf5OFxXepq
	 mpHJAz/DL165/Ab+NlOZ0/EOtG19agzhvxXM6BdazvAGBN8ZvkAZGIPTzwxoa1muxECGO
	 XH77oNAYTZgV8GudhYnLiGOnDegYRI+9Nhgl/nK2W4JYgsGgT6MMQRFyix7RfgLxCdOS9
	 SwUYC01UuBFh19/MxMs2r3s+CNaucp+Ygcq8FNFc4CR4nHwozPMkJmQfeKq9i9yjcz/R7
	 Rv5j5V7HBOlG+6uYI2vAVgaz2T+OB23AbDkB5W1YNyc1itflsDFoI+ciSG+em4294JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vRnimJvy;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C011606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 20:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C011606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vRnimJvy
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id e67Qx1qXP4vCDeHnNxWpKc; Thu, 17 Dec 2026 20:09:45 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eHnMx0Ei9dTimeHnMxRV4X; Thu, 17 Dec 2026 20:09:44 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b244188
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=BxgfbMJPAAAA:8 a=_jlGtV7tAAAA:8
 a=9w4BSIYwxidMc3ai01IA:9 a=-j4ASRGczZqhCHD74e4j:22 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=7h+s8zSx6d4cBXMpascsBOdPPNo3NEFIEp5YTbyOupU=; b=vRnimJvyL0TS
	qCRIlzj4dlz51HYm+KAsVJV3Ow/a96bJ0e0IsW21nB+qFqsIPdu8qYpw12KNjEBn+6ZzeUo9eIUlG
	F/sn/bzKDaNNsyjXI2GVYGfV3XQFCJLLYEuLtiIZ7Kys9Hkv7SPvU4ZPwf3uGNDCVS9S8Z1aci1UV
	0Kl/0gmS1PAsW+Pu93DtRwqNDNnxHoQ2qtJGWyXfKtSrkhoHG9y9ri1tL2+70BszX6UFLgoFOXjP4
	kFBdh7le+0plCFKerj8lcoTJT+lPH7IDdk2aTKKn+6mMEz+LpfktW3BTN9Pzmj6oZs7NKADzls+K4
	UTwm9IEGooSsPYjTuIw9iA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59170 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeHnM-00000004AHm-01y1;
	Fri, 18 Dec 2026 01:39:44 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 5/6] hwmon: (emc1403) Centralize per-chip capabilities in descriptor structs
Date: Thu, 17 Dec 2026 12:09:23 -0800
Message-ID: <20261217200924.989903-6-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261217200924.989903-1-linux@roeck-us.net>
References: <20261217200924.989903-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeHnM-00000004AHm-01y1
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:59170
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 42
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHQXf2KZjUnN/BM4F1NvkeGV9rDmH6AqISOvLmRm03ZB+yLUHv4Y692gtYr6NW5tGpRiYZCtmee1xRF6rYJiWhy1VdiiqzEPxWVtmwiRputt8PlIrct8
 isOl/IWclvI2jzCkTmkr/JG4Jp+B5XnheBKK7hR3u6/PjO63F0/Wl+IakdoLQzF2XgpJ8yigW6m1drr2vKfycE/ma74ZM/eODce85B0MAUjKnMM1lSMGCNWc

Replace scattered enum emc1403_chip checks and split per-variant constants
with static const struct emc1403_chip_data descriptors referenced directly
through i2c_device_id and of_device_id match data.

Each descriptor captures channel count, signed temperature representation,
channel-0 fractional register availability, hysteresis maximum and
max_hyst visibility, maximum conversion rate index, combined status
register layout, optional extra attribute groups, and an optional custom
regmap_bus. This prepares the driver for additional compatible chips
without adding further chip-specific conditionals across driver functions.

Cc: Sheng-Yuan Huang <syhuang3@nuvoton.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/emc1403.c | 135 +++++++++++++++++++++++++++-------------
 1 file changed, 93 insertions(+), 42 deletions(-)

diff --git a/drivers/hwmon/emc1403.c b/drivers/hwmon/emc1403.c
index 3f647b9293c8..4df7f6e55d9d 100644
--- a/drivers/hwmon/emc1403.c
+++ b/drivers/hwmon/emc1403.c
@@ -25,10 +25,20 @@
 #define THERMAL_SMSC_ID_REG	0xfe
 #define THERMAL_REVISION_REG	0xff
 
-enum emc1403_chip { emc1402, emc1403, emc1404, emc1428 };
+struct emc1403_chip_data {
+	const struct attribute_group **groups;
+	const struct regmap_bus *regmap_bus;
+	u8 num_channels;
+	u8 max_hyst;
+	u8 max_convrate;
+	bool is_signed;
+	bool single_status_reg;
+	bool has_local_low;
+	bool has_max_hyst;
+};
 
 struct thermal_data {
-	enum emc1403_chip chip;
+	const struct emc1403_chip_data *chip;
 	struct regmap *regmap;
 };
 
@@ -280,13 +290,13 @@ static int emc1403_get_temp(struct thermal_data *data, int channel,
 		return ret;
 
 	reg = emc1403_temp_regs_low[channel][map];
-	if (reg >= 0) {
+	if (reg >= 0 && (channel || data->chip->has_local_low)) {
 		ret = regmap_read(data->regmap, reg, &regvall);
 		if (ret < 0)
 			return ret;
 	}
 
-	if (data->chip == emc1428)
+	if (data->chip->is_signed)
 		*val = sign_extend32((regvalh << 3) | (regvall >> 5), 10) * 125;
 	else
 		*val = ((regvalh << 3) | (regvall >> 5)) * 125;
@@ -331,7 +341,7 @@ static int emc1403_temp_read(struct thermal_data *data, u32 attr, int channel, l
 		ret = emc1403_get_hyst(data, channel, temp_crit, val);
 		break;
 	case hwmon_temp_min_alarm:
-		if (data->chip == emc1402) {
+		if (data->chip->single_status_reg) {
 			ret = regmap_read(data->regmap, 0x02, &regval);
 			if (ret < 0)
 				break;
@@ -344,7 +354,7 @@ static int emc1403_temp_read(struct thermal_data *data, u32 attr, int channel, l
 		}
 		break;
 	case hwmon_temp_max_alarm:
-		if (data->chip == emc1402) {
+		if (data->chip->single_status_reg) {
 			ret = regmap_read(data->regmap, 0x02, &regval);
 			if (ret < 0)
 				break;
@@ -357,7 +367,7 @@ static int emc1403_temp_read(struct thermal_data *data, u32 attr, int channel, l
 		}
 		break;
 	case hwmon_temp_crit_alarm:
-		if (data->chip == emc1402) {
+		if (data->chip->single_status_reg) {
 			ret = regmap_read(data->regmap, 0x02, &regval);
 			if (ret < 0)
 				break;
@@ -370,7 +380,7 @@ static int emc1403_temp_read(struct thermal_data *data, u32 attr, int channel, l
 		}
 		break;
 	case hwmon_temp_fault:
-		if (data->chip == emc1402) {
+		if (data->chip->single_status_reg) {
 			ret = regmap_read(data->regmap, 0x02, &regval);
 			if (ret < 0)
 				break;
@@ -396,7 +406,7 @@ static int emc1403_get_convrate(struct thermal_data *data, long *val)
 	ret = regmap_read(data->regmap, 0x04, &convrate);
 	if (ret < 0)
 		return ret;
-	if (convrate > 10)
+	if (convrate > data->chip->max_convrate)
 		convrate = 4;
 
 	*val = 16000 >> convrate;
@@ -433,7 +443,7 @@ static int emc1403_set_hyst(struct thermal_data *data, long val)
 	int hyst, ret;
 	long limit;
 
-	if (data->chip == emc1428)
+	if (data->chip->is_signed)
 		val = clamp_val(val, -255000, 127000);
 	else
 		val = clamp_val(val, 0, 255000);
@@ -443,10 +453,7 @@ static int emc1403_set_hyst(struct thermal_data *data, long val)
 		return ret;
 
 	hyst = limit - val;
-	if (data->chip == emc1428)
-		hyst = clamp_val(DIV_ROUND_CLOSEST(hyst, 1000), 0, 127);
-	else
-		hyst = clamp_val(DIV_ROUND_CLOSEST(hyst, 1000), 0, 255);
+	hyst = clamp_val(DIV_ROUND_CLOSEST(hyst, 1000), 0, data->chip->max_hyst);
 	return regmap_write(data->regmap, 0x21, hyst);
 }
 
@@ -462,7 +469,7 @@ static int emc1403_set_temp(struct thermal_data *data, int channel,
 	regl = emc1403_temp_regs_low[channel][map];
 
 	if (regl >= 0) {
-		if (data->chip == emc1428)
+		if (data->chip->is_signed)
 			val = clamp_val(val, -128000, 127875);
 		else
 			val = clamp_val(val, 0, 255875);
@@ -472,7 +479,7 @@ static int emc1403_set_temp(struct thermal_data *data, int channel,
 			return ret;
 		ret = regmap_write(data->regmap, regl, (regval & 0x07) << 5);
 	} else {
-		if (data->chip == emc1428)
+		if (data->chip->is_signed)
 			val = clamp_val(val, -128000, 127000);
 		else
 			val = clamp_val(val, 0, 255000);
@@ -506,7 +513,7 @@ static int emc1403_set_convrate(struct thermal_data *data, unsigned int interval
 	int convrate;
 
 	convrate = find_closest_descending(interval, emc1403_conv_time,
-					   ARRAY_SIZE(emc1403_conv_time));
+					   data->chip->max_convrate + 1);
 	return regmap_write(data->regmap, 0x04, convrate);
 }
 
@@ -539,20 +546,17 @@ static umode_t emc1403_temp_is_visible(const void *_data, u32 attr, int channel)
 {
 	const struct thermal_data *data = _data;
 
-	if (data->chip == emc1402 && channel > 1)
-		return 0;
-	if (data->chip == emc1403 && channel > 2)
-		return 0;
-	if (data->chip != emc1428 && channel > 3)
+	if (channel >= data->chip->num_channels)
 		return 0;
 
 	switch (attr) {
+	case hwmon_temp_max_hyst:
+		return data->chip->has_max_hyst ? 0444 : 0;
 	case hwmon_temp_input:
 	case hwmon_temp_min_alarm:
 	case hwmon_temp_max_alarm:
 	case hwmon_temp_crit_alarm:
 	case hwmon_temp_fault:
-	case hwmon_temp_max_hyst:
 		return 0444;
 	case hwmon_temp_min:
 	case hwmon_temp_max:
@@ -640,30 +644,73 @@ static const struct hwmon_chip_info emc1403_chip_info = {
 	.info = emc1403_info,
 };
 
+static const struct emc1403_chip_data emc1402_chip_data = {
+	.groups = emc1403_groups,
+	.num_channels = 2,
+	.max_hyst = 255,
+	.max_convrate = 10,
+	.single_status_reg = true,
+	.has_local_low = true,
+	.has_max_hyst = true,
+};
+
+static const struct emc1403_chip_data emc1403_chip_data = {
+	.groups = emc1403_groups,
+	.num_channels = 3,
+	.max_hyst = 255,
+	.max_convrate = 10,
+	.has_local_low = true,
+	.has_max_hyst = true,
+};
+
+static const struct emc1403_chip_data emc1404_chip_data = {
+	.groups = emc1403_groups,
+	.num_channels = 4,
+	.max_hyst = 255,
+	.max_convrate = 10,
+	.has_local_low = true,
+	.has_max_hyst = true,
+};
+
+static const struct emc1403_chip_data emc1428_chip_data = {
+	.groups = emc1403_groups,
+	.num_channels = 8,
+	.max_hyst = 127,
+	.max_convrate = 10,
+	.is_signed = true,
+	.has_local_low = true,
+	.has_max_hyst = true,
+};
+
 /* Last digit of chip name indicates number of channels */
 static const struct i2c_device_id emc1403_idtable[] = {
-	{ .name = "emc1402", .driver_data = emc1402 },
-	{ .name = "emc1403", .driver_data = emc1403 },
-	{ .name = "emc1404", .driver_data = emc1404 },
-	{ .name = "emc1412", .driver_data = emc1402 },
-	{ .name = "emc1413", .driver_data = emc1403 },
-	{ .name = "emc1414", .driver_data = emc1404 },
-	{ .name = "emc1422", .driver_data = emc1402 },
-	{ .name = "emc1423", .driver_data = emc1403 },
-	{ .name = "emc1424", .driver_data = emc1404 },
-	{ .name = "emc1428", .driver_data = emc1428 },
-	{ .name = "emc1438", .driver_data = emc1428 },
-	{ .name = "emc1442", .driver_data = emc1402 },
+	{ .name = "emc1402", .driver_data = (kernel_ulong_t)&emc1402_chip_data },
+	{ .name = "emc1403", .driver_data = (kernel_ulong_t)&emc1403_chip_data },
+	{ .name = "emc1404", .driver_data = (kernel_ulong_t)&emc1404_chip_data },
+	{ .name = "emc1412", .driver_data = (kernel_ulong_t)&emc1402_chip_data },
+	{ .name = "emc1413", .driver_data = (kernel_ulong_t)&emc1403_chip_data },
+	{ .name = "emc1414", .driver_data = (kernel_ulong_t)&emc1404_chip_data },
+	{ .name = "emc1422", .driver_data = (kernel_ulong_t)&emc1402_chip_data },
+	{ .name = "emc1423", .driver_data = (kernel_ulong_t)&emc1403_chip_data },
+	{ .name = "emc1424", .driver_data = (kernel_ulong_t)&emc1404_chip_data },
+	{ .name = "emc1428", .driver_data = (kernel_ulong_t)&emc1428_chip_data },
+	{ .name = "emc1438", .driver_data = (kernel_ulong_t)&emc1428_chip_data },
+	{ .name = "emc1442", .driver_data = (kernel_ulong_t)&emc1402_chip_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, emc1403_idtable);
 
 static int emc1403_probe(struct i2c_client *client)
 {
+	const struct emc1403_chip_data *chip;
 	struct thermal_data *data;
 	struct device *hwmon_dev;
 	int ret;
 
+	chip = i2c_get_match_data(client);
+	if (!chip)
+		return -EINVAL;
+
 	ret = devm_regulator_get_enable(&client->dev, "vdd");
 	if (ret)
 		return dev_err_probe(&client->dev, ret,
@@ -673,9 +720,13 @@ static int emc1403_probe(struct i2c_client *client)
 	if (!data)
 		return -ENOMEM;
 
-	data->chip = (uintptr_t)i2c_get_match_data(client);
+	data->chip = chip;
 
-	data->regmap = devm_regmap_init_i2c(client, &emc1403_regmap_config);
+	if (chip->regmap_bus)
+		data->regmap = devm_regmap_init(&client->dev, chip->regmap_bus,
+						client, &emc1403_regmap_config);
+	else
+		data->regmap = devm_regmap_init_i2c(client, &emc1403_regmap_config);
 	if (IS_ERR(data->regmap))
 		return PTR_ERR(data->regmap);
 
@@ -687,7 +738,7 @@ static int emc1403_probe(struct i2c_client *client)
 	hwmon_dev = devm_hwmon_device_register_with_info(&client->dev,
 							 client->name, data,
 							 &emc1403_chip_info,
-							 emc1403_groups);
+							 chip->groups);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
@@ -696,10 +747,10 @@ static const unsigned short emc1403_address_list[] = {
 };
 
 static const struct of_device_id emc1403_of_match[] = {
-	{ .compatible = "smsc,emc1402", .data = (void *)emc1402 },
-	{ .compatible = "smsc,emc1403", .data = (void *)emc1403 },
-	{ .compatible = "smsc,emc1404", .data = (void *)emc1404 },
-	{ .compatible = "smsc,emc1428", .data = (void *)emc1428 },
+	{ .compatible = "smsc,emc1402", .data = &emc1402_chip_data },
+	{ .compatible = "smsc,emc1403", .data = &emc1403_chip_data },
+	{ .compatible = "smsc,emc1404", .data = &emc1404_chip_data },
+	{ .compatible = "smsc,emc1428", .data = &emc1428_chip_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, emc1403_of_match);
-- 
2.45.2

