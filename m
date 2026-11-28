Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795896739;
	b=lv1nYriVOhvjRFKDz3y4AvzNFNCNu5dcL3Jokzz82t40r5/GCKiUYF3CXWFP01zdOvKE
	 xsSGNZqfQo/PBPaUrrLFRt3TGcq9ILfrFYvinaEWlarj5ur0R6E1aUwyzCSzdIo75BG1k
	 m/Sk8GTXq3GdFLtwIXfeaxe+NTnC2p53/wDuBh7USqyXDV6JwRUlkggpErhuSfqE4u4Bk
	 vI+YNRpqHridbm7mhAFsrFLMoxq31klj/YZgV8iiEwnp5nBTDCasAla5u3tI07jU8XZSW
	 2G/6uJsEsMapCUOPVgyEpIAe/X1ioKiloAujczqlZAQKgLlYG5kSBa01p/NwhKUgJgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JNl77D3x1PNtCja68qBqFvhzZKcUthZPeclMZsnvqFI=;
	b=se2UEWNg4c1EybCYWR3Khg7FgjGeu9OkNweETl0H1IOvseWeXpVau8uR0wkoJ+FOU4BA
	 c8yToDD0R/Uc72Jtbn7khx9EDFN2XUSj0sBe8ulz+LJkgDaiP903euByDXoShrAGr9tR5
	 syNFuZbOdFouwQsh1CE4owraxzng7e5wMYR5/32i+Ajfx0Hfbg8pp0hbc4nHDNQNuCrie
	 x7hLXHBPclcvkIFvv6IMh9z5U5dnwnUwkRtQjbivnnLfwlJz+hOBdwqVRzON22nPY4I6W
	 MNTExBJX0DaniKknbzFScgwiCsE+6foKbBN0kIa0ji7M4WkuLDVFDFy4Pc9ovq/opjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfrMbzM4;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50BB606A325
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 20:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50BB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfrMbzM4
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso12125749a12.1
        for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 12:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795896737; x=1796501537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNl77D3x1PNtCja68qBqFvhzZKcUthZPeclMZsnvqFI=;
        b=AfrMbzM4B0k35t8/WDyETnJ4aiGC3jfdpU49yhIH2ozS96WAvODu1F/zXJiXxy1JRJ
         1fXUnO0sYb9ld+6i/XB8sBC7+TZQj9HU+3ikd5axOml9B3YW8Qp2zYxgKlnX9hhwQJvM
         BjHCDaF69jTsKNKx/ERVZRvRAMhI4KJ2+hPYoavCxAh7AHEKcVDoeZnrHzw0SpjDvjCd
         +OvWRJykqp2DIj8Ztb7vQfufpoimT860/vrocngjTDeEayZWdFGsfkAbL1Qq8WLYDqRK
         e8GzpjEFErZDQ2s/KWAPfJteS7QeW/vBg7Hgxvc98Vpsv4Vvxwj2sGuII8YrJZoS5ybX
         P3DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795896737; x=1796501537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JNl77D3x1PNtCja68qBqFvhzZKcUthZPeclMZsnvqFI=;
        b=GGcAJVjKXriMM47Uw4yDCMYJWswxHrHEeg/ECl+lvE86ibnHAYHi66hV5cobRcHSAR
         rfzCiC1LGh3wfYnP9185wEz0qvAAgi3JN1RFUEsMSEEzuZwnhXTkBOraFNm2oHefZuGU
         h7dfifch8AWmZQeCwijTBP9oAV0JbE0X7PeXaDX7fY/6DE7pzDaHgAg3bKSE7ZMjDdYh
         60vifLXQDCJLGGU4g/hwmOJXcV0a5qxQweAK13mxeZxgNR6Nwh/ZwHzo+V5lkW39Tzbi
         06Jc6m1YWStm4YUbO1w103neEqKlv9HoFJcf0ddSMtEk9+jEGuRLn1ZpBVF7ZiQpfPzM
         7PYw==
X-Gm-Message-State: APuU4Z+2YOP2YOzQO9P279MkzTRJ+3x+75g7IZuvlA3fO5Q/rBjC6nY5
	5icEEiWxC7pQlf7QXb+kOJ52DA02qEuGiP7y4BF2dJ12Jamq+rqDdeWLPxcZzg==
X-Gm-Gg: AZFdTZcCyZRBep8YYe7qEIgBd/M66pleHgDiQHII1dcOirp+JU4KK2as0XgwZPy5NzB
	KZox3bAZ2sPbh4wS7ZeakxH4kSx4vqUlJmo7cJEzT180GnmgKtV9s0aRvkpPd4XPMnA6DeybKeM
	wSZ3+45XU9LatzwL3BvZaPI0bnk6LlgUAz/X7PPeKObm+M97FqQ40wBDNJc1Q9K6kz4mqtjC4My
	6GMTRM1I4kWsm2AC1J2AbZYc1KW+ebaEKZIST/1Kz3kZ8QUEdQjyd+vaAuVc/WBwekkns9Hmf6S
	s0kOEDYIIrn017FKDcqL3hyCimq8kbe6kufkdZKkW73PuBBg2B6mBQmIOX8fPKs0qoEG6Wi7Muv
	prZSyRqc+q7rgYGlwSVqemVIfm9dxLgxiUSP0UjEARWCwHWu86/FyqCjKTSgRld0JAMzGIaVlTq
	AJQGBuwmyMITuxNbklpHvFGpOGlKurOmQP+2nhH4A7svv1/6mT0KA4tBQs3VdmRvgHJUtVkEokG
	qJnJ8rqasW3mbQwAclHJOJdaCcmassO5xVmRvFqBWnicYRFtjCt3IPE/RjHVZ3/i0e5GYWRKYZj
	zAM56fNJaNqX2JqC+aMDLmmGPQ4SNejYc+AdMrAnGXzO1Nq/XSkLwvpR57Vql366mnqad0zMc/z
	lmFbqR1MhNqa6NhqCdX07HUgSyY3TODBJJXbQBEQVUw+h8zBaGfTqL/ZX
X-Received: by 2002:a05:6402:548c:b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6bba807ccbfmr2157558a12.9.1795896737084;
        Sat, 28 Nov 2026 12:12:17 -0800 (PST)
Received: from mbp-van-jochem-1.home.net (2a02-a457-b6dc-0-64e1-3bb4-11f7-5522.fixed6.kpn.net. [2a02:a457:b6dc:0:64e1:3bb4:11f7:5522])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm12640243a12.31.2026.11.28.12.12.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 12:12:16 -0800 (PST)
From: John den Heijer <jdenheijer74@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: eugene.shalygin@gmail.com,
	linux@roeck-us.net
Subject: [RFC PATCH v3 3/3] hwmon: (asus-ec-sensors) add MAXIMUS XI HERO EXT thermistors
Date: Sat, 28 Nov 2026 21:09:52 +0100
Message-ID: <20261128200952.2935-4-jdenheijer74@gmail.com>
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
index d9a42b26c..2f2cc6ef3 100644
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
@@ -1411,6 +1420,15 @@ static int asus_ec_block_read(const struct device *d=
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
@@ -1564,6 +1582,10 @@ static int asus_ec_hwmon_read(struct device *dev, en=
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
@@ -1665,7 +1687,10 @@ static int asus_ec_probe(struct platform_device *pde=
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

