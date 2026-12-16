Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453241;
	b=aakUZ3EUY2zrLLf/SLk+Ka760ozMZSPfgeK2jBlxhnw/qikw/9+4X//QwLrCEpMRYH/I
	 oxspxGh+S5DhnQ6+k1jKFfxAtPg7IVlsVHAWiTFpyMNZCeE7Ko5jcMZC3/8ttTVlJpaup
	 XI/xNb4ilSDR7w8IpxIs7rm4Vzz96Z4oURCzNl24YN/S5zLYPnBiGDYbcZSGIC12snxIV
	 oC6z2F6vSt6H+r/+yGPI0OHfYvceUodGdw7np+7evNyyrXF9wm7eSwHL4pkdCIx5Sd4TJ
	 ufQw9fAVL7IQxcpGoDMt0DTu1GdVlEYrWwd4XSFH+B63dL0HSa4v06BFK2OxIXa/vdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x+GhJKZxZXncpvSa4+O41WMfnDtRXCz2SPRVl3rW2Ts=;
	b=oyBGTWqPcofg0+8Ui/pdmn89+EhhijkSfHHrOfvfEA2Gx2bFjjF6fbrePof/4NL4uW9O
	 2Rr6lp3gTevmN5rYOLuVm9gAxhVsNw7j3Qtp5h686ZLBZeD/US+E2gC6h56y70PbYKMFl
	 X9acdeFWkiVWiPzJUMp93RlTJDyA478k3Q0RkUfg2cN5U+lzukwS5Dx91mGPA+b6BhMev
	 OhIkt3nvjNwra+GWlgazZkUJaQw99+GyscChVNZkLc2JFKL0a66qm9VPZrTz1hqIvsN1X
	 nTy+VBbqzydXBkdrH+EQ3ksXjpEQ4lXJruJlYiK6m8sy8OVHDNC1C5NWjz8gnRaKVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFibIqwU;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCB0606A332
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 20:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCB0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFibIqwU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so625895e9.3
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 12:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453238; x=1798058038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x+GhJKZxZXncpvSa4+O41WMfnDtRXCz2SPRVl3rW2Ts=;
        b=IFibIqwUyK0ssxN2jXjcnE/gANByK+rmFXeoPKdgDdLdwCGPVWE6DdFL6dBNIOF0mt
         h8qQfrm0I5edKr54RiEfjSDU7CKl1D897kET6P4kaLhLftJ6tOT5M4F9NzkgPDMnLIOF
         iyjxuglpphcLlMrc6KHZGLI0RFIsB55sEKB6zH5hPHDT25vqx1nb6r35aZQ85aTyx6Qe
         G2g+nWMcNrxVtpBBhPRK8mYnVmJQhCqniv+hNJ6aHekiUOne0qwm2BomzkdtPwTL+fTC
         lghJ0pwRdiasz2lE8i0wA7C1UKv8Q3l9IJ8OhR1dklvBtKg/TWjhiUuMKKmiS8VfpMia
         kfuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453238; x=1798058038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x+GhJKZxZXncpvSa4+O41WMfnDtRXCz2SPRVl3rW2Ts=;
        b=M/zY10N+Xv8J5al0SNb3y0vw0nKU73ZFK+B4FbsLKBBIKpk2nF+Ngjw0rNnXHilMjb
         XR4TSTy5/ELjlgNZKwnuASKsTIDALRvJwS4d+a3nIATzAmRmIUm/unhLu2ezFFKPPWQd
         KyP+BQZEfsoFxBTOHsai0tztNtG4UrW73fckuySm/vz2xkTikmB5HGWqr3WghA1QZ9y5
         svTTNhM5gPJruIIeUnq/kHtqAyc5zrKmfL916yfUCtROSbS0LdbuL625wdfRRaXpF6j9
         q//W/TA6dm4UvUAd6IUnsNO28y7cN9mG0OzZalrUvXlKLlSEgc+QkdQIq2Pt7O0Ot9aW
         WTZw==
X-Gm-Message-State: AB4q+uGhFHpo3Q45hDWO3sPUh710RDVz1FiDER+ZZSSUOsmT5HnMLcGF
	BZUVyYPc71O+qWEY6QIX04hLTjoCAlpzmzI6crhygDtSM1QM2AtNclO/
X-Gm-Gg: AZFdTZdwn9iWRdcrSHHchONnyEC+skFQfzUEVGlbnhc6Lfw8x7KPALvM8wuDrSDMb0e
	0TVij4jkXwS2mhO2SpOXZZATt5vTt/4OyhLPZ4fNv5WDI/A0rVAVDxgeBIkPfNFoA/L1TXYZexm
	8uVEiIqEzqmYjm4mJgLLnpb9/nSEgjlhHh7RaTwA3p29GwxaMFHDQBvkO0gz/ckbfn6dIfaaqrU
	1a6OerUG6zvIvLQImywHWPvtygKcs+sOT1tLh4LLKQLa82aPS5GbYgWtm+L2KkzmZVYdJM5+zPs
	PB/WHhQV6+HmrtZYYDm+pC70hu9GKQlfz8N7z2ZQFLibZkyYfofwvEK6YCSH2QninExCpUmmd1T
	zP08xVhaE6TiHLRhKUdhO16ABqzQak+KVg6gB7Iosb8I8FE8F9LeH4m4QNUSpombhfe9TaWypLX
	LEcArgwfngQ7i+/y/B8cUXgaUdqFP6+7H5sS3IpjWVfSuzKOkfiyYV9lTNwEnFhcknLYRDjpHtA
	ahGyfYxLhQnNMV2e1lqUHMRzA3LF9gNL2NVb51ncHvRVqSXSg4suqauNtJWibcsdFcViOu1xM5U
	yJiw4OSix6LFrhMkqE6tWC+miJ+3nTfCHuzPrA19HTNFm87O39ogH3UiL7k1VudYOXwWui6uJBr
	7E8cVG+TmwjIX1FurNNe2XmZz+K2boMo=
