Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893163;
	b=fmdpOzrYJkLRLievjvYrj8wWynujGbzOEEKdO/myChlAbnm4DCZDJyNMbe5Wo5ea8GMr
	 Zl2NEfbHtLrBpQMM6PdgKC7LvAWMSRNRldD86j3MoEgOC2IIUFjSOizuF00o/iUgibPRL
	 /9F4/BfEo6Ct/otGQFmBTKu9OoCXmrp131LLfrdwLG92eelPgq/bnOfkTEvc1pKwIqGUV
	 HCfPWboECbtEbcA7jGqDS6jUYrWBYQ76rDYWRBxxSQjUMxlhqcWsZrE8jTxx3padodAVC
	 32OWcSmTPc0juGKxr6JHmjSVn9OHeOXvr1p/HIIgUa+FbQFEt1pFfvKIoDHmW9J40ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LWyHwlOBPvHyCPiDEXfKPqP7IAMeU71R1YsYuZN6Ego=;
	b=pnoKzHScOwZHd41oh0X4yiqqPnpaQfyafnfqzSP8qJW1Lbpa5HFr5ZS1kSwRe06M2fU4
	 v6TnT/LjC3V6a3MnA4G2GCpGoml/sbKInMLybaKxoUjV45dZwxbud+ESejgshppxGcD5n
	 6bLIxBQ4VrPFpVzoZ8Y2tZ33J77t7aePjb56/exNee3BbVGoNEOQK0UY7EHrTTDkwodmj
	 4A1qjQDQMTlLLOavgumMDXTmVjB0nCNUa4M9QWSZIK9tLexTk8/VISpZNYaNmYZG5t2vc
	 6dECdzMxFXqxRkxeXDPDZGRlJXTD6zCb7iUq3hToHuNqp3UpLq+DpjPswWDbCOJ+K+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCeFXXz4;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFCA606A324
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 19:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFCA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCeFXXz4
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1514218166b.3
        for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 11:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795893162; x=1796497962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWyHwlOBPvHyCPiDEXfKPqP7IAMeU71R1YsYuZN6Ego=;
        b=uCeFXXz4vadL+z8q8DXARukqFqj7IHDXpU37oNJZrGY1Mjj9CT7IOFckiqjvvRVM7G
         /Dq4UjDITG9PNEUrQumVp4GGI16iqsm+9Fvhr2Y4R+3rYt/RMqkIyXnAvHOx9JOWA+na
         yOCQlNcSM8lD7lK1ueEJh3To48ZuWq3Up1vnaTVu05UZE7seLPk7gzTOTdMFJWYK3qQJ
         FgRQg0uVnPNAZAySUn7UuHdaWHT+yNgSuPWcXzhYglAEPqkXzub1B81c57uJfJum0prB
         IhgD4g47I/O6wFtyKUDgmRxX10826f5E9TF08r0cwAL1h6msf9tBJIG8lPZcKsOSM4+9
         nwNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893162; x=1796497962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWyHwlOBPvHyCPiDEXfKPqP7IAMeU71R1YsYuZN6Ego=;
        b=sPyZSvQJnaq0xDqEpgHMh/uxIOwQbK9QAupQu78n8FSsVxhiTGRi9yveqbpDWCDQYA
         eoF/Yzln725R+OM6Sj1aW3KLAEh6KcsEVeL7AiPTaB9PtwOINbvancYrMSXBVNuko1/W
         Ya/kfK3hZ0JWRdKyRVW87qvKwZcsm+FtDouYOouo/vvVcEG6/K5palZZeZC/2JR7ijdl
         nB0nPCLn0N7696P3CxYSiwRuoX+wcoC9pgM22hoNgF71lnYWCC0dqg8feINOjgK4ZBQ3
         jzCXBzl09NsDTY5E+nrxhxYEBWNGP71DmpehXG664Ui8Cqb62/cPZFsITndyYoPqFaE2
         WT+Q==
X-Gm-Message-State: APuU4Z+Kfuml1pYowHDAmwFc85LzH3wueQTKsRzdYG9U3Qmx7gILTT0z
	qlCmHv/b/ZTWOJQr/rX7SMgqanoCl7CVvw39xUmFMAob+KltKaUcO6LEeCpOLw==
