Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893165;
	b=QzhUbWPlclruCfXU4bEpFjLNs7UQzozDv6xZk+YCu+ZermDbZORK0B73EVwhYXED0L9y
	 PbRHu7QuORUjjadCZg/vNy/JjMx4A4QzMlg4TRrDWQm67aOF6Ig3TvfcFw0D5LT47oC86
	 eONtmnKtX3gl3Wi94hajM/TTaguuiKPjM1uUAoX3WO9oZ0KSgAfD4M4WRYNPvzxhKeEMi
	 flGgxB076xMb77OEMAVnN4Djx8vsPrj2H6PCjuGzaw7kOmU6oXPKgKcP8G+YBcO8NlWNB
	 xL8bOS6qPKMn1ymZLvsXQDepUp2sGbGMCGHvKIG7YSp5bfOVq/4f2ehglsef69qaY+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sP0T5jBecrs7Ls7PNyPDAJBluNvKY7tw6XPUwjUNkJw=;
	b=IQ6ZX1hP2Qac+BNMtuQxiqOTLmxFPFHQyyieV5V75oeOfobXJsWT+jiLF2fdht1i/sdX
	 WcVP/kBAerFLJMD1gvZ0K3HDIsWv9Y4cmG2WwKvsNvF/xlScMobHMaM55boG00mKcna3w
	 B4RCYaEgMz/ktZ1eHXSbb9AGGsb0x9+4yCB9+YPgrr2FNcmU1JHtaE747hYRQgQFKcJn/
	 rn3MC4LF2tXeqkpXUcPEVt36lGRw63owIAE000lTm+T2Lj08mwhYlJzKLLeaNVU68W3EH
	 gmfHSBBT3UlKO4uPbpWA/uRY+LmXbwuY/qgZxSL4ag8zic8rJLBydtEkrhgRn0QFhog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+0lOahk;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD7D606A324
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 19:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD7D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+0lOahk
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5188e4980fso604670566b.2
        for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 11:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795893164; x=1796497964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sP0T5jBecrs7Ls7PNyPDAJBluNvKY7tw6XPUwjUNkJw=;
        b=d+0lOahkvfJN+v3b8e4B/qPT3A8SplKIV1VS9wCVWFokyimC3fjL+FawBH0yjgF4sV
         yiskjF0Iwr59Rp9SMoZwCl4QG52VzvjxcX6hCayWxg2bRd/WUplRzzjDFsa9dSrwOkJa
         vffDeT/nhlkAvIKorAIQ7VHYQZpQ7XKKZFQSYH+CuuBi029/aFnoNWqOFEjYw30STcZu
         FYjbMcfCUS9rQ9vdxdT4kx/prvkhrBU9eeEGm8tidZAwxgR05m5qRgwEWOxRgzSMkKgc
         juLkJJW5ND4LltNdkr/J6AZ3p+ODKgCoMH87yN4ELl1bmoqySWuyEJRIBLddZX0OsOsE
         zOuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893164; x=1796497964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sP0T5jBecrs7Ls7PNyPDAJBluNvKY7tw6XPUwjUNkJw=;
        b=eM7KVbjG/8Z8tJXC8GbOeoUAPDWf28yGAUlGSsVH6g7w6MFuolAehHAbnInlz/aUna
         Re7GDH+e9lG0IxZ/isKK2OD1qzDJOBeU1ymQhCPnrnB5N0O9QUxO25C/8wDtVmF6wX61
         TZgyrYg3qbUS4HIuKxISeYbN8pEItQsaokxMvv+VRjML5LJ9Q7D+zTVpcH4wJ2k7Jl2U
         97GAOeQ35aOjUDlObKvt1gz5wj236Y11YaPexfwGtd+a/8zw5GuCUT2PPkKzckPGnuaO
         ZRgYcglWNoShaj0BZKIIpgJcSRVw9xZQnMOnX9ccokUhy6oubpkr0R/Vze2yU2ocdb8f
         wUGQ==
