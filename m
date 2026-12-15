Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324911;
	b=aC6wX9K70LV6X+dm2R40FLbgREUl2FBUalapFMrtg3M2KU4Dd2JAZ3QoOqjKIq7aDXop
	 CY/73eSWdfty4FzS0zY6TL9D+VRJZ+Fa2C8JWEpHgar1skUCsOmZ7/aP04dBkl136SFbj
	 djFadb3wZs4YsT/1tFZl2xvGxH49NW83VeYRr+N0IjXjjar0XBhgtcskCeE/Om66aU2lf
	 Un6UNT++hMQX13ovn6NgmPU+onHqlsBpMYlRPVjNcyBdwP2fnNgWhyExiBtVjghPnsbGk
	 6skwv1rLLOysDoVnjPTyPfcXb+hCaERU2VsM/G2zYwIhDGybExTkGMxD2iZarVUAvAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324911;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XQc3h/k979yv7beYyXWk9/byEJTRGdd7YbmiKSUczWo=;
	b=Wimze95szm5lp95l3qyeMG/amzy8TgVVKIlQjLiJAebb3voAJ1bRh206XcnTCpJGC/vO
	 6iH7MgQ/w28FxjOSenOgq/E8+AZNe5YKgiyghfj79z3E2TD2T6OvQ+Q6WfS57WOgAl87V
	 HdNhXbdQ73dTYmRBY9AbwCoIRvvBa4PR5cUcV0tWmSJWjuzwHT19/PGP/kDDGMLmFnYNd
	 ep5Tp4x2DvqP2u5dYC+YV/sjWxsOw50eyK/lDcod28SiTvwQuoQibnMhKbuXX47S5tl7x
	 GpsILO1L26s9vmYqbRU8Zs0zVRxMdjkxslduDn0Hp97oBj/u+gK5dhuGsI+1Uui806g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=T9Lfi8pq;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4199F606A321
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 08:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4199F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=T9Lfi8pq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797324899; bh=XQc3h/k979yv7beYyXWk9/byEJTRGdd7YbmiKSUczWo=;
	h=From:To:Cc:Subject:Date;
	b=T9Lfi8pqKCQLAmYKSC8SRt/a6gKHWftvFGCUY2/nYzYskv2Tj1QWietdOpZwvBDF4
	 CQxk4FIEq+31IoWtiqnfIWCS4LR1V94LcTtHSeBlNOf1/RT+ES8I4M58obvvTiF9g1
	 eakj9vUM/tkeY9kOyvkbkPBy5pcPtA1xxZkOxaR8=
Received: from server36.. ([2001:da8:b000:6213:2c68:3e71:7e23:672e])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id DB99A404; Tue, 15 Dec 2026 16:54:57 +0800
X-QQ-mid: xmsmtpt1797324897t79wxl15b
Message-ID: <tencent_A3757CA1B21FE693C44DA1C45FAE727CC805@qq.com>
X-QQ-XMAILINFO: N3aEmbx9zldad37mY7yx5yk82QBdiWTwmhePqApXo5JIgbNG1Q4AUya7LKdxMh
	 BjZwuUvA7ADg1Iqcq8isQPIb0JS9uO2tVmMEhBM6upj9eamOaKtEp3Exud55OGxs38dZjHtRC89G
	 LwDa5ScGHYi8HikzYxKkj8mP23KOwunBVchEh2+Lr0NkJODhYcTuVc7sLh8ZxE5xwqB29iBHFGbT
	 qrDV/0lLOCDZrEIuj/DkHGLt0BHq54b+E2lWVlf7w/rhl1CUaaTZlcbHM7K26OHVy0SWw3eH5qIr
	 t5czG0ADjokzVnD70bR1HVezPIbFUEe4whOv17vJ0nNKmg+ZvDzjb8eHw2gX2RpUmLLHM0S3fChb
	 +Py+jiInybVP8fsBdcijLyxJzguRaAaM31PJ0a4Jo84z+XSyrSiZUY2QAAhLr+df52mZJ1j4Wg1G
	 oTdfpxHlv/bfGULq29EdKuZpgvCJqze0n+H8+hUivYxGn9uw0JWAyfwNp022VbwTz2RzDSDrqP8A
	 k5AaukoAoEFul7Ma2lWx0NG+/1qIAWvOsJwbnjc4ohX97jrOR6uZVQ8kVH29pqbXBc4KlrYCWTDm
	 5hy98RBCki0JXAPt4HYJQ5ICTJ67yBxcQZ9Wj9p94Ka7w5etZn8Asw32JuzaJZ3ORgmQpBvP6/wy
	 UnSvphNSri0fsD2c7YoV77tyeL2BoibKfWZT04AR5rBduvkjgbpR2oFaIO2/3fQlrdf7KeefwKXi
	 lIAargeI5wvYT3wGc4rA8/3Bn1JwnIL/C/AXNi6RHr2fOgP0KFgaUdtsUwVNaL9+bvv28ShFUYSH
	 jP3W+c5BiRu5UlOy01cPNvnXXZaow55EbEdnlYWA+HsWXJhcL82XZYdGX9iJ1308nQoWkVqmdA4K
	 6cKmJ3z2FY+UT09cIOpS/MYOBGQ9PywxkqjYnqd3cl+toj8x/dg5OjuIxi48LrR5zmkzoVAx8Dwf
	 EJUojZ2qcjEMHUEKkBjQL+B/HFzosWSNxYtkzlgwCQZveuP0JBjUpE2XpxZbTZYJq2q3ZlOZ26pM
	 GZrI/PwJwHtSOLzYeMLsflXxUp7dB/0HFLMryDuoQr/f7kSO/k3ChtmuAhvyY0ECm2hVx2AKWHih
	 hHJfCUkAL68xLfq9w=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Syh-Xiong <1850029304@qq.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH v2] hwmon: (adt7462) Handle TOCTOU in fan_show()
