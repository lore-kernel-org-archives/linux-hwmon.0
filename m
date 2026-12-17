Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493396;
	b=EgXgcVCDzJhFjRzXdH4aTLwXk8R71ay/2lMAsDH+yb/P046TeNnJuF2L1ZCmnDPYbAzv
	 90qKpjn9ekSkzuqzMhdW4tY0f1LskQDiSHM466RlmsDpEUdmHPBPLEJkUZglp9JPkLrcv
	 Bz7WLBUAoWFl5nffPetwa9tsdNuArVhjA0LvBdEZFXptWjQu7BfMnv1Hwq9c2nb8PufGJ
	 biFatznTvTpd+t5PsUaC00vFf1rgujDtlQarmB8RIAIG237l6j6Zcqlm+TBqHgDq9HlVZ
	 C3W6kSvRwbI5iSJLP7ETYLihNCoxa1nQ2L4+IonYDBXc+VgtSKMs7NiTE0oOOtXhdrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bFBcY8QRclnnSGtx4O3rcIDMV4FCYMrJm10znrXjnZY=;
	b=p9a3qTploGPUaZXS30xl4JNKkGjUt8fWcQeuE4Mx/tyBHSc7HoFryixcYQJg/OpxpoDL
	 p7g5hePO5oVOl/etLl7CZmJg99DzjMerrTL9ChylNl+nKj3Rya0O1VXnlTwgZmrOvRYVD
	 +HhaN/z0WjTIR3bK+4oJXnpRx6NfetG7pdsq2YVM+V8Ei2BuMdjo4EvOcoeZlhHGIX5kd
	 GL8qEQ1jh9hzJdRO/xjwOIsM4BBHwrnrpgKtphiD5YPx4yldcKFeEFjmgJcNX/vqYRb60
	 nzSevPk7en03o5sdDRK6G+CNejCuqQdWxgnHVuKbyGbfU8i1QjuNfl0Tkm4B4leGtdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akPItaNs;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18279606A32D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 07:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18279606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akPItaNs
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so250064f8f.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 23:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493394; x=1798098194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFBcY8QRclnnSGtx4O3rcIDMV4FCYMrJm10znrXjnZY=;
        b=akPItaNslrDfZ4W1Nl9+jfFPFTBsB5RCTrl2o/1vuEMoJ2dBH5nydaqp1qee+XXu21
         CY+7SM+o37Pq5FGhAFMvsAq3KO7BmDTgG3Urh6+kT8v0Pn3dbCFql7lJ7kIGtjSlyLWE
         ry65VS5lGMW7iMeaT3S2O2J9mQGCErqUWXKqUOT3UuMQ9KTtiRlNN8rcG7FWqD07aSo0
         vb7d/vfndit5e2xHNxjEA4fE7Iv+16zBThPupTCmdxa/yQlTNV4xT8nXLnhuMIyp7NIh
         KprXBZ/A/uCPnOFQsRd/qchc7O3KH7j69Ijttd8tGsygwLBvNdxbSrZ1y4XGPHLKI7FJ
         QzlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493394; x=1798098194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bFBcY8QRclnnSGtx4O3rcIDMV4FCYMrJm10znrXjnZY=;
        b=lm7o1JeNlZFlRZ2kd236TzgXDn1e25jwPYRKXoxfWsSuKZvPCGabyRyF+nEW9WuptO
         oriL9Kn+Z8GruKNKIitbWDwS8ff9ElpfLsyT1H094dBPiX+nhaQrbWOKqqRoPJCMag2R
         lOi2t9zmWuv5wsjANAwit2uqPab/ZxfD1AZR4mxL3Tez1lvgjeuahpmuX88rDOqt85bf
         wRFqLNOtLGD4x+OEwG5MpwSTgscRmHMY1YAQuetr2/D9JzvnC3mPUgw8B4lCMpbW+DM+
         RIdDQc8zRZDaQRzJeGfyeu8TMwPuCL5K+gwY0jkGfHnwh7dRacmOR/Jpz5F0OIv20gdC
         ftLQ==
X-Gm-Message-State: AB4q+uH3ln/f/E+071nmZRu7MaybgavH8MhPqkW6mD+QyZp5U7hgyzsf
	WP1cKqStsLV2qZA74oxxmaQtmFWtmvtKrAstxO9WL1ZZPYHsCYm13Sa3EwBGbeBN
