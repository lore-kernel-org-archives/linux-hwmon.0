Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963085;
	b=D72HDXdplXVtVmaUOMfQHbXEJmWdCQ79hrB/33ObZHbbYcTLn1kw579Pi/LOx7snZSb0
	 MoVq72yc5zXgL5qUxbsRle8a99Fq4idbq6x+F8OZFcB27TeOiG01S2ryg40ZzJ59nYk+6
	 WGtDwVGVL2LogDXyA1yGMfaIONn/1NfALGlK6F0QfqdmBYaTxmQfBTqf9pzpkBaM7zz04
	 KOSyXpcF/KKLGIrfOHldAPlCryV0QJTJ/Ba7rLCYKmPz5W1MsWMK3LeUY8iX9G0w9sbaq
	 1vn4j4d3+6Ph5ItOPYY2pRES/n3NgINDl59BTIDJBpmXEFf9NQMv/2nhUjoPQka2fbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iPPYeMjItYyZQ6tsdM7hloRoA40RvaOx0ZYbn87lgfk=;
	b=FFgQ2NfyWUidy7Vsvv4xI/yv3i24my6c0Gp5WjZ2l4szynxedeP6YRfEif6u1cL9SDZ8
	 fOeDWeFS3SU1CGpgSA5BV62SfuWNvxXR/rJ/AQny873IsBrfzB2TRdkJ1RPNfNpy7Xc5D
	 VxKz8BPl2aEZoHwMwKPDwg6yGAKOJiBdIzdEb/7K8CBQRlgiOr5m9ZnnxoIhQHnvuMEO8
	 3fTguqSZ/pCuHTEdMqjuDLX3ox36VsFE5dG2iitfeCdbyA3f8vMqz+Ry9Ox0FNVY16tYC
	 TXAwiWSWLJ0VAJJlzJe8KGkgHynLoHHmxvRQpDrDLYK5Vd90cOXjH8zQTUEqA7d7YwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OGFau/hE";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1121B606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 04:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1121B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGFau/hE
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so586349c88.0
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 20:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796963084; x=1797567884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPPYeMjItYyZQ6tsdM7hloRoA40RvaOx0ZYbn87lgfk=;
        b=OGFau/hEDB3kDcA56BLXwjyzwU76tmZ3eb6P9wo6Bd+KZB2eHI+1fjqo3E2aWjcyoF
         kADi6Tw2M3fUxATz0ZYJkNtp3u6n8q0RkbYq2fNehsKPKDIzv/l7ETXxgQLsZHbMPX49
         v517oL+QasFp02TQVfY33hMxbzVcQBC6NLJ03WjdBOcw7sDjVdPhoxUU24PWWEtTS8ox
         mY8h5WWMmli7AXM1/q9YvzbFXjhBVZIiSeWG9vpJ7TIDptIFCpLYt11g59O3hX13hkKy
         8ANHDTHwXoK7oV4755j23AAG0JbPWrYrMIvuR5olKCT4wDYNmz9BH/EsGOQMaO85vI+n
         +Aew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963084; x=1797567884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iPPYeMjItYyZQ6tsdM7hloRoA40RvaOx0ZYbn87lgfk=;
        b=cXtXVv3ETZBjUYwM78+IzlcJWhgpUrdzaPTEE7nzaYjqwfiwLY4wkDWBVgSHM5W3cD
         TlWWdpFv8jXeyOfJQ3922G/Ui2JBofKXpy+SuYc53ydn5XeyqHkV8sfysHIwLflNXY9s
         yq8aC4H6huQV/e0upqIm7i1JRz9tbbDIfdvA0Bf72acZFit39ymxXqENv9R39m2cj8mS
         /j0t0FjWSQETfbxBK0AkokrB0OZkmK1kgZdukLtLt1A5FV3h27x8CnD3v1o18djzQpzr
         b5iJWT50BEGBNKAWtBvjSG8vpXrxWQ0rwXFvVAvabWgX/jHdWzXPZyaeFEPJsQNirRCM
         FZKw==
X-Gm-Message-State: APuU4Z9jKUhjOlv1OTx2X4UN7ZhHX5gCb/L4Y/Qgvv5ASbODbqJKlI0i
	dGaqigS4A9nSj6P5oUm5BC3AoMegsfDZBHYMwbw8S0By9qK7V3cBN/a8Xr+x/Q==
