Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258328;
	b=PCrA0fT82q6ADgNjbttHV/A8Yuc28qe/M4hAK+conFQ+NajaYmqffvnH/33d9aSDmJL6
	 3v45YVuNdSfTrOjfRJVmg/9z5RbIEbWeFEEnF8anSo6ZUDlvkOKdckNkJGMS1yH3mVTYI
	 ihQ/OOw0NlhFAFHJfwzFrTJWTgZbkDY/sPWBxYIObchHzuB0cF5VrhLwmZoSsjD4+riYD
	 DebT+yeN3XsRnOHm1tMNZ5UhmCU1U5obTJvnqEonXaKnKAvolkmy/W8oRHtSm7SYLMsia
	 le4ye7a7EUJaz0JVg+kitPrTZ1pDW+2MoTUw09uP0Ptb6I6XzcbnJKTsO5RuZuIL3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258328;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Jxgp/NbckaZA/qOqcTGKV2AhdqogWG3OEYIkkw0Br2E=;
	b=mLkPYUsALpnSQS9sGQq3e5pInqLWpxRPgULjgznk8sjGVi/tzalu3AHlvY/IFZ6wyeFa
	 CGu0x7+y3htf9Uo+HRlUSqt6RdVLM6FE0DzIWnpLcpRP5QlvOALCSZK/rDH35KAkwp453
	 Jb8rjL05bS3SBWAn8lCwDq2hl1ORSQ9LwZE3TQ7HUzRrVsNI4u02hZaD3zLtuvJEiE3xb
	 ZxlSDnVQ50XrTvPBpJ/5Horlg4DxtXTHu2sKMm6QcgmnCmt7EjFroubZAwVVvhqtMxoYL
	 0ahHoqsX/qVdt3aRev2mqIJaXENXn1oq9fna4H7vQvCV+LO7wFA1AfGOWwpJX/BcZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Yef9rvdE;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3607D606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3607D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Yef9rvdE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797258318; bh=Jxgp/NbckaZA/qOqcTGKV2AhdqogWG3OEYIkkw0Br2E=;
	h=From:To:Cc:Subject:Date;
	b=Yef9rvdEzgaxE06HEuypO0GG1O+dOf9MPHiTe2PjPueBNUlw5bZo4XqPsKGcOu9LV
	 YsKQ0efKsIjYuPiR3O/eFC8UQB0jbwQ852HfGnY48ZzzYVJxjYHDDtA5qsEJoeGpUa
	 tu9YWq4Kq1Oy8tIaFv2Z6St13gzrFsl3gWWD/3Eg=
Received: from server36.. ([2001:da8:b000:6213:2c68:3e71:7e23:672e])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 650062BE; Mon, 14 Dec 2026 22:25:16 +0800
X-QQ-mid: xmsmtpt1797258316txqe1dvlv
Message-ID: <tencent_E2A7AEF30B13FDA29FA66EA8251472BEE308@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznfFzUC1/xEoo+dLnVegGVnlI6BJGEPNHCzgBiKEUKF2Cw7XsDOd
	 LFT1Glv57QuSnWuYA/D3dIWY6yT3RLbn9juAFrUHa9Rt24EGTe6RwHHhmNVEBbLFfFUwy6k1/ZNb
	 9kvjP3T9JAioFxGoZmUEvobiEFWTa2xum8vvffg16mB+AEgPBkRa1EcgGM4EEotkt4QDlbpHeWeM
	 X0lAeUq+Ml5oj347+/6MV9AtPBoQaBZ1Xm8HBiVgk/cRkSEj1i5Yk67X148zjxwWnKMT8lYWZ3K2
	 wme7uqZZi/Pj4d5NKihl/xIRHxgnjiewQufNLGeyYs3+oB9SkiQJXMQaHqTG2NGMmHWyQ7PTfCOP
	 bIqy1wc04CwJQLNHZx7KqTzH8WMFeCsQ0rHtcOQYzG7LQ/BRbWQDavXtrwQm+emqZsYuiXO9Xczn
	 wVc0Tl0PeNkoRAH+MzaFi5if9druSZ8j9Uly37cMNvBUC2VPUKYkC/J3tk5X1YdkL0j3xqug3F25
	 bma1VeJdXcM7V83lVeFP3yV7nSwrQN8pQI7fI0lw2RQMS1R8oW1ZOobiP4K5Arpaam7U/8nK7BnH
	 X6fRQ2X/AT4pKoFrfzazylH9NTL3vIqL36vF0gQLjEbl8ekhAE7l9YrvCCMiUAixgugYhYLJSsek
	 1Dq1Tce/dzW3Q4mQKiNr4G6I394Z6eSunAF0WxecbQS8C6J3froQUc2luuwi+zkYIwr4BYmvcBbs
	 n1k72HsO8dfuISSX1aPzIKd8/H+QlGh85kgC5UPddW0EDs+cvqlqxtRRWoCi0xZB5bs3UqwOXAdJ
	 X5V4S3Wu5F5MMJ38/dTvipDM1HFL3C2rVhkl5jgrRboUOeb4AmIfmhjr5OGamMk7SnqtekxRdSse
	 JAmG+HREZBRJfJoW3dAMQ6P4nEEBSxweF12VQk96xMRJyVugEewD2QjzxouftQufEUFrHff4OnI4
	 ssCovCnjfj4ReWcPlBLbVrekMUECtVzzvv28eHMUjit9rlUWj80I9LU8A+dut4GPr1+J6CRJwOHk
	 q1fYHGzmzwgaIa8UqDVaKzjkvHqRS030WCux6fLCbnaE39EHeLJcbT1d9oRfw02LinN2fIf4zuUF
	 gn8bnmxCTzrSttymzAH7G/mVMpFQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Syh-Xiong <1850029304@qq.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] =?UTF-8?q?hwmon:=20=EF=BC=88adt7462)=20Handle=20TOCTOU=20?= =?UTF-8?q?in=20fan=5Fshow()?=
Date: Mon, 14 Dec 2026 22:25:13 +0800
X-OQ-MSGID: <20261214142513.125354-1-1850029304@qq.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fan_show() checks data->fan[attr->index] with FAN_DATA_VALID() and then
reads it again in FAN_PERIOD_TO_RPM(). Since adt7462_update_device()
releases data->lock before returning, a concurrent refresh can change
the value in between. If it becomes 0 after the check, the division in
FAN_PERIOD_TO_RPM() causes a divide error.

Read the value once into a local variable and use it for both the check
and the conversion.

Fixes: c0b4e3ab0c76 ("adt7462: new hwmon driver")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/hwmon/adt7462.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/adt7462.c b/drivers/hwmon/adt7462.c
index 6b22b17b89ac..6c4b8266a762 100644
--- a/drivers/hwmon/adt7462.c
+++ b/drivers/hwmon/adt7462.c
@@ -1040,13 +1040,15 @@ static ssize_t fan_show(struct device *dev, struct device_attribute *devattr,
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adt7462_data *data = adt7462_update_device(dev);
+	u16 fan;
 
+	fan = data->fan[attr->index];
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