X-Gm-Gg: AZFdTZfZRX4FWdN3NzH9uhbo934D7r1e6Xw7wBfKhsJwfvqR0zBNig7P8gBFvAdyW2t
	I9Ote26K+QNg8iY3Xw9LDX6mgKiaivp5BrDNDZZ06uvWCGJScLPJPlKfa9IBj3I1Jze0NqN2EMx
	EAEh4MXUPL7xLhJoj0p4z3QIRtx5ehUyaO6Ef8/WApEWHwaay8CxR40mMSy5X5H5Pe9b2edPFsb
	tQzCH/skkOAcz5OduOdTMjzdDCgERwau7uYEpvkC4VtNc15PnVrodk5O14nrZ901hLfMpnaAwLc
	gtHAmKLba5FTIhT+zDOGErkeJmZJoAmbE735kiNlAsDFezQ5/N4Clwdv+fBH5hJkxW8JNCPbly0
	/qL/XNsA2ZzL421jhDG25z1QUY/0VVR2NDwh6kmi0ItzEfXJcK3XyvasbkSp/lAMYK5Kuh+Vur/
	eofTnTSTAVFGdPe0WaO61Z/fAqcIw5fTPiJ4wvuJuFdEPmSvZAGAPP6v7/0XzmS8SA/VkX+DVHh
	9MHsdI25ZGEdfAVfwrRvAKcGv05OE/A2J58RoknoyGh+fw59+O4H8xPpQG7EnUMviezr6XnHc2H
	a/j0l9/Y2bLFCAEFwkb72D8FTpnq6F2bQ2ja4yr6TG61euWIxWfulOW0+v12TL1tAX7ne7PWU63
	Kgd7Y0ztHjyZGsU2aOqDd+Aa9iSlYU+s=
X-Received: by 2002:a05:6000:4301:b0:4cc:56b4:20db with SMTP id ffacd0b85a97d-4ec1eae777emr1637606f8f.34.1797493394281;
        Wed, 16 Dec 2026 23:43:14 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm11463217f8f.38.2026.12.16.23.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:43:13 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH v2 3/3] hwmon: (nct6683) Rely on the hwmon core for locking
Date: Thu, 17 Dec 2026 07:42:42 +0000
Message-ID: <20261217074242.189824-4-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217074242.189824-1-killallthehumans@gmail.com>
References: <20261217074242.189824-1-killallthehumans@gmail.com>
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

The hwmon core serializes the attribute callbacks of drivers registered
with hwmon_device_register_with_info(), so the driver's update_lock is
redundant for all attributes registered through the hwmon core.

Drop update_lock. Use hwmon_lock() for the fan curve point and step time
attributes, which are in an extra attribute group and therefore not
serialized by the hwmon core, and for the suspend and resume callbacks.
Keep a pointer to the hwmon device for the latter.

nct6683_restore_fan_control() runs after the hwmon device has been
unregistered, so it no longer takes a lock: no attribute access can run
concurrently at that point, and PM callbacks are serialized against
driver removal.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---
 drivers/hwmon/nct6683.c | 109 ++++++++++++++++------------------------
 1 file changed, 42 insertions(+), 67 deletions(-)

diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index d3282d525f..ece73d1703 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -34,7 +34,6 @@
 #include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
-#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/string.h>
@@ -369,7 +368,6 @@ struct nct6683_data {
 	u8 in_index[NCT6683_NUM_REG_MON];
 	u8 in_src[NCT6683_NUM_REG_MON];
 
-	struct mutex update_lock;	/* used to protect sensor updates */
 	bool valid;			/* true if following fields are valid */
 	u64 last_updated;		/* In jiffies */
 
@@ -618,13 +616,12 @@ static void nct6683_update_pwm(struct device *dev)
 	}
 }
 
+/* Called with the hwmon lock held */
 static struct nct6683_data *nct6683_update_device(struct device *dev)
 {
 	struct nct6683_data *data = dev_get_drvdata(dev);
 	int i, j;
 
-	mutex_lock(&data->update_lock);
-
 	if (time_after64(get_jiffies_64(), data->last_updated + HZ) ||
 	    !data->valid) {
 		/* Measured voltages and limits */
@@ -670,7 +667,6 @@ static struct nct6683_data *nct6683_update_device(struct device *dev)
 		data->valid = true;
 	}
 
-	mutex_unlock(&data->update_lock);
 	return data;
 }
 