Date: Tue, 15 Dec 2026 16:54:54 +0800
X-OQ-MSGID: <20261215085454.948716-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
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

fan_show() checks data->fan[attr->index] with FAN_DATA_VALID() and then
reads it again in FAN_PERIOD_TO_RPM(). Since adt7462_update_device()
releases data->lock before returning, a concurrent refresh can change
the value in between. If it becomes 0 after the check, the division in
FAN_PERIOD_TO_RPM() causes a divide error.

Copying the value into a plain local variable is not sufficient: the
compiler may still reload data->fan[attr->index], and the unsynchronized
accesses to data->fan[] and data->fan_enabled remain KCSAN data races.

Use READ_ONCE() in fan_show() to take a single snapshot of
data->fan[attr->index] and use that snapshot for both validation and
conversion. Mark the corresponding updates to data->fan[] and
data->fan_enabled in adt7462_update_device() with WRITE_ONCE(), and use
READ_ONCE() in fan_enabled() to match the readers. This prevents the
compiler from reloading or tearing the shared values and addresses the
data races.

Fixes: c0b4e3ab0c76 ("adt7462: new hwmon driver")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
Changes in v2:
  - Use READ_ONCE()/WRITE_ONCE() to take a single snapshot and mark the
    concurrent accesses instead of relying on a plain local copy.
---
---
 drivers/hwmon/adt7462.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/hwmon/adt7462.c b/drivers/hwmon/adt7462.c
index 6b22b17b89ac..931468415b12 100644
--- a/drivers/hwmon/adt7462.c
+++ b/drivers/hwmon/adt7462.c
@@ -694,11 +694,10 @@ static struct adt7462_data *adt7462_update_device(struct device *dev)
 	}
 
 	for (i = 0; i < ADT7462_FAN_COUNT; i++)
-		data->fan[i] = adt7462_read_word_data(client,
-						ADT7462_REG_FAN(i));
+		WRITE_ONCE(data->fan[i], adt7462_read_word_data(client, ADT7462_REG_FAN(i)));
 
-	data->fan_enabled = i2c_smbus_read_byte_data(client,
-					ADT7462_REG_FAN_ENABLE);
+	WRITE_ONCE(data->fan_enabled, i2c_smbus_read_byte_data(client,
+					ADT7462_REG_FAN_ENABLE));
 
 	for (i = 0; i < ADT7462_PWM_COUNT; i++)
 		data->pwm[i] = i2c_smbus_read_byte_data(client,
@@ -988,7 +987,7 @@ static ssize_t alarm_show(struct device *dev,
 
 static int fan_enabled(struct adt7462_data *data, int fan)
 {
-	return data->fan_enabled & (1 << fan);
+	return READ_ONCE(data->fan_enabled) & (1 << fan);
 }
 
 static ssize_t fan_min_show(struct device *dev,
@@ -1040,13 +1039,15 @@ static ssize_t fan_show(struct device *dev, struct device_attribute *devattr,
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adt7462_data *data = adt7462_update_device(dev);
+	u16 fan;
 
+	fan = READ_ONCE(data->fan[attr->index]);
 	if (!fan_enabled(data, attr->index) ||
-	    !FAN_DATA_VALID(data->fan[attr->index]))
+	    !FAN_DATA_VALID(fan))
 		return sprintf(buf, "0\n");
 
 	return sprintf(buf, "%d\n",
-		       FAN_PERIOD_TO_RPM(data->fan[attr->index]));
+		       FAN_PERIOD_TO_RPM(fan));
 }
 
 static ssize_t force_pwm_max_show(struct device *dev,
-- 
2.34.1