X-Gm-Gg: AZFdTZfyyErmczbmMnUMNwaJNcEfaW/tyQIcqJLWF9IguMO1RiQ47y5Z9xP3BI0B1fo
	182OkDfwuL5iiuvdmMWdQX6uypofBiwANeby0iBkXAEpsGaaJXrFnI4Vhva6QIrkff6dB+mwe13
	6BM9HJIj4wwnzv6QiZWBIyowQ558zmoIZqKiWDtsylFYIp5mFgJY72FYAHOY+xBIIMVt24SmlO/
	VKZNG1d8sCtmdsTLCu0NjQcL7cKBEZGtpyUcileHdqkJtZoJ2k9TY9+QykDOEBXOK764E6cmJo5
	Qcgxaj71uJKPrpM3DIJ0f9V20cR9Z/ahWW+Hipj/TNTNItRiNaokasM89GThQfWLkVV+daFNfxF
	qlKZpeKPkgRHJEf2RMovII6bsc2DMtrOUjNyDuOAaBRMwZfE0YaQKN4YjsdD8wj6dcR2IhmEPTL
	UzbsSiUig83LGmzHMD7Y9R3g56K7ZfnMc8NVCRy7jEezaeHSD0OMD4fJEB8928g0VwNIOI5Zh9M
	gYpH5Xz5PG48NitW+FfaxumafpzhCHxhF8KUh2y7qI9jwpZ+kasT4jwHR5TwQJSOYrcfdCpnRIF
	LJBJMh7ggBuNgH3a8ITm5UmhmwQm1IC7HtJ/m7sOcrpuqiNVeUC9snR7+LtF6i295EYmbYS1TSd
	N9Q+QPaUBg3So1fg3eJYjEePhC13LkU2NmsOa4CY/ahG10xo0MSsjZGFB1V2LriWHPNmuRBjyC9
	eNVABD5CG468R9ockinLtvKkclMzFQc6rN0iJwP4OaUmnZsTRsYI0Lc6xL6yM=
X-Received: by 2002:a05:701a:cc08:10b0:1b6:19dc:e6fd with SMTP id a92af1059eb24-1b619dd076amr69211c88.13.1796963084091;
        Thu, 10 Dec 2026 20:24:44 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm1370765c88.14.2026.12.10.20.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:24:43 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Jean Delvare <jdelvare@suse.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 1/2] hwmon: (it87) Clamp limit values before converting them
Date: Thu, 10 Dec 2026 20:24:30 -0800
Message-ID: <20261211042431.787217-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211042431.787217-1-rosenp@gmail.com>
References: <20261211042431.787217-1-rosenp@gmail.com>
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

Writing a very large value to a voltage, temperature or 16-bit fan limit
attribute overflows the conversion to the register value, so the limit
ends up at the opposite end of its range:

  in0_max   <- 1000000000000000000    reads back 0
  temp1_max <- 9223372036854775807    reads back -128000
  temp1_min <- -9223372036854775808   reads back 127000
  fan1_min  <- 9223372036854775807    reads back 10

in_to_reg() multiplies the value by 10 before clamping it, and values
above LONG_MAX parsed by kstrtoul() turn negative when passed in as a
long. TEMP_TO_REG() adds or subtracts 500 before clamping, and
FAN16_TO_REG() multiplies the speed by 2 without clamping it at all,
unlike FAN_TO_REG().

Clamp the values to the range the registers can hold before doing the
arithmetic. Rounding of in-range values is unchanged.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/hwmon/it87.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 895b934616ad..a692b612d673 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -763,10 +763,12 @@ static int adc_lsb(const struct it87_data *data, int nr)
 	return lsb;
 }
 
-static u8 in_to_reg(const struct it87_data *data, int nr, long val)
+static u8 in_to_reg(const struct it87_data *data, int nr, unsigned long val)
 {
-	val = DIV_ROUND_CLOSEST(val * 10, adc_lsb(data, nr));
-	return clamp_val(val, 0, 255);
+	int lsb = adc_lsb(data, nr);
+
+	val = min(val, 255UL * lsb / 10);
+	return DIV_ROUND_CLOSEST(val * 10, lsb);
 }
 
 static int in_from_reg(const struct it87_data *data, int nr, int val)
@@ -786,6 +788,7 @@ static inline u16 FAN16_TO_REG(long rpm)
 {
 	if (rpm == 0)
 		return 0xffff;
+	rpm = clamp_val(rpm, 1, 1000000);
 	return clamp_val((1350000 + rpm) / (rpm * 2), 1, 0xfffe);
 }
 
@@ -795,8 +798,11 @@ static inline u16 FAN16_TO_REG(long rpm)
 #define FAN16_FROM_REG(val) ((val) == 0 ? -1 : (val) == 0xffff ? 0 : \
 			     1350000 / ((val) * 2))
 
-#define TEMP_TO_REG(val) (clamp_val(((val) < 0 ? (((val) - 500) / 1000) : \
-				    ((val) + 500) / 1000), -128, 127))
+static inline int TEMP_TO_REG(long val)
+{
+	return DIV_ROUND_CLOSEST(clamp_val(val, -128000, 127000), 1000);
+}
+
 #define TEMP_FROM_REG(val) ((val) * 1000)
 
 static u8 pwm_to_reg(const struct it87_data *data, long val)
-- 
2.56.1

