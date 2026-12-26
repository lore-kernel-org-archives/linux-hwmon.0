Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263891;
	b=yycan2COCLA7A03Ntgp6KkpzSqJ2i4xQ0ukYHjGa0tIr5ERJ5JHa0oLTgDEKMRh4KPrY
	 4m/0jkr4+rFJo4B2x3WEoaNCElulxmU35sxaaRfYnJKbZ5r7WTHDPW4ZV215SqQsP48mQ
	 mjDIKP45N3RIDo6bL6cqzSsnfbqVHhDpiRTp0W5k5kDA6Oibo8D7sHWHUodiL2f6DpKkq
	 1hpPwjt6b+yckAkVf8j+slHv+ZxkFyKfT4A5GdXSBzgl2IvS7iFVpO4sqcQjhfRc+GA6L
	 MUGV+0ZE49P3v4Zqm+FHwd6+WGrumna40u854Ei6Y4GN1PZLeHnQPgqAt/mEG2Af1vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BSDyEON61EElZK4AxJTd4nbXYbkLOqhI3W5KWvYAP1k=;
	b=uSUrs/O0t4fW1H0lSuLeJYFk+QcugqRjP/jwYhlWgXPpkciv82qOK05z+fE2kEiQ+/Fl
	 Ypg+4VDFQPqmlD2QHSVTmPmN5aXy26sKbJpViaK43qdT7/T8t8wBUSThNFd/szovydPS+
	 zNR0vnZ8FAg/ySYE33SwOI08GfMCq/PEooidyAas5w/12Hnguoyzd7wuCo1iIs46h3iwL
	 cVzJZnULPlBquq67el1cmEyYnaKg0cSe4DjrRrU9/+ZsafR9KUsyXA2dyCALldprzvbCi
	 y4shRMElgGCkX6EYeLpSRxmF4tQA/LGi7VLj8n0y9i5t1haCFjtd/4k1cycdwJQ9JWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVl20zQX;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A3F606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 26 Dec 2026 05:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVl20zQX
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso8220112eec.1
        for <linux-hwmon@vger.kernel.org>; Fri, 25 Dec 2026 21:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263890; x=1798868690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BSDyEON61EElZK4AxJTd4nbXYbkLOqhI3W5KWvYAP1k=;
        b=yVl20zQXwqn9wlkKFdwu1dnc3pJY+UaxVOOxvzxvNFPxVS+4b3yFqqzQ7bh6vYAcM9
         9RUWTUIaWBll2q2S1uKFtDTXIib3ZVk4x6ojb2fYsScy7T2NUxWsB04rpITpZFSJQjjB
         UFjVpjPtlxnxRwC3VkHrDPqQ2AJx84Y56NLZfflgfj46HecFxg/LFW3iyEeBE4Ow3h/4
         32hY3e1TC8j0w1AXl3AONQimW0BJP7fen4a80I85n3BASWae7xUN4uAWYYCGP+VicpyC
         1nK1ZRykWNREVSDaw4yJQQCnTBAw53Q/HgVWUDn40nqhhcNmRNijobLgPikTkml7a5yt
         C8XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263890; x=1798868690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BSDyEON61EElZK4AxJTd4nbXYbkLOqhI3W5KWvYAP1k=;
        b=jHZsUQ/u4RZUdv1GR7SrIRa9yDeckCE6fNuTPO36FCDg8nD/6Fy6XRuS48mC2kP6+h
         GO9chbqz9nuO0SP6HeVPvBmcD8gtz6XB0Tr0RabH50qqra+0tUINbJWPI7/igD+VmWdZ
         BewJWMqjphRjJIJANTfyI9zatjzUnYss+Law3cvRLVs53tL0tvr6AJvXwfMpTIFv4bFq
         YFFtLwEfi/TSiMfuvq1pqQVhwvIzOSPg68sEgRfxhEBvLXJ/ZAfjXEwSb3yZsiF6+dJy
         ptigQwFJG2Os5ewCw88CHu7vHJnNbHF9W75ESzLgNaqqkAe+Y8sxXMUqtxgxP1/ioUQS
         77cQ==
X-Gm-Message-State: AB4q+uH3n7oMp0TZchxsJ7jL5VCQvsadmorZDwGtEK+byC94vpXdpXbh
	PaEVxWNTqSSumwovUwjf/cvuJju4s5WVAnjNff/EmDe5SdI7unaqWq9tKICyq97Qw2c8Xg==
X-Gm-Gg: AZFdTZc0PjHI+vtKbNI/tzIarzA3i74xDsdsg8HU+5oow5u8aAIC+DkDIClF6AAf+QY
	FP6aAaKm4roGXFZGq0fdbr9x/veqghZf0cv6cW7o28n/32x6cR+5ejQludxIOrvMYUKq4URJO+l
	4YpjeIi22p/SOxVWbgrHu+7MUn8uKRoouTNmIJSBQeE7zGB6ypp8t2OmxefORqGrA7KhgFm/Aji
	DgPUskI2tj2fmI8YPv0a+Pya99csLhqNsvgFRKQGmMcAf1RLAd+04tviBTeCaFqiMetCJyDTh5x
	JaJcr+oaVZK4PtLQzuQr1Oz0Kag5MAbzFYa+OBnp+g/eYq1bReLfsFY7lRuEqQz//JWhpTSRVjg
	+PFSEisyBBnooD8quR2GN80qSkZWI0oG1yd44jmQFqZEQ/fuBDMPGTaHgF2w/CqY58ssEHz7YMY
	O6ekZku9c+oA6SXpK5+Fa7BJKECPdCBM9jXUlAlPHvAM0J552QoomA3n+FczWucxwBmdf9RYEdi
	dwIDcyj8de4OqewF4OeGum/oALxr8/BJeS8fY92VgnmzlZUkGZTXqXbnO3EmhYKiqLoIQmwyWTK
	A99X0o2db/aJYDSEa6ix0VXnjrdXTQTSguaed/xJqyQbCpC74lHYfNtnsOyLFFIpsGg3etf5vrT
	jdw5Cog00zbs=