X-Gm-Gg: AZFdTZefuPviGrVy/s8zMoQfWgCIIjxTNJqYed4J2VRyxhZau89pqIM9HoLDWtmxtfR
	dKx2rcJHT8ex47PEHAmzUIzLhe3Nj2NgNRc3Sc8AsEmAN3+WyAZHRzTmQ2U8M3Wyb9si9iEADYp
	+bwbnVu27jTCX2sWMajov5RKgnCj6TFTnsCq4bKQWroB3WfIHXD4j/307Wz3LSXvzcG3UInuM51
	WGM+Foz4nMt/MZ0umI1YkEHMaerWLNFn3iyY74MW6gEgFDVGHrfliLMyXMu3L13lNdhNjAzOpKZ
	tInJojUMM7dz83waGxCa8ROvZl7Cv8ZuCrF+0u5u+GNar/ifGJI7vL/pJBcJOKiiFO00z/ZE3Ca
	w2xrN3mMHv2gDek2EzCG6gSZ4EEQcIDp3ywzC6zYNyYFB1ZYVVbqMw4XrAZEwK3/y0IQ20CuMly
	BuXVL8K7ZgjbQSNT/9DYZWYG5zsVBAKhZBVJCkFVyoJhv4jq/gzINcmsiaPvLOJIpHSe0N/Pm3Y
	Vb0bh83nG+TGVdqVN0jxOjvyGgf+NCO9edZaGqnNDyby1QGdRWQpakp+t1IFCH6dAsrG/R19pAK
	znuu5B+2LJxbhI0PquLgRw+PZtuUFnq4+M6xOX5pCmN8qDvxbCaYZnmggurzFvYvnIBQ8Mu4cJG
	nw7kPslPyRuztd3fH2+jkptxrUITHrjyTLyl6DRUxe3le83mYU7GQhGNBd4/nkZtqhffXgMjfqS
	Bzhw==
X-Received: by 2002:a17:906:2707:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c513a39efe6mr2065247366b.2.1795893161683;
        Sat, 28 Nov 2026 11:12:41 -0800 (PST)
Received: from mbp-van-jochem-1.home.net (2a02-a457-b6dc-0-6041-c856-6a37-2062.fixed6.kpn.net. [2a02:a457:b6dc:0:6041:c856:6a37:2062])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm985957366b.64.2026.11.28.11.12.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:12:41 -0800 (PST)
From: John den Heijer <jdenheijer74@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: eugene.shalygin@gmail.com,
	linux@roeck-us.net
Subject: [RFC PATCH v2 2/3] hwmon: (asus-ec-sensors) add opt-in MAXIMUS XI HERO EXT fan RPM
Date: Sat, 28 Nov 2026 20:12:24 +0100
Message-ID: <20261128191225.2990-3-jdenheijer74@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128191225.2990-1-jdenheijer74@gmail.com>
References: <20261128191225.2990-1-jdenheijer74@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

BIOS 2004 reads the three optional extension fan tachometers by writing
selector 0x0a, 0x0b or 0x0c to EC bank-0 register 0x43 and reading the
high and low RPM bytes from 0x57/0x58.

Before the first read, or after a lost latch, the BIOS getter sets bit 7
of 0xd4 and bits 0-2 of 0x89. Reuse the upstream MAXIMUS IX EXTREME
selector path, but add this initialization only for the exact non-WiFi
MAXIMUS XI HERO DMI name. Keep the optional-card support default-off:
a reliable live card-presence detector has not been established.

Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
---
 drivers/hwmon/asus-ec-sensors.c | 76 ++++++++++++++++++++++++++++++---
 1 file changed, 71 insertions(+), 5 deletions(-)

diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensor=
s.c
index 6e06256a5..45beba10f 100644
--- a/drivers/hwmon/asus-ec-sensors.c
+++ b/drivers/hwmon/asus-ec-sensors.c
@@ -37,6 +37,7 @@
 #include <linux/unaligned.h>
=20
 static char *mutex_path_override;
+static bool enable_ext_fan;
=20
 /* Writing to this EC register switches EC bank */
 #define ASUS_EC_BANK_REGISTER	0xff
@@ -45,6 +46,9 @@ static char *mutex_path_override;
  * group of registers reports (e.g. one of the fans of the fan extension c=
ard).
  */
 #define ASUS_EC_SELECT_REGISTER	0x43
+#define ASUS_EC_EXT_FAN_RPM_MIN	0xa5
+#define ASUS_EC_EXT_FAN_ENABLE_REGISTER	0xd4
+#define ASUS_EC_EXT_FAN_CHANNEL_REGISTER	0x89
 #define SENSOR_LABEL_LEN	16