X-Gm-Message-State: APuU4Z8ONciOcTGnd1MrAM980Hie+BRTuEsWG3O9YHp9on/WL4KLFk0V
	OpAZgenKz2wN64T2fscDFTIlKco22gCapygc5cdv84ntFapv274Dq7nVGooKiA==
X-Gm-Gg: AZFdTZdr61zZ8Y5sUc0iRFoCL6+nQHCltx+iQkORbnia3yWSfQIDL23EY1b7LBq4ra8
	4jNq/3GdyV+jw1P77cDZXO6UfG9nmj/l3N0WKOOOjLKEaamMos7aVbScWZVubFsEKWrR5QTO2nf
	6CPn5hPQqLUb7VkGDKxFeCo5gYpWb5tno1O78Di6j0o9Pz3OAxgiKXONOH2kvBmqSz65QlEILB0
	sjwVyRf59NPJWpDBcbt6muo8sA5+sBaiaziLM/OTkEiwHloBqysQzYQiyQht3bSDqr+RJNECeHQ
	+zl2vSXRlyVKsdiLHc6bXCkw3gyvUDYvoABrKnlCuxlQMedfDaLdOi9AAze1pBYcF9E1nLHaDv+
	OVjVqPwHIgHsFY/j4y3UuJqm9XN2vEkUFXXTvtvv0jE9qhbviR4oZHNZSOjThQK0N4LjLFN1RQ5
	83Ivq/WMmUlFDt0FjHaAqTUmRaYFU5isoGZHCPSqBMmv/zgvozqyFoKfrHQ+FrqzJTg6SE/iI8O
	xXO7NzLB5pRIDpnXl1ZILR3fibvDNnRuNNBU27y1ChVm4nnwftJ7j45eNAxBIXBVoC7Ekml+/EW
	ZcMw2gX4lemV1J3BBlvOrgN8KSn0kyB3WOYLnYkZy4JHWpMaJFsWQF4aoMVllOerN62inyZkCMH
	PX1MYIGZNsE512lGzCeQBXASZ+R6kD9xJEuEapHFT5f4cvL48h8Rplnw4
X-Received: by 2002:a17:907:a890:b0:c4c:b4fe:ca01 with SMTP id a640c23a62f3a-c513aad51b7mr2477215566b.37.1795893163757;
        Sat, 28 Nov 2026 11:12:43 -0800 (PST)
Received: from mbp-van-jochem-1.home.net (2a02-a457-b6dc-0-6041-c856-6a37-2062.fixed6.kpn.net. [2a02:a457:b6dc:0:6041:c856:6a37:2062])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm985957366b.64.2026.11.28.11.12.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:12:42 -0800 (PST)
From: John den Heijer <jdenheijer74@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: eugene.shalygin@gmail.com,
	linux@roeck-us.net
Subject: [RFC PATCH v2 3/3] hwmon: (asus-ec-sensors) add MAXIMUS XI HERO EXT thermistors
Date: Sat, 28 Nov 2026 20:12:25 +0100
Message-ID: <20261128191225.2990-4-jdenheijer74@gmail.com>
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

BIOS 2004 maps the three optional Fan Extension Card thermistors to EC
bank-0 registers 0x60, 0x61 and 0x62. Its getter writes 0x68=3D0x07
immediately before each read.

Reproduce that sequence only for the opted-in non-WiFi XI HERO and
return -ENODATA for firmware-invalid values. The bit-level meaning of
0x68 is not established.

Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
---
 drivers/hwmon/asus-ec-sensors.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensor=
s.c
index 45beba10f..09bfccf58 100644
--- a/drivers/hwmon/asus-ec-sensors.c
+++ b/drivers/hwmon/asus-ec-sensors.c
@@ -49,6 +49,8 @@ static bool enable_ext_fan;
 #define ASUS_EC_EXT_FAN_RPM_MIN	0xa5
 #define ASUS_EC_EXT_FAN_ENABLE_REGISTER	0xd4
 #define ASUS_EC_EXT_FAN_CHANNEL_REGISTER	0x89