@@ -851,7 +847,6 @@ static int nct6683_set_pwm(struct nct6683_data *data, int ch, u8 val)
 {
 	int err;
 
-	mutex_lock(&data->update_lock);
 	/* The duty cycle can only be set in manual mode */
 	if (nct6683_pwm_manual(data, ch))
 		err = nct6683_fan_ctrl_update(data, ch, true, val);
@@ -862,7 +857,6 @@ static int nct6683_set_pwm(struct nct6683_data *data, int ch, u8 val)
 		data->pwm_manual |= BIT(ch);
 		data->pwm_cmd[ch] = val;
 	}
-	mutex_unlock(&data->update_lock);
 
 	return err;
 }
@@ -875,12 +869,10 @@ static int nct6683_pwm_write(struct nct6683_data *data, int ch, long val)
 	if (data->have_fan_ctrl & BIT(ch))
 		return nct6683_set_pwm(data, ch, val);
 
-	mutex_lock(&data->update_lock);
 	nct6683_write(data, NCT6683_REG_FAN_CFG_CTRL, NCT6683_FAN_CFG_REQ);
 	usleep_range(1000, 2000);
 	nct6683_write(data, NCT6683_REG_PWM_WRITE(ch), val);
 	nct6683_write(data, NCT6683_REG_FAN_CFG_CTRL, NCT6683_FAN_CFG_DONE);
-	mutex_unlock(&data->update_lock);
 
 	return 0;
 }
@@ -888,9 +880,7 @@ static int nct6683_pwm_write(struct nct6683_data *data, int ch, long val)
 static int nct6683_pwm_enable_read(struct nct6683_data *data, int ch,
 				   long *val)
 {
-	mutex_lock(&data->update_lock);
 	*val = nct6683_pwm_manual(data, ch) ? 1 : 2;
-	mutex_unlock(&data->update_lock);
 
 	return 0;
 }