=20
 /*
@@ -414,6 +418,12 @@ static const struct ec_sensor_info sensors_family_inte=
l_300[] =3D {
 	[ec_sensor_fan_vrm_hs] =3D EC_SENSOR("VRM HS", hwmon_fan, 2, 0x00, 0xb2),
 	[ec_sensor_fan_water_flow] =3D
 		EC_SENSOR("Water_Flow", hwmon_fan, 2, 0x00, 0xbc),
+	[ec_sensor_fan_ext_1] =3D
+		EC_SENSOR_SELECT("EXT_FAN1", hwmon_fan, 2, 0x00, 0x57, 0x0a),
+	[ec_sensor_fan_ext_2] =3D
+		EC_SENSOR_SELECT("EXT_FAN2", hwmon_fan, 2, 0x00, 0x57, 0x0b),
+	[ec_sensor_fan_ext_3] =3D
+		EC_SENSOR_SELECT("EXT_FAN3", hwmon_fan, 2, 0x00, 0x57, 0x0c),
 	[ec_sensor_temp_water_in] =3D
 		EC_SENSOR("Water_In", hwmon_temp, 1, 0x01, 0x00),
 	[ec_sensor_temp_water_out] =3D
@@ -484,6 +494,7 @@ static const struct ec_sensor_info sensors_family_intel=
_700[] =3D {
=20
 struct ec_board_info {
 	unsigned long sensors;
+	bool ext_fan_capable;
 	/*
 	 * Defines which mutex to use for guarding access to the state and the
 	 * hardware. Can be either a full path to an AML mutex or the
@@ -593,6 +604,16 @@ static const struct ec_board_info board_info_maximus_x=
i_hero =3D {
 	.family =3D family_intel_300_series,
 };
=20
+static const struct ec_board_info board_info_maximus_xi_hero_ext =3D {
+	.sensors =3D SENSOR_SET_TEMP_CHIPSET_CPU_MB |
+		SENSOR_TEMP_T_SENSOR |
+		SENSOR_TEMP_VRM | SENSOR_SET_TEMP_WATER |
+		SENSOR_FAN_CPU_OPT | SENSOR_FAN_WATER_FLOW,
+	.ext_fan_capable =3D true,
+	.mutex_path =3D ASUS_HW_ACCESS_MUTEX_ASMX,
+	.family =3D family_intel_300_series,
+};
+
 static const struct ec_board_info board_info_maximus_z690_formula =3D {
 	.sensors =3D SENSOR_TEMP_T_SENSOR | SENSOR_TEMP_VRM |
 		SENSOR_SET_TEMP_WATER | SENSOR_FAN_WATER_FLOW,
@@ -1004,7 +1025,7 @@ static const struct dmi_system_id dmi_table[] =3D {
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG CROSSHAIR X870E HERO",
 					&board_info_crosshair_x870e_hero),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS XI HERO",
-					&board_info_maximus_xi_hero),
+					&board_info_maximus_xi_hero_ext),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS XI HERO (WI-FI)",
 					&board_info_maximus_xi_hero),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG MAXIMUS X HERO",
@@ -1135,6 +1156,9 @@ static bool unlock_global_acpi_lock(struct lock_data =
*data)
 struct ec_sensors_data {
 	const struct ec_board_info *board_info;
 	const struct ec_sensor_info *sensors_info;
+	unsigned long sensor_mask;
+	bool ext_fan_enabled;
+	bool ext_fan_initialized;
 	struct ec_sensor *sensors;
 	/*
 	 * EC registers to read from: (select << 16) + (bank << 8) + index,
@@ -1224,8 +1248,8 @@ static void setup_sensor_data(struct ec_sensors_data =
*ec)
 	ec->nr_banks =3D 0;
 	ec->nr_registers =3D 0;
=20
-	for_each_set_bit(i, &ec->board_info->sensors,
-			 BITS_PER_TYPE(ec->board_info->sensors)) {
+	for_each_set_bit(i, &ec->sensor_mask,
+			 BITS_PER_TYPE(ec->sensor_mask)) {
 		s->info_index =3D i;
 		s->cached_value =3D 0;
 		ec->nr_registers +=3D
@@ -1306,6 +1330,30 @@ static int asus_ec_bank_switch(u8 bank, u8 *old)
 	return ec_write(ASUS_EC_BANK_REGISTER, bank);
 }
=20
+static int asus_ec_prepare_ext_fans(struct ec_sensors_data *ec)
+{
+	u8 enabled, channels;
+	int status;
+
+	status =3D ec_read(ASUS_EC_EXT_FAN_ENABLE_REGISTER, &enabled);
+	if (status)
+		return status;
+	if (ec->ext_fan_initialized && (enabled & BIT(7)))
+		return 0;
+
+	status =3D ec_write(ASUS_EC_EXT_FAN_ENABLE_REGISTER, enabled | BIT(7));
+	if (status)
+		return status;
+	status =3D ec_read(ASUS_EC_EXT_FAN_CHANNEL_REGISTER, &channels);
+	if (status)
+		return status;
+	status =3D ec_write(ASUS_EC_EXT_FAN_CHANNEL_REGISTER,
+			  channels | GENMASK(2, 0));
+	if (!status)
+		ec->ext_fan_initialized =3D true;
+	return status;
+}
+
 static int asus_ec_block_read(const struct device *dev,
 			      struct ec_sensors_data *ec)
 {
@@ -1325,6 +1373,11 @@ static int asus_ec_block_read(const struct device *d=
ev,
 		dev_warn(dev,
 			"Concurrent access to the ACPI EC detected.\nRace condition possible.");
 	}
+	if (ec->ext_fan_enabled) {
+		status =3D asus_ec_prepare_ext_fans(ec);
+		if (status)
+			goto restore_bank;
+	}
=20
 	/* read registers minimizing bank switches. */
 	for (ibank =3D 0; ibank < ec->nr_banks; ibank++) {
@@ -1373,6 +1426,7 @@ restore_select:
 			break;
 	}
