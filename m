Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845612;
	b=Sy7huiddbtVvL/LVVDL0XEBMJuP0pgq9Xy4OYfKtryp4uNoMXJpQ6vLR4LotLQ6oXsRq
	 qnhaynhz/RoPzk0qwbYmkHilIZtjpwSC8SVXfLz6M291DlPl+lEGfDS73nHj6A+3E3UFa
	 K11YD9/+bfehl4ENUfH5IHCqXjhUOZW1lAQarN0YeCdJnphvVmWdLIEUq3VVUlq7dpMnL
	 b4VRLRlDs1EXBGESdy9E3qBsLOYTvfAS7npuyKdiNcUlcirUoio1q6aeOd/TTxCsBX3yP
	 Ya8X4mtjNMkjZWTLNfMw3okjHhGef3wdWwYxAhk1/D21NSNk+MqcsJBsKUWvWUtEWeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845612;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=gU4cGUQRGpfrZPQNkKt8ogLINgMbjBYwPZKeqjoHrZs=;
	b=KMRa+MuaU37RdBireFGmzUkd0jGbHsnf/JQAJjX8fCrEbIcAVHoncKt/T/8ecdiMNS9m
	 ti4nMUicJ7d1LzFHxC26tFz8X5DLf6WhwdGx3bST+r+RUPH6YzqzMYiUFB5Jk10vBDdoD
	 6joBUq1AoY9pGTWmBdozBxg+aHVJsGMDi371FZHjlw3Gc5/InvbajNsRbcB7h10zLSZ6D
	 aRTbLX8kfUNRe1Rl7rnJvpFFFiGER5WTJbesflETrUBKg5hqWef13SkKEa5tjlNLLlqvq
	 3mkRZC/ABVXM1x8X4L7ZydtCYvoPLZIE+GAP1wVBJxWDgshq3PWAGNoxKwy3LWN5zlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=TClHrHEl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A44606A31A;
	Mon, 21 Dec 2026 09:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=TClHrHEl
ARC-Seal: i=1; a=rsa-sha256; t=1797845383; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=V8y9oxLvGBfoo8oXVcoAnUQyRPX2NizgcSoYOOQD12+sdrMiGKOxoh/Hs4SLoO0o0c+Ck8iZtUBT425iONG9EvOb5su/AhwYe8TdM1Y+58yxyFRWqyEX7WqaZ2mC3fTLqRJehwG2D2KKigVxl7Z5mi3hudJaQ/sb20oWmw58aaE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797845383; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=gU4cGUQRGpfrZPQNkKt8ogLINgMbjBYwPZKeqjoHrZs=; 
	b=iDl71xXTk9Q11jglB3jxIKlbOzN/LSl7uGv0Y/uOjdgkRhtbhfjWRHamQlljROxu3Se/9pfYPTFhyQmnDhG9CKriweTn1RHh4/PksuTYuKHkFbLpJHtypaA/voT5vdOjOQxSI15Rb999epBtcNWiJNW05rkT6RLgrPXFzERKpqQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=TClHrHEl1PB1aOeDCMrCjxL709yHwk9tFQYee6UX/oaiDvQyWYPsfMzbo5VaRfwBooP7cD14/44MOkb+1GjPgoyVxtIJ2RoA7U2tWXbbm5eWyv+uxaIkq4rRhIeOPGlwDZJZXD58vUdKA66ON+oVctbDszUUVyDk/lT6zySn9Sk=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=gU4cGUQRGpfrZPQNkKt8ogLINgMbjBYwPZKeqjoHrZs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797845382483928.5763927385352;
	Mon, 21 Dec 2026 01:29:42 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Guenter Roeck <linux@roeck-us.net>,
	Jean Delvare <jdelvare@suse.com>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Frank Crawford <frank@crawford.emu.id.au>,
	Brian Mak <brian@bmak.me>
Subject: [PATCH 4/9] hwmon: (it87) Fix in5 and in6 high limits on IT8696E
Date: Mon, 21 Dec 2026 01:28:24 -0800
Message-ID: <20261221092829.1053733-5-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092829.1053733-1-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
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
X-ZohoMailClient: External

On IT8696E, in5 and in6 always report an alarm with the default limits of
0 V and 3.06 V, even though the voltages are well within this range. The
same is seen in reports from users of the out-of-tree driver, on both AMD
[1] and Intel [2] boards.

High limit register values of 0x80 and above always trigger an alarm for
these two inputs. Tests on a Gigabyte Z890 AORUS ELITE WIFI7, with register
values of 66 for in5 and 101 for in6, show:

- High limits up to 127 work as expected.
- High limits of 128 and above always trigger an alarm, including the
  default of 255.
- Low limits have no effect. None of the values from 0 to 255 triggers an
  alarm.