+#define ASUS_EC_EXT_TEMP_PREPARE_REGISTER	0x68
+#define ASUS_EC_EXT_TEMP_PREPARE_VALUE	0x07
 #define SENSOR_LABEL_LEN	16
=20
 /*
@@ -413,6 +415,13 @@ static const struct ec_sensor_info sensors_family_inte=
l_300[] =3D {
 	[ec_sensor_temp_t_sensor] =3D
 		EC_SENSOR("T_Sensor", hwmon_temp, 1, 0x00, 0x3d),
 	[ec_sensor_temp_vrm] =3D EC_SENSOR("VRM", hwmon_temp, 1, 0x00, 0x3e),
+	/* BIOS 2004 properties 0x06030032, 0x06030034, 0x06030036 */
+	[ec_sensor_temp_sensor_extra_1] =3D
+		EC_SENSOR("EXT_Sensor1", hwmon_temp, 1, 0x00, 0x60),
+	[ec_sensor_temp_sensor_extra_2] =3D
+		EC_SENSOR("EXT_Sensor2", hwmon_temp, 1, 0x00, 0x61),
+	[ec_sensor_temp_sensor_extra_3] =3D
+		EC_SENSOR("EXT_Sensor3", hwmon_temp, 1, 0x00, 0x62),
 	[ec_sensor_fan_cpu_opt] =3D
 		EC_SENSOR("CPU_Opt", hwmon_fan, 2, 0x00, 0xb0),
 	[ec_sensor_fan_vrm_hs] =3D EC_SENSOR("VRM HS", hwmon_fan, 2, 0x00, 0xb2),
@@ -1409,6 +1418,15 @@ static int asus_ec_block_read(const struct device *d=
ev,
 				if (status)
 					goto restore_select;
 			}
+			/* BIOS 2004 performs this write before each EXT probe read. */
+			if (ec->ext_fan_enabled && !bank &&
+			    register_index(ec->registers[ireg]) >=3D 0x60 &&
+			    register_index(ec->registers[ireg]) <=3D 0x62) {
+				status =3D ec_write(ASUS_EC_EXT_TEMP_PREPARE_REGISTER,
+						  ASUS_EC_EXT_TEMP_PREPARE_VALUE);
+				if (status)
+					goto restore_select;
+			}
 			status =3D ec_read(register_index(ec->registers[ireg]),
 					 ec->read_buffer + ireg);
 			if (status)
@@ -1562,6 +1580,10 @@ static int asus_ec_hwmon_read(struct device *dev, en=
um hwmon_sensor_types type,
 	    ec_sensor <=3D ec_sensor_fan_ext_3 && value < ASUS_EC_EXT_FAN_RPM_MIN)
 		value =3D 0;
 	if (sensor_info->type =3D=3D hwmon_temp) {
+		if (state->ext_fan_enabled &&
+		    ec_sensor >=3D ec_sensor_temp_sensor_extra_1 &&
+		    ec_sensor <=3D ec_sensor_temp_sensor_extra_3 && value < -50)
+			return -ENODATA;
 		if ((environment_temp_sensors & BIT(ec_sensor)) &&
 		    is_blank_temperature_value(value))
 			return -ENODATA;
@@ -1663,7 +1685,10 @@ static int asus_ec_probe(struct platform_device *pde=
v)
 				   enable_ext_fan;
 	if (ec_data->ext_fan_enabled)
 		ec_data->sensor_mask |=3D SENSOR_FAN_EXT_1 |
-					SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3;
+					SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3 |
+					SENSOR_TEMP_SENSOR_EXTRA_1 |
+					SENSOR_TEMP_SENSOR_EXTRA_2 |
+					SENSOR_TEMP_SENSOR_EXTRA_3;
=20
 	switch (ec_data->board_info->family) {
 	case family_amd_400_series:
--=20
2.54.0 (Apple Git-157)

