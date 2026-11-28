Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795896738;
	b=eL1w1kqi8medsDVEDF05oM4ZmND+8tQFBpm8vKZnHsP9/M5kWgHbcRUCHEOSF3VEgHEi
	 FKdjicrvPGhDonwqGPb5lvaPcLLUdR+cbYnwbTF31pUHpN8NbNN9PUtV0CTF4FDceqjHX
	 EwddZIhjGcxBI+YpZIyWxoYwe513f0HuLCbD6r/IwYo5nLXswOem4EqrC7YsNiSNU4+Mj
	 SqkLwuZNgT4p0zF9tnwbK0tU0D72eH/tDwXw0AZyy9L4J4eCeFvEMRLLmff1zQClkvG0+
	 c20Qz66V7gS+toe94Z4DXCrD33Qa/ahJHIl4tO4eGRNA6FnwACdX7jcBoraoxRdw5Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xX0pD55dBKSMr1WUDbOuiPMErT2E4pysxtbZ4/CNPH4=;
	b=qPCe9lq1CvAzMB5h0p7VmyEYttcqzqFho1W8rUO82uD7btruChVPmVpBwX8yUElkzDLX
	 7sA3+2IxvUNX4OAKX5Zn9aNuBiHVc9M9/+lM3MWNJETDz1KjmGfCKc+1m8GwNQfS8Ovxd
	 cALOYyUGzU6BfpiNqgHDv+dOUYlIFNhsYaSvsPyNd9T7jE1KcehGCYGz3wqgURP9mk0UF
	 cAh+xWHpmVbiGVrhICrQ8r11mf1cTyZ/S31xgqIocxgGfLwxSZDw/2jxZPMY1u0tqi17l
	 3tVC+YhJYZ0KaRTCEWkbXC7F21XNXqZ+y6Ru3F89bwu/K2DQdObFnjhSgIkITtwoobg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEpKNfkN;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510A2606A31C
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 20:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510A2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEpKNfkN
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7325362a12.1
        for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 12:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795896737; x=1796501537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xX0pD55dBKSMr1WUDbOuiPMErT2E4pysxtbZ4/CNPH4=;
        b=oEpKNfkNPYP+x+01rdt3BdpxJqEgN2snms+VeD9iiAMZaiLWFXgpqpZ8mTA9lPYpFN
         aQCqX9LQGCiN+9qmPiI4SAJz8QR89J1McdqSSRzwQk6vFuDaOGk0uT/xOuc7iH+fWPr0
         TvkZKW/4zhzA07sjLUxb44mDqkTdJHazoC/Q8tEgW2opLtVaexMHt5RhBCB4VZXk/hsT
         jMhjPDZJfQ2wwKNjLtD7uWxc//D7cIf4vFkw0oW9slVDtgWg9a6UdXMXPgB3ZkA87PBt
         4Ko8iL8B/B6ldPiFwoDXI6A/tSBPX9HS/0iLK4h8TUHyXyoef24zn/5aopsF/aRfZwCU
         r45Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795896737; x=1796501537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xX0pD55dBKSMr1WUDbOuiPMErT2E4pysxtbZ4/CNPH4=;
        b=FC7IvgWrezOlRHuPvEnm5yFkXqtM4T49uyKU169l8If7QRtV3V5a6eaa/pb3SRWb4q
         Tw2of8HbUuytcu02lkZ29Cd5Jk+WD0if5QR955D3qZr6fxL5mME4iGUqaXZu9zEW9l5x
         LAlduDx+o3CKwx3POAmScTO558wbcbrZ3aQK0wtJqp8RZesiDIMubIFkqcWyatGnhZzG
         1BYFWVfjdXbz7OKbbM5DOhwfEbiKD2EF4sqDhSID3Qx4ittzi69rwHk7vG9O1kyNa/sa
         XJxhof/Hnemrykb0CsE10rsuvYThr7ENQFElF8TllT6kLkVPgugmUp84ofAC1jACwHcc
         zYIw==
X-Gm-Message-State: APuU4Z/RHxgJh6fMIP63endy+s72tBw3UqTnZfF3FyiRBR940hcARR6H
	evvI3c7DFRJ2GqR7ApD3cmWLOjGm5a0ykZUPj62fKfR/bypCP/ewfeYssX2NtA==