@@ -906,7 +896,6 @@ static int nct6683_pwm_enable_write(struct nct6683_data *data, int ch,
 
 	manual = val == 1;
 
-	mutex_lock(&data->update_lock);
 	/*
 	 * Keep the current duty cycle when switching to manual mode. If the
 	 * fan is already in manual mode with a duty cycle to restore, keep
@@ -925,7 +914,6 @@ static int nct6683_pwm_enable_write(struct nct6683_data *data, int ch,
 			data->pwm_manual &= ~BIT(ch);
 		}
 	}
-	mutex_unlock(&data->update_lock);
 
 	return err;
 }
@@ -1039,7 +1027,7 @@ static int nct6687dr_curve_set_point(struct device *dev, int ch, int p,
 	struct nct6687dr_curve old, curve;
 	int err;
 
-	mutex_lock(&data->update_lock);
+	hwmon_lock(dev);
 
 	/* Do not touch a curve which is no longer supported */
 	if (!nct6687dr_curve_read(data, ch, &old) ||
@@ -1070,7 +1058,7 @@ static int nct6687dr_curve_set_point(struct device *dev, int ch, int p,
 	data->curve_set |= BIT(ch);
 	data->curve[ch] = curve;
 unlock:
-	mutex_unlock(&data->update_lock);
+	hwmon_unlock(dev);
 	return err;
 }
 
@@ -1084,9 +1072,9 @@ show_pwm_auto_point_temp(struct device *dev, struct device_attribute *attr,
 	u16 reg = NCT6687DR_REG_CURVE_TEMP(sattr->nr, sattr->index);
 	int val;
 
-	mutex_lock(&data->update_lock);
+	hwmon_lock(dev);
 	val = nct6683_read(data, reg);
-	mutex_unlock(&data->update_lock);
+	hwmon_unlock(dev);
 
 	return sysfs_emit(buf, "%d\n", val * 1000);
 }
@@ -1100,9 +1088,9 @@ show_pwm_auto_point_pwm(struct device *dev, struct device_attribute *attr,
 	u16 reg = NCT6687DR_REG_CURVE_OUT_LO(sattr->nr, sattr->index);
 	int val;
 
-	mutex_lock(&data->update_lock);
+	hwmon_lock(dev);
 	val = nct6683_read(data, reg);
-	mutex_unlock(&data->update_lock);
+	hwmon_unlock(dev);
 
 	return sysfs_emit(buf, "%d\n", val);
 }
@@ -1168,9 +1156,7 @@ static int nct6687dr_auto_channels_temp_read(struct nct6683_data *data,
 	u32 src, channels = 0;
 	int i;
 
-	mutex_lock(&data->update_lock);
 	src = nct6687dr_src_read(data, ch);
-	mutex_unlock(&data->update_lock);
 
 	/* Bit n of the source register selects monitoring channel n */
 	for (i = 0; i < num; i++) {
@@ -1253,32 +1239,26 @@ static int nct6687dr_auto_channels_temp_write(struct device *dev,
 	if (nct6687dr_src_temp(data, src) < 0)
 		return -EINVAL;
 
-	mutex_lock(&data->update_lock);
-
 	/* Do not touch a source which could not be selected again */
 	old = nct6687dr_src_read(data, ch);
-	if (nct6687dr_src_temp(data, old) < 0) {
-		err = -EBUSY;
-		goto unlock;
-	}
+	if (nct6687dr_src_temp(data, old) < 0)
+		return -EBUSY;
 
 	err = nct6687dr_src_apply(data, ch, src);
 	if (err) {
 		/* The EC does not respond, so do not try the old source */
 		if (err == -ETIMEDOUT)
-			goto unlock;
+			return err;
 		if (nct6687dr_src_apply(data, ch, old))
 			dev_err(dev, "Temperature source of pwm%d in unknown state\n",
 				ch + 1);
-		goto unlock;
+		return err;
 	}
 
 	data->src_set |= BIT(ch);
 	data->src[ch] = src;
-unlock:
-	mutex_unlock(&data->update_lock);
 
-	return err;
+	return 0;
 }
 
 /* Step times of the fan curves, read from the EC on each access */
@@ -1299,9 +1279,9 @@ show_pwm_step_time(struct device *dev, struct device_attribute *attr,
 		reg = ch < 10 ? NCT6687DR_REG_STEP_UP(ch) :
 				NCT6687DR_REG_STEP_UP_SYS(ch);
 
-	mutex_lock(&data->update_lock);
+	hwmon_lock(dev);
 	val = nct6683_read(data, reg);
-	mutex_unlock(&data->update_lock);
+	hwmon_unlock(dev);
 
 	return sysfs_emit(buf, "%d\n", val * 100);
 }
@@ -1391,19 +1371,16 @@ static int nct6683_beep_read(struct nct6683_data *data, long *val)
 	int ret;
 	u8 reg;
 
-	mutex_lock(&data->update_lock);
-
 	ret = superio_enter(data->sioreg);
 	if (ret)
-		goto error;
+		return ret;
 	superio_select(data->sioreg, NCT6683_LD_HWM);
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_BEEP);
 	superio_exit(data->sioreg);
 
 	*val = !!(reg & NCT6683_CR_BEEP_MASK);
-error:
-	mutex_unlock(&data->update_lock);
-	return ret;
+
+	return 0;
 }
 
 static int nct6683_beep_write(struct nct6683_data *data, long val)
@@ -1414,11 +1391,9 @@ static int nct6683_beep_write(struct nct6683_data *data, long val)
 	if (val != 0 && val != 1)
 		return -EINVAL;
 
-	mutex_lock(&data->update_lock);
-
 	ret = superio_enter(data->sioreg);
 	if (ret)
-		goto error;
+		return ret;
 
 	superio_select(data->sioreg, NCT6683_LD_HWM);
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_BEEP);
@@ -1428,9 +1403,8 @@ static int nct6683_beep_write(struct nct6683_data *data, long val)
 		reg &= ~NCT6683_CR_BEEP_MASK;
 	superio_outb(data->sioreg, NCT6683_REG_CR_BEEP, reg);
 	superio_exit(data->sioreg);
-error:
-	mutex_unlock(&data->update_lock);
-	return ret;
+
+	return 0;
 }
 
 /* Case open detection */
@@ -1440,19 +1414,16 @@ static int nct6683_intrusion_read(struct nct6683_data *data, long *val)
 	int ret;
 	u8 reg;
 
-	mutex_lock(&data->update_lock);
-
 	ret = superio_enter(data->sioreg);
 	if (ret)
-		goto error;
+		return ret;
 	superio_select(data->sioreg, NCT6683_LD_ACPI);
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_CASEOPEN);
 	superio_exit(data->sioreg);
 
 	*val = !(reg & NCT6683_CR_CASEOPEN_MASK);