X-Received: by 2002:a05:7301:6a05:b0:38d:176d:506d with SMTP id 5a478bee46e88-38d176d5e99mr11306058eec.31.1798263889548;
        Fri, 25 Dec 2026 21:44:49 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm21075797eec.2.2026.12.25.21.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:44:49 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux@roeck-us.net,
	tmyu0@nuvoton.com
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH] hwmon: (nct6694) Rely on subsystem locking
Date: Sat, 26 Dec 2026 05:44:46 +0000
Message-ID: <20261226054446.337054-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The hwmon core serializes the read and write callbacks for each
hwmon device. Once the NCT6694 hwmon device is registered, only
these callbacks access the shared report and message buffers and
the cached channel configuration.

Drop the redundant mutex from the voltage, temperature, fan and PWM
handlers. The MFD parent still serializes USB transfers between
child devices.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Built with W=1 on x86-64 (SMP, modular) and linux-next (UP, built-in).
Tested concurrent sysfs reads and writes for voltage, temperature,
fan and PWM channels in a two-vCPU QEMU guest with a mock MFD parent.
No overlapping calls to the mock transport were observed before or
after the change. Not tested on physical NCT6694 hardware.
 drivers/hwmon/nct6694-hwmon.c | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/drivers/hwmon/nct6694-hwmon.c b/drivers/hwmon/nct6694-hwmon.c
index 32f968676..eae1c2dc8 100644
--- a/drivers/hwmon/nct6694-hwmon.c
+++ b/drivers/hwmon/nct6694-hwmon.c
@@ -127,7 +127,6 @@ union __packed nct6694_hwmon_msg {
 
 struct nct6694_hwmon_data {
 	struct nct6694 *nct6694;
-	struct mutex lock;
 	struct nct6694_hwmon_control hwmon_en;
 	union nct6694_hwmon_rpt *rpt;
 	union nct6694_hwmon_msg *msg;
@@ -247,8 +246,6 @@ static int nct6694_in_read(struct device *dev, u32 attr, int channel,
 	unsigned char vin_en;
 	int ret;
 
-	guard(mutex)(&data->lock);
-
 	switch (attr) {
 	case hwmon_in_enable:
 		vin_en = data->hwmon_en.vin_en[(channel / 8)];
@@ -327,8 +324,6 @@ static int nct6694_temp_read(struct device *dev, u32 attr, int channel,
 	signed char temp_max;
 	int ret, temp_raw;
 
-	guard(mutex)(&data->lock);
-
 	switch (attr) {
 	case hwmon_temp_enable:
 		temp_en = data->hwmon_en.tin_en[channel / 8];
@@ -413,8 +408,6 @@ static int nct6694_fan_read(struct device *dev, u32 attr, int channel,
 	unsigned char fanin_en;
 	int ret;
 
-	guard(mutex)(&data->lock);
-
 	switch (attr) {
 	case hwmon_fan_enable:
 		fanin_en = data->hwmon_en.fin_en[channel / 8];
@@ -477,8 +470,6 @@ static int nct6694_pwm_read(struct device *dev, u32 attr, int channel,
 	unsigned char pwm_en;
 	int ret;
 
-	guard(mutex)(&data->lock);
-
 	switch (attr) {
 	case hwmon_pwm_enable:
 		pwm_en = data->hwmon_en.pwm_en[channel / 8];
@@ -515,8 +506,6 @@ static int nct6694_in_write(struct device *dev, u32 attr, int channel,
 	struct nct6694_cmd_header cmd_hd;
 	int ret;
 
-	guard(mutex)(&data->lock);
-
 	switch (attr) {
 	case hwmon_in_enable:
 		if (val == 0)
@@ -583,8 +572,6 @@ static int nct6694_temp_write(struct device *dev, u32 attr, int channel,
 	signed char temp_max;
 	int ret;
 
-	guard(mutex)(&data->lock);
-
 	switch (attr) {
 	case hwmon_temp_enable:
 		if (val == 0)
@@ -652,8 +639,6 @@ static int nct6694_fan_write(struct device *dev, u32 attr, int channel,
 	struct nct6694_cmd_header cmd_hd;
 	int ret;
 
-	guard(mutex)(&data->lock);
-
 	switch (attr) {
 	case hwmon_fan_enable:
 		if (val == 0)
@@ -701,8 +686,6 @@ static int nct6694_pwm_write(struct device *dev, u32 attr, int channel,
 	struct nct6694_cmd_header cmd_hd;
 	int ret;
 
-	guard(mutex)(&data->lock);
-
 	switch (attr) {
 	case hwmon_pwm_enable:
 		if (val == 0)
@@ -919,9 +902,6 @@ static int nct6694_hwmon_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data->nct6694 = nct6694;
-	ret = devm_mutex_init(&pdev->dev, &data->lock);
-	if (ret)
-		return ret;
 
 	ret = nct6694_hwmon_init(data);
 	if (ret)
-- 
2.47.3