X-Gm-Gg: AZFdTZfA90c9KDfsW7j1/LR6nJK4Vg9VYFASNsQ7+u9wlpvsh5EX57ievHO+GhapGqe
	E81xjlstZQND4pFF6o1ZO249NrLH3t5CXI1ywxiQH1PZp/gCDrDglq8E3UwLeUM3mMWZF4weISg
	WPU+AGqLyxgS09Q6RFYpKW8ijOYmYEvS4oQNh9y31A67y3DPI2arhCvXKfNUbyElNTFPra12VDV
	VIB7Tx3qqzwqWYmXuBWPfJA0X4oDJ4QgjRkokLkeYdSQzj1t80NldDsKVCgkNhT5lyxHvCGjr6b
	3JC2MJ0uq/Q+pwawOWSlaxAq/ispCS+OkXTDrPu26Fo5AqEN+YvVa43ax5FRzhqsxv7AvVOIttQ
	IrOEbEFfvZCOeYGMvwLFYonV6DZlXx0Fa2Rco1PM7Cus26QA8oC5eM3LhlS0HDMsftlYtutmUOK
	30KdPc0N6f9NCjsZFvfPtl6rVcNjQNEdFP9FdxjttpFlPg5NnU1e21FQaXj8aNgylfzHQpdg92+
	8D+F51JMnikCdoEQXlJE9j4SOsKjLeWvBjnq83iTyG2yfhLvlLp4VF23P0DSlz6YJjRc6QuUTl6
	fILgUI9fScoBDrHa7nPlIoPDCNsOp8iuaVTuB4f6aHpkVbhFssVdciDstsUIaQF7HGwz+EV0sHZ
	EDs8VpRd4WHZUd3npzh02a8mp6pjHj3JZH6v/LSTfgmSxPSVcnQPFtUxW
X-Received: by 2002:a05:6402:1d4c:b0:6b9:c43d:893 with SMTP id 4fb4d7f45d1cf-6ba37ee46b3mr21406360a12.35.1795896736483;
        Sat, 28 Nov 2026 12:12:16 -0800 (PST)
Received: from mbp-van-jochem-1.home.net (2a02-a457-b6dc-0-64e1-3bb4-11f7-5522.fixed6.kpn.net. [2a02:a457:b6dc:0:64e1:3bb4:11f7:5522])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm12640243a12.31.2026.11.28.12.12.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 12:12:15 -0800 (PST)
From: John den Heijer <jdenheijer74@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: eugene.shalygin@gmail.com,
	linux@roeck-us.net
Subject: [RFC PATCH v3 2/3] hwmon: (asus-ec-sensors) add opt-in MAXIMUS XI HERO EXT fan RPM
Date: Sat, 28 Nov 2026 21:09:51 +0100
Message-ID: <20261128200952.2935-3-jdenheijer74@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128200952.2935-1-jdenheijer74@gmail.com>
References: <20261128200952.2935-1-jdenheijer74@gmail.com>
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

Enable the sensors with enable_ext_fan=3D1 only with the card installed.
Match BIOS 2004 by reporting extension readings below 165 RPM (0xa5)
as zero. If reinitialization fails, retry the whole sequence on the
next refresh even if the enable bit is already set.

Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
---
 Documentation/hwmon/asus_ec_sensors.rst |  7 +++
 drivers/hwmon/asus-ec-sensors.c         | 78 +++++++++++++++++++++++--
 2 files changed, 80 insertions(+), 5 deletions(-)

diff --git a/Documentation/hwmon/asus_ec_sensors.rst b/Documentation/hwmon/=
asus_ec_sensors.rst
index fb7704c46..580449ab7 100644
--- a/Documentation/hwmon/asus_ec_sensors.rst
+++ b/Documentation/hwmon/asus_ec_sensors.rst
@@ -108,3 +108,10 @@ Module Parameters
 		the stored in the driver value until it gets updated.
 		A special string ":GLOBAL_LOCK" can be passed to use the ACPI
 		global lock instead of a dedicated mutex.
+
+ * enable_ext_fan: bool
+		Enable monitoring of the optional ASUS Fan Extension Card on the
+		ROG MAXIMUS XI HERO (non-WiFi). The default is false. Set
+		``enable_ext_fan=3D1`` when loading the module only if the card is
+		installed. The driver cannot detect its presence. Reading any
+		hwmon input can trigger the EC writes that prepare the card.
diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensor=
s.c
index 6e06256a5..d9a42b26c 100644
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
@@ -1306,6 +1330,32 @@ static int asus_ec_bank_switch(u8 bank, u8 *old)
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
+	/* Retry both setup writes if reinitialization fails partway. */
+	ec->ext_fan_initialized =3D false;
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
@@ -1325,6 +1375,11 @@ static int asus_ec_block_read(const struct device *d=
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
@@ -1373,6 +1428,7 @@ restore_select:
 			break;
 	}
=20
+restore_bank:
 	restore_status =3D asus_ec_bank_switch(prev_bank, NULL);
 	if (!status)
 		status =3D restore_status;
@@ -1503,8 +1559,11 @@ static int asus_ec_hwmon_read(struct device *dev, en=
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
@@ -1601,6 +1660,12 @@ static int asus_ec_probe(struct platform_device *pde=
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
@@ -1645,7 +1710,7 @@ static int asus_ec_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
=20
-	ec_data->nr_sensors =3D hweight_long(ec_data->board_info->sensors);
+	ec_data->nr_sensors =3D hweight_long(ec_data->sensor_mask);
 	ec_data->sensors =3D devm_kzalloc_objs(dev, struct ec_sensor,
 					     ec_data->nr_sensors);
 	if (!ec_data->sensors)
@@ -1745,6 +1810,9 @@ module_exit(asus_ec_exit);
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