=20
+restore_bank:
 	restore_status =3D asus_ec_bank_switch(prev_bank, NULL);
 	if (!status)
 		status =3D restore_status;
@@ -1503,8 +1557,11 @@ static int asus_ec_hwmon_read(struct device *dev, en=
um hwmon_sensor_types type,
 		return ret;
=20
 	sensor_info =3D get_sensor_info(state, sidx);
+	ec_sensor =3D get_ec_sensor_type(state, sidx);
+	if (state->ext_fan_enabled && ec_sensor >=3D ec_sensor_fan_ext_1 &&
+	    ec_sensor <=3D ec_sensor_fan_ext_3 && value < ASUS_EC_EXT_FAN_RPM_MIN)
+		value =3D 0;
 	if (sensor_info->type =3D=3D hwmon_temp) {
-		ec_sensor =3D get_ec_sensor_type(state, sidx);
 		if ((environment_temp_sensors & BIT(ec_sensor)) &&
 		    is_blank_temperature_value(value))
 			return -ENODATA;
@@ -1601,6 +1658,12 @@ static int asus_ec_probe(struct platform_device *pde=
v)
 	ec_data->next_update =3D INITIAL_JIFFIES;
 	dev_set_drvdata(dev, ec_data);
 	ec_data->board_info =3D pboard_info;
+	ec_data->sensor_mask =3D pboard_info->sensors;
+	ec_data->ext_fan_enabled =3D pboard_info->ext_fan_capable &&
+				   enable_ext_fan;
+	if (ec_data->ext_fan_enabled)
+		ec_data->sensor_mask |=3D SENSOR_FAN_EXT_1 |
+					SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3;
=20
 	switch (ec_data->board_info->family) {
 	case family_amd_400_series:
@@ -1645,7 +1708,7 @@ static int asus_ec_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
=20
-	ec_data->nr_sensors =3D hweight_long(ec_data->board_info->sensors);
+	ec_data->nr_sensors =3D hweight_long(ec_data->sensor_mask);
 	ec_data->sensors =3D devm_kzalloc_objs(dev, struct ec_sensor,
 					     ec_data->nr_sensors);
 	if (!ec_data->sensors)
@@ -1745,6 +1808,9 @@ module_exit(asus_ec_exit);
 module_param_named(mutex_path, mutex_path_override, charp, 0);
 MODULE_PARM_DESC(mutex_path,
 		 "Override ACPI mutex path used to guard access to hardware");
+module_param(enable_ext_fan, bool, 0);
+MODULE_PARM_DESC(enable_ext_fan,
+		 "Enable Fan Extension Card sensors on ROG MAXIMUS XI HERO");
=20
 MODULE_AUTHOR("Eugene Shalygin <eugene.shalygin@gmail.com>");
 MODULE_DESCRIPTION(
--=20
2.54.0 (Apple Git-157)