The other voltage inputs do not report an alarm with a high limit of 255.

If the high limit of in5 or in6 is above 127, change it to 127, similar to
what is already done for high temperature limits set to 255. Also, restrict
high limits written by the user to 127, or 1.524 V, so that the alarms work
as expected.

A web search only found this problem on the IT8696E. Other chips, such as
the IT8688E and IT8689E, are reported with the same default limits and
without these alarms. Do not change the limits for other chips, since they
can have voltages above 1.524 V on these inputs. For example, in6 is
reported at 1.99 V on a board with the IT8689E [3].

[1] https://github.com/frankcrawford/it87/issues/60
[2] https://github.com/frankcrawford/it87/issues/74#issuecomment-6701998112
[3] https://github.com/frankcrawford/it87/issues/68

Signed-off-by: Brian Mak <brian@bmak.me>
---
 Documentation/hwmon/it87.rst |  3 ++-
 drivers/hwmon/it87.c         | 31 +++++++++++++++++++++++++++----
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index 8539dc66793a..9c456667a2ab 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -350,7 +350,8 @@ voltage inputs can measure voltages between 0 and 4.08 volts, with a resolution
 of 0.016 volt.  IT8603E, IT8721F/IT8758E and IT8728F can measure between 0 and
 3.06 volts, with a resolution of 0.012 volt.  IT8732F can measure between 0 and
 2.8 volts with a resolution of 0.0109 volt.  The battery voltage in8 does not
-have limit registers.
+have limit registers.  On the IT8696E, the maximum limits of in5 and in6 cannot
+be set higher than 1.524 volts, and their minimum limits have no effect.
 
 On the IT8603E, IT8620E, IT8628E, IT8686E, IT8689E, IT8696E, IT8721F/IT8758E,
 IT8732F, IT8781F, IT8782F, and IT8783E/F, some voltage inputs are internal and
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 3590a85fb397..0325eb5607d5 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -787,6 +787,18 @@ static u8 in_to_reg(const struct it87_data *data, int nr, unsigned long val)
 	return DIV_ROUND_CLOSEST(val * 10, lsb);
 }
 
+/*
+ * Highest usable value of the high limit register. On IT8696E, values of 0x80
+ * and above always trigger an alarm for in5 and in6, even if the voltage is
+ * below the limit.
+ */
+static u8 in_high_limit_max(const struct it87_data *data, int nr)
+{
+	if (data->type == it8696 && (nr == 5 || nr == 6))
+		return 0x7f;
+	return 0xff;
+}
+
 static int in_from_reg(const struct it87_data *data, int nr, int val)
 {
 	return DIV_ROUND_CLOSEST(val * adc_lsb(data, nr), 10);
@@ -1242,6 +1254,10 @@ static ssize_t set_in(struct device *dev, struct device_attribute *attr,
 		return err;
 
 	data->in[nr][index] = in_to_reg(data, nr, val);
+	/* Clamp the high limit (index 2) to what the chip supports */
+	if (index == 2)
+		data->in[nr][index] = min(data->in[nr][index],
+					  in_high_limit_max(data, nr));
 	it87_write_value(data,
 			 index == 1 ? IT87_REG_VIN_MIN(nr)
 				    : IT87_REG_VIN_MAX(nr),
@@ -3549,18 +3565,25 @@ static int __init it87_find(int sioaddr, unsigned short *address,
 /*
  * Some chips seem to have default value 0xff for all limit
  * registers. For low voltage limits it makes no sense and triggers
- * alarms, so change to 0 instead. For high temperature limits, it
- * means -1 degree C, which surprisingly doesn't trigger an alarm,
- * but is still confusing, so change to 127 degrees C.
+ * alarms, so change to 0 instead. High voltage limits above the usable
+ * range trigger alarms as well, so change to the highest usable value.
+ * For high temperature limits, it means -1 degree C, which surprisingly
+ * doesn't trigger an alarm, but is still confusing, so change to 127
+ * degrees C.
  */
 static void it87_check_limit_regs(struct it87_data *data)
 {
-	int i, reg;
+	int i, reg, high_max;
 
 	for (i = 0; i < NUM_VIN_LIMIT; i++) {
 		reg = it87_read_value(data, IT87_REG_VIN_MIN(i));
 		if (reg == 0xff)
 			it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
+
+		high_max = in_high_limit_max(data, i);
+		reg = it87_read_value(data, IT87_REG_VIN_MAX(i));
+		if (reg > high_max)
+			it87_write_value(data, IT87_REG_VIN_MAX(i), high_max);
 	}
 	for (i = 0; i < NUM_TEMP_LIMIT; i++) {
 		reg = it87_read_value(data, IT87_REG_TEMP_HIGH(i));
-- 
2.56.1

