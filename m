Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891483;
	b=BZCepuLhViSSBna9mzTA9Y7J7RjSpUNqL4owXAGCmk0W7g5yJTwBd15XUesqvtoyg0Dg
	 2nUr4khqJPfVykGq2w7rvHcTh4tDXzAChopbToVJdgFB19qJQmilC7eiqn+ZL2zBYWBAg
	 b152pIgED00pEipmvztzNGz6xpTCQjQ2NtYaAnI+7YUuY/Lp+jBkqFS/QuJ5ELqp2+rL+
	 pRI0I/9fVqZeLz40Bcrc8DaxafY8RZxCwg6bYRv67VF9wIb3EkZrgcM7Pa9auIUdG/HQa
	 Fj8VjfqFKpblnDuGkxr1AbcQjOUIfDcBi3nZtVGeLFC6PPyiabKPzk5EvXLS2vppUxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891483;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=ahBcW0IEr1HiEEJNquYz5/6OVu4F+UsaliSOZ8fHyRs=;
	b=JrZI4fMtkclv0coB/QmkruAt7EAIYN6CdPBFp1HBYgCQRBR0IWLqgOBA8Ab4KW2/5ls/
	 /VGQ8OOM9zrDVb+ZBf1z2owY1O8tyYPxKhs+H9T7a4aUhuZC5R39Ky30/haXlSJbS34zQ
	 JIPDfjg3Ab3hCSZWSrni2o7Gay3snIMU1KhUiQI4MyuqMFhR+EsfnNH0FF/WnlrFFWzIE
	 c2O4hx0E48DncP+QmYvBUwZ0qt/El2WnzIY2pIcG7zYMskT9jeRuj23vASen9kg0YSvh7
	 PQrvjAOjjb+HHSCoXuhoZGvRw7v8etfN4GxhAYRvmeMcJ57KUxxbUbeYS8ZMm8GUCRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Gck4uOs5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D3A606A31A;
	Mon, 21 Dec 2026 22:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Gck4uOs5
ARC-Seal: i=1; a=rsa-sha256; t=1797891367; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=frg6VkYoKG1eqV9e20Si8F7aHGW2F0j/yYbmcBvBNE93s1mn5zA+b8KfWUEl9M7CCX0n8rj7Z0sm8VLVDxEAZ3yga0EwOdm6uFWn2s90ehcrWyVs9KXUHdGW7tkUojApwFwzvvzNC3/ENT0h+fXTW1NDvgDa33KK37PS6sPfvoM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797891367; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ahBcW0IEr1HiEEJNquYz5/6OVu4F+UsaliSOZ8fHyRs=; 
	b=mU9tTZsTKWxSbqQxzNPBirgy4x1kS27uCh/5plZrr6Okk3Re90l3npqPiSrV9sGkhvkOF/FyVwruRdUVPWOwONTItYfonsCZgDetWTFfmPf37KXz66qgBdlvWoZxYh02s6Qr6Dzesor7oPE4D15pcSbWy0khdDZZSvHFAlML0+M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=Gck4uOs5CnvdriydF6zylTqhmKbS7vvphF+HMFMBFKeWaiP3gsMyzRrBeFJ0LzC1p6T9KTbOHQrjL7apB0QFhTd8zO62Slaej0ffCqsS1H/2MgQ1Pso5imDDGP17Zicrebv9YSOWMEj35kveTAxlVoWHxdLIHYErekz3QqXMGqc=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=ahBcW0IEr1HiEEJNquYz5/6OVu4F+UsaliSOZ8fHyRs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797891366508978.5796372191269;
	Mon, 21 Dec 2026 14:16:06 -0800 (PST)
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
Subject: [PATCH v2 4/9] hwmon: (it87) Fix in5 and in6 limits on IT8696E
Date: Mon, 21 Dec 2026 14:15:37 -0800
Message-ID: <20261221221542.12374-5-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221221542.12374-1-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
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

Without a datasheet, it is not known what registers 0x3b and 0x3d, where
the low limits of in5 and in6 would be, are used for. Do not create
in5_min and in6_min on IT8696E, and do not write these registers.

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
 Documentation/hwmon/it87.rst |  3 +-
 drivers/hwmon/it87.c         | 54 ++++++++++++++++++++++++++++++------
 2 files changed, 48 insertions(+), 9 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index 8539dc66793a..452effc2d6f2 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -350,7 +350,8 @@ voltage inputs can measure voltages between 0 and 4.08 volts, with a resolution
 of 0.016 volt.  IT8603E, IT8721F/IT8758E and IT8728F can measure between 0 and
 3.06 volts, with a resolution of 0.012 volt.  IT8732F can measure between 0 and
 2.8 volts with a resolution of 0.0109 volt.  The battery voltage in8 does not
-have limit registers.
+have limit registers.  On the IT8696E, the maximum limits of in5 and in6 cannot
+be set higher than 1.524 volts, and these inputs have no minimum limits.
 
 On the IT8603E, IT8620E, IT8628E, IT8686E, IT8689E, IT8696E, IT8721F/IT8758E,
 IT8732F, IT8781F, IT8782F, and IT8783E/F, some voltage inputs are internal and
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 3590a85fb397..4cc2806777ec 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -787,6 +787,27 @@ static u8 in_to_reg(const struct it87_data *data, int nr, unsigned long val)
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
+/*
+ * On IT8696E, the low limits of in5 and in6 have no effect, and it is not known
+ * what the registers are used for.
+ */
+static bool in_has_low_limit(const struct it87_data *data, int nr)
+{
+	return !(data->type == it8696 && (nr == 5 || nr == 6));
+}
+
 static int in_from_reg(const struct it87_data *data, int nr, int val)
 {
 	return DIV_ROUND_CLOSEST(val * adc_lsb(data, nr), 10);
@@ -1233,6 +1254,7 @@ static ssize_t set_in(struct device *dev, struct device_attribute *attr,
 	int nr = sattr->nr;
 	unsigned long val;
 	int err;
+	u8 reg;
 
 	if (kstrtoul(buf, 10, &val) < 0)
 		return -EINVAL;
@@ -1241,7 +1263,11 @@ static ssize_t set_in(struct device *dev, struct device_attribute *attr,
 	if (err)
 		return err;
 
-	data->in[nr][index] = in_to_reg(data, nr, val);
+	reg = in_to_reg(data, nr, val);
+	/* Clamp the high limit (index 2) to what the chip supports */
+	if (index == 2)
+		reg = min(reg, in_high_limit_max(data, nr));
+	data->in[nr][index] = reg;
 	it87_write_value(data,
 			 index == 1 ? IT87_REG_VIN_MIN(nr)
 				    : IT87_REG_VIN_MAX(nr),
@@ -2520,6 +2546,9 @@ static umode_t it87_in_is_visible(struct kobject *kobj,
 	if (!(data->has_in & BIT(i)))
 		return 0;
 
+	if (a == 1 && !in_has_low_limit(data, i))
+		return 0;
+
 	if (a == 4 && !data->has_beep)
 		return 0;
 
@@ -3549,18 +3578,27 @@ static int __init it87_find(int sioaddr, unsigned short *address,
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
-		reg = it87_read_value(data, IT87_REG_VIN_MIN(i));
-		if (reg == 0xff)
-			it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
+		if (in_has_low_limit(data, i)) {
+			reg = it87_read_value(data, IT87_REG_VIN_MIN(i));
+			if (reg == 0xff)
+				it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
+		}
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

