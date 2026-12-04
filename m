Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351001;
	b=E2+HtIAvDXXYR3izegx1QnNdsERF0FGtde2U90ZskdAh2knNIUdWQutXVLt95kmEUdna
	 Jw3UFWczQmOxxcyUHiXbKpKhdkDOy+OvCqdnufuCSvzBYw64R+Hgx5fLOnEWa3V8398m/
	 MbLUA5vagg9GQ1HHpqKdqnaLell8hjkYI8hiRmG/fcMizzmsxKJqg9s2eGuDseZCYLjcd
	 6cP6Xdw+2OkVdnbzZnSXkUjrMP/J0GLHV7tbk7s9FnsSShCXAvJJaUm2+zIv4tJrmC+PS
	 DSZrKDBhuMXhxcO5XAVzLJ1TKBdT3nT1BmZY2Gqdtegjv48UAl+mEAa7/A6tA6NOAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0EPLCdpUrkGcBniwN5sHkgXVjsFGcjpznoG9c6KgL6s=;
	b=gTLVeTHIBZxNFTR0ZHUuDs8WdaGc2i3ksdM64+vBCRqEVu1U6Zu6X0SqiGbVBgNBWBns
	 UTwoH1lrTzh+yOgzvC1wtyg7Xnstc4kAhzh3P0iHd6nwV8VQZ4kBlaygGAFElnALEFYQb
	 +asW/kUA53nW2rIv7qLNykwSjisaq7ATkMBwsY3q7EnPwwyIZUtPRD4URhtkbVrOitmLw
	 RQxi30I1apyLpiCCoA7EByGqa3R+IYlx/ttWd8XJgGHZS/E9fGINtxMSLbZ6DHR3WM6Qk
	 Rx5T/0tZBSWYmAG9yCQbE0oEYzTWlgY0iqDfd9RgyyIc32piyiwS8sKSV/sMQcZuXFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SsF5MnVz;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7023606A322
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 02:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7023606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SsF5MnVz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0E
	PLCdpUrkGcBniwN5sHkgXVjsFGcjpznoG9c6KgL6s=; b=SsF5MnVz5nAQj44Foz
	Oe1iy9kyN6yKKQM8oUY2XrILctXbu1vjHcArf3fxxSV2/RtaQ7EiuO3+DcQFQkrk
	50Mc2G7zJ+pxE7P+O43YVHKE+DB+gO+wF3vILlTYNqbfkmfy0/8dsEqudwklaXdM
	OG6e+Bn4yBbL6edrAkEpgycuU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDXn6_yIxJrVTrWLw--.30462S2;
	Fri, 04 Dec 2026 10:22:43 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: linux-hwmon@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengpeng Hou <hppiscas@163.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH] hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
Date: Fri,  4 Dec 2026 10:22:40 +0800
Message-ID: <179635096045.74470.14679551183623100373@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wDXn6_yIxJrVTrWLw--.30462S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFW5Zw4fGr4rWF4rZr4xWFg_yoW8urWfpa
	93GayFka18Jr4xWan8KF4a9F45G3WrC348CF18Cw4FvF1Yy3sFqr4DKryUAryDJF4fGwsr
	KrWUtw1FkFZxCrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZYFPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hNkLWsSI-NM2AAA3J

Both the Versatile Express regulator and hwmon drivers match the voltage
node. The hwmon driver is intended to expose voltage only when the
regulator driver is not configured; its current guard still claims
voltage when the regulator is modular.

Use IS_ENABLED for the voltage attributes and match entry. The other
hwmon sensors remain available.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 48ed88772446 ("hwmon: Versatile Express hwmon driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built vexpress-hwmon.o for arm64 with Clang 18 and W=1, with
SENSORS_VEXPRESS=m and REGULATOR_VEXPRESS=m. The arm,vexpress-volt
string was present before the change and absent afterwards;
arm,vexpress-temp remained present. No board was used.

 drivers/hwmon/vexpress-hwmon.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/vexpress-hwmon.c b/drivers/hwmon/vexpress-hwmon.c
index d38ac040eeee4ae529e034c86a17639e01c27a1f..a1da17c245712ca8aa6d148c98c31e850f6781c4 100644
--- a/drivers/hwmon/vexpress-hwmon.c
+++ b/drivers/hwmon/vexpress-hwmon.c
@@ -83,7 +83,7 @@ struct vexpress_hwmon_type {
 	const struct attribute_group **attr_groups;
 };
 
-#if !defined(CONFIG_REGULATOR_VEXPRESS)
+#if !IS_ENABLED(CONFIG_REGULATOR_VEXPRESS)
 static DEVICE_ATTR(in1_label, 0444, vexpress_hwmon_label_show, NULL);
 static SENSOR_DEVICE_ATTR_RO(in1_input, vexpress_hwmon_u32, 1000);
 static struct attribute *vexpress_hwmon_attrs_volt[] = {
@@ -181,7 +181,7 @@ static struct vexpress_hwmon_type vexpress_hwmon_energy = {
 };
 
 static const struct of_device_id vexpress_hwmon_of_match[] = {
-#if !defined(CONFIG_REGULATOR_VEXPRESS)
+#if !IS_ENABLED(CONFIG_REGULATOR_VEXPRESS)
 	{
 		.compatible = "arm,vexpress-volt",
 		.data = &vexpress_hwmon_volt,

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