-error:
-	mutex_unlock(&data->update_lock);
-	return ret;
+
+	return 0;
 }
 
 static int nct6683_intrusion_write(struct nct6683_data *data, long val)
@@ -1463,8 +1434,6 @@ static int nct6683_intrusion_write(struct nct6683_data *data, long val)
 	if (val != 0)
 		return -EINVAL;
 
-	mutex_lock(&data->update_lock);
-
 	/*
 	 * Use CR registers to clear caseopen status.
 	 * Caseopen is activ low, clear by writing 1 into the register.
@@ -1472,7 +1441,7 @@ static int nct6683_intrusion_write(struct nct6683_data *data, long val)
 
 	ret = superio_enter(data->sioreg);
 	if (ret)
-		goto error;
+		return ret;
 
 	superio_select(data->sioreg, NCT6683_LD_ACPI);
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_CASEOPEN);
@@ -1483,9 +1452,8 @@ static int nct6683_intrusion_write(struct nct6683_data *data, long val)
 	superio_exit(data->sioreg);
 
 	data->valid = false;	/* Force cache refresh */
-error:
-	mutex_unlock(&data->update_lock);
-	return ret;
+
+	return 0;
 }
 
 static int nct6683_read_in(struct nct6683_data *data, u32 attr, int channel,
@@ -1983,7 +1951,11 @@ static void nct6683_restore_fan_control(void *_dev)
 	unsigned long manual;
 	int ch, err;
 
-	mutex_lock(&data->update_lock);
+	/*
+	 * This runs after the hwmon device has been unregistered, so no
+	 * attribute access can run concurrently, and PM callbacks are
+	 * serialized against driver removal.
+	 */
 	manual = data->pwm_manual;
 	for_each_set_bit(ch, &manual, NCT6683_NUM_REG_FAN) {
 		err = nct6683_fan_ctrl_update(data, ch, false, -1);
@@ -1995,7 +1967,6 @@ static void nct6683_restore_fan_control(void *_dev)
 				break;
 		}
 	}
-	mutex_unlock(&data->update_lock);
 }
 
 static int nct6683_probe(struct platform_device *pdev)
@@ -2021,7 +1992,6 @@ static int nct6683_probe(struct platform_device *pdev)
 	data->kind = sio_data->kind;
 	data->sioreg = sio_data->sioreg;
 	data->addr = res->start;
-	mutex_init(&data->update_lock);
 	platform_set_drvdata(pdev, data);
 
 	data->customer_id = nct6683_read16(data, NCT6683_REG_CUSTOMER_ID);
@@ -2101,16 +2071,21 @@ static int nct6683_probe(struct platform_device *pdev)
 							 nct6683_device_names[data->kind],
 							 data, &data->chip_info,
 							 data->groups);
-	return PTR_ERR_OR_ZERO(hwmon_dev);
+	if (IS_ERR(hwmon_dev))
+		return PTR_ERR(hwmon_dev);
+
+	data->hwmon_dev = hwmon_dev;
+	return 0;
 }
 
 static int nct6683_suspend(struct device *dev)
 {
-	struct nct6683_data *data = nct6683_update_device(dev);
+	struct nct6683_data *data = dev_get_drvdata(dev);
 
-	mutex_lock(&data->update_lock);
+	hwmon_lock(data->hwmon_dev);
+	nct6683_update_device(dev);
 	data->hwm_cfg = nct6683_read(data, NCT6683_HWM_CFG);
-	mutex_unlock(&data->update_lock);
+	hwmon_unlock(data->hwmon_dev);
 
 	return 0;
 }
@@ -2122,7 +2097,7 @@ static int nct6683_resume(struct device *dev)
 	unsigned long manual, set;
 	int ch, err;
 
-	mutex_lock(&data->update_lock);
+	hwmon_lock(data->hwmon_dev);
 
 	nct6683_write(data, NCT6683_HWM_CFG, data->hwm_cfg);
 
@@ -2175,7 +2150,7 @@ static int nct6683_resume(struct device *dev)
 out:
 	/* Force re-reading all values */
 	data->valid = false;
-	mutex_unlock(&data->update_lock);
+	hwmon_unlock(data->hwmon_dev);
 
 	return 0;
 }
-- 
2.53.0