X-Received: by 2002:a05:600c:4ecb:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd934882d2mr67796015e9.2.1797453238377;
        Wed, 16 Dec 2026 12:33:58 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm7676556f8f.48.2026.12.16.12.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:33:57 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH 3/3] hwmon: (nct6683) Rely on the hwmon core for locking
Date: Wed, 16 Dec 2026 20:33:52 +0000
Message-ID: <20261216203352.18448-4-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216203352.18448-1-killallthehumans@gmail.com>
References: <20261216203352.18448-1-killallthehumans@gmail.com>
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
index a575e34e2e..f27e953210 100644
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
@@ -1159,9 +1147,7 @@ static int nct6687dr_auto_channels_temp_read(struct nct6683_data *data,
 	u32 src, channels = 0;
 	int i;
 
-	mutex_lock(&data->update_lock);
 	src = nct6687dr_src_read(data, ch);
-	mutex_unlock(&data->update_lock);
 
 	/* Bit n of the source register selects monitoring channel n */
 	for (i = 0; i < data->temp_num; i++) {
@@ -1244,32 +1230,26 @@ static int nct6687dr_auto_channels_temp_write(struct device *dev,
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
@@ -1290,9 +1270,9 @@ show_pwm_step_time(struct device *dev, struct device_attribute *attr,
 		reg = ch < 10 ? NCT6687DR_REG_STEP_UP(ch) :
 				NCT6687DR_REG_STEP_UP_SYS(ch);
 
-	mutex_lock(&data->update_lock);
+	hwmon_lock(dev);
 	val = nct6683_read(data, reg);
-	mutex_unlock(&data->update_lock);
+	hwmon_unlock(dev);
 
 	return sysfs_emit(buf, "%d\n", val * 100);
 }
@@ -1382,19 +1362,16 @@ static int nct6683_beep_read(struct nct6683_data *data, long *val)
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
@@ -1405,11 +1382,9 @@ static int nct6683_beep_write(struct nct6683_data *data, long val)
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
@@ -1419,9 +1394,8 @@ static int nct6683_beep_write(struct nct6683_data *data, long val)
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
@@ -1431,19 +1405,16 @@ static int nct6683_intrusion_read(struct nct6683_data *data, long *val)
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
@@ -1454,8 +1425,6 @@ static int nct6683_intrusion_write(struct nct6683_data *data, long val)
 	if (val != 0)
 		return -EINVAL;
 
-	mutex_lock(&data->update_lock);
-
 	/*
 	 * Use CR registers to clear caseopen status.
 	 * Caseopen is activ low, clear by writing 1 into the register.
@@ -1463,7 +1432,7 @@ static int nct6683_intrusion_write(struct nct6683_data *data, long val)
 
 	ret = superio_enter(data->sioreg);
 	if (ret)
-		goto error;
+		return ret;
 
 	superio_select(data->sioreg, NCT6683_LD_ACPI);
 	reg = superio_inb(data->sioreg, NCT6683_REG_CR_CASEOPEN);
@@ -1474,9 +1443,8 @@ static int nct6683_intrusion_write(struct nct6683_data *data, long val)
 	superio_exit(data->sioreg);
 
 	data->valid = false;	/* Force cache refresh */
-error:
-	mutex_unlock(&data->update_lock);
-	return ret;
+
+	return 0;
 }
 
 static int nct6683_read_in(struct nct6683_data *data, u32 attr, int channel,
@@ -1974,7 +1942,11 @@ static void nct6683_restore_fan_control(void *_dev)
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
@@ -1986,7 +1958,6 @@ static void nct6683_restore_fan_control(void *_dev)
 				break;
 		}
 	}
-	mutex_unlock(&data->update_lock);
 }
 
 static int nct6683_probe(struct platform_device *pdev)
@@ -2012,7 +1983,6 @@ static int nct6683_probe(struct platform_device *pdev)
 	data->kind = sio_data->kind;
 	data->sioreg = sio_data->sioreg;
 	data->addr = res->start;
-	mutex_init(&data->update_lock);
 	platform_set_drvdata(pdev, data);
 
 	data->customer_id = nct6683_read16(data, NCT6683_REG_CUSTOMER_ID);
@@ -2092,16 +2062,21 @@ static int nct6683_probe(struct platform_device *pdev)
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
@@ -2113,7 +2088,7 @@ static int nct6683_resume(struct device *dev)
 	unsigned long manual, set;
 	int ch, err;
 
-	mutex_lock(&data->update_lock);
+	hwmon_lock(data->hwmon_dev);
 
 	nct6683_write(data, NCT6683_HWM_CFG, data->hwm_cfg);
 
@@ -2166,7 +2141,7 @@ static int nct6683_resume(struct device *dev)
 out:
 	/* Force re-reading all values */
 	data->valid = false;
-	mutex_unlock(&data->update_lock);
+	hwmon_unlock(data->hwmon_dev);
 
 	return 0;
 }
-- 
2.53.0

