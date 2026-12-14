Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259289;
	b=JbnE+qjAzQSZ58qDY2oCcdA/9jWa4mZvK+3X06wyTGe8e9+M+7rTcjwxKmn3lyqvKklw
	 6BbWkeJAQALVmGzTkdqMoSlp9Ef6i/bgTgg861HGkHR1+oey51eYzVTug0ZvScWkqpxxZ
	 6soStVUzINcqmbZ3nIj24SD1qoLGZdMSE0xYN/B9bs3Mn/qvPfCUmpBVNUuhHuiQJDGxe
	 mxiLwc8MLybR9Wa6xdSD1tkoWGtBbZsEI6XDJJ/gzqczk/iJ1xBq3u2ZQkx7p+PJRuVU5
	 fBiKd0tP5PCjrhslqjPvYMHGJw7ProSE3v7C2AfpZ9wkp3C9coRDHtJDJfMCx/PgcKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
	b=CJMR7Dsl7mRPMrwgQaif8F/MivlliqeCmnVQOzzHj6+N9yujbLk6qZMyrKpzODpupkDi
	 +nqC4V2bdkqaCevMz42Nhbkze/bhQRdhoIRqUrn2DNix+gN3TKbnhGINAJvduJhA9uLid
	 ClEAG+EDrPtkEW7X3oPu5YashSMGx+Sg5b6Uc9z0zsSvLOrZsbZucP8/M98emF198iznf
	 KzR+z7xk1JqH4E2HUVfiOolq5WdVu+gzWF9sCs6hi8pBm3xByhQluWlXAkzSA0sB2wNQS
	 1hDHRQhvLkclCaLvULtT3Use6nmhwzco5QDQHtPx9ajDg4OHkEbg1HyKHd6ilxYgG9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DbGIZqdI;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4ED606A32F
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DbGIZqdI
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2300946f8f.0
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 06:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259287; x=1797864087; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
        b=DbGIZqdIOUS6stDCTKJ6FqjolhLRRxCp5pnD52V8p/uAhjdoFDGT+K7Va+XZPGWWoS
         lYyIsmjGV0cVQwqZm184jZN/bWhDNLsiQT0x/ssWYbizgR/Zk3AoDEWqXmrw5b1cedx2
         KKeE+XuKSIEt43WCX/ArEXtQJjOuJ1DBvVzms/b/OGIh9xZsoYqoMS6uK44aSQziWkZ+
         y90KEeSRhhXFpWdDz2J4fhwUIzyz98UbvpZ4tmZv4peH6gQfeH13JzPpILmfWqG9lM//
         VIFH64tYNPCoeCE+OopsIO1bZ9juTIeRgY013w2Prx642eehqN8KjHTwG9X31BZ6WOJN
         3YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259287; x=1797864087;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
        b=x6y22VZ06Q/K13doFZPnPqoJykvOHwz7ospo6vXy/lFk1V6CsnE+5kWJx41RChMrew
         pGdTmG8QVBrpNlEBKOQ9qj9yvA28JNQFLRYQeualvSADhJ1VydSQAlDCCxKDnfI0VfCn
         zeP3AKJi5OE4UcAojg7oogOLZPTVFgNDhe7Cs7BLwur74Qldz/z9U+BSG5fCx4Puw+fQ
         yBLhHdqJEyaB8Y18DzT9P8QDBST6gmohs9UG+Q7XI7dCbkrTk33jsEUwg/90QYBdcqz5
         w//0VnzL14di+EpIAC5z4O2ik9YsnalzfecnoifYp8l6NzWAIqA56+j1Ny98IIy4kpig
         IyVQ==
X-Gm-Message-State: AB4q+uGDvAFp8W0HbbNmWzWYRyjeslZZlOlp3ZRJW/tDzIMrJe1XanmP
	q8O+RstFTuhGzknnVqEZ+dl+gq60SJzSmpz1fXipFT9CIqPpfaGViAhguqySDdvEAME=
X-Gm-Gg: AZFdTZfuLacavkd37pK8CDgoPXecoBp4Eg/9hG6bx0vwhpVdtCBM1y8/pbPufDA76iA
	x7qPZnvl9hS++rpCiLWFwxzQ3TXgke/Gg2heibkK/eOFPmJmf/Bai8l+J3wb6afA5bDi8wxN9sD
	Y6j8D/9VTYTJtdOzNBRMlgZrfV2DXvVr2hMe7xNQTT3oCUwZI5Bknxyr/1Qre11vx907u9YCWpC
	f4PHOTif4dpFW0vhZWy4G+nu2Cpim3hbLijbGkaJGsc+h8/W3jCcTH2jD4g5B9jMRrJJiHqKEF6
	jaHf0Di9sjKKWg2OLkQBp0INo5rNnk7DXSWLMgn9vnyQvRYyBPRyMsyvWbrtggCe5kH9Ha6qP+X
	xIF86IxD+hHAJcN1jxmT3L6km7gMdLbimvk4syqC/neqCicr4mvJRc0vRV+SvsSZt7opBVw61Bs
	TVpGqM9PpE+WoFMnDdJPp5bKuRHHP2AqSqCeJtA1exf0JIfL7IwYf2E0Jn2GKxZbozzUyvM+6Vc
	k0AXsw3u42Vez3+CQXOQj/dwLNLHDYNFHfgo1gDb5nS+zsrxlZ+ZSbDChKQPSMLybKP53WBMRqH
	MikxueYXYqr0Wi6/pV/1MAEolXknUMQ+ZjvwtwhdjHlUnTZBOpKE5RGGk47dCPUB07eEgyCvUZn
	7ENKkwH5zirDbuixaXAreSXHp2RpeWLb6GHI6RQ==
X-Received: by 2002:a05:6000:2907:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4e55a8ce702mr11207857f8f.14.1797259287293;
        Mon, 14 Dec 2026 06:41:27 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:26 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:03 +0100
Subject: [PATCH 08/10] hwmon: (pmbus/lm25066) Export LM5066Hx status
 registers to debugfs
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lm5066h-support-v1-8-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=3620;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=lhAtVSbScZ7NcHIL5yjFO/UGj+AaowXhRU/r8wpnmKE=;
 b=rR6EPhXSXE3EUMSq5HR6TT0IVv5bY2Ryp4YnVA6Gc/BUNPV7B0dxaDkhFiyG9ZgHnwaZQ4Vd0
 HrEQa3v0Z2zAtc1keCqZOhAbhUpCr8iN8o6Mo0jeEaotAblm8ctONlU
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

Besides STATUS_MFR_SPECIFIC, which the PMBus core already exports as
status0_mfr, the LM5066Hx reports a second manufacturer specific status
word covering the watchdog, short circuit, VIN transient, EEPROM
programming, retry recovery and initialisation events, and a diagnostic
word which collects all fault and warning bits in a single transaction.

None of these map to a standard hwmon alarm, so export them as debugfs
attributes next to the ones the core creates.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 70 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 8f0fba02fe46..1100d30fdcea 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -9,6 +9,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/debugfs.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/init.h>
@@ -60,9 +61,11 @@ enum chips { lm25056, lm25066, lm5064, lm5066, lm5066i, lm5066h };
 #define LM5066H_READ_TEMP_PEAK		0xc8
 #define LM5066H_DEVICE_SETUP1		0xcc
 #define LM5066H_READ_VAUX_AVG		0xd9
+#define LM5066H_DIAGNOSTIC_WORD		0xe1
 #define LM5066H_PK_MIN_AVG		0xe9
 #define LM5066H_ADC_CONFIG_2		0xee
 #define LM5066H_DEVICE_SETUP2		0xef
+#define LM5066H_STATUS_MFR_SPECIFIC_2	0xf3
 
 /*
  * DEVICE_SETUP1 uses the same current limit setting and current limit
@@ -1061,6 +1064,64 @@ static int lm5066h_setup(struct i2c_client *client, struct lm25066_data *data)
 	return 0;
 }
 
+struct lm5066h_debugfs_entry {
+	struct i2c_client *client;
+	u8 reg;
+};
+
+struct lm5066h_debugfs_reg {
+	const char *name;
+	u8 reg;
+};
+
+static int lm5066h_debugfs_get_word(void *data, u64 *val)
+{
+	struct lm5066h_debugfs_entry *entry = data;
+	int ret;
+
+	scoped_guard(pmbus_lock, entry->client)
+		ret = pmbus_read_word_data(entry->client, 0, 0xff, entry->reg);
+	if (ret < 0)
+		return ret;
+
+	*val = ret;
+
+	return 0;
+}
+DEFINE_DEBUGFS_ATTRIBUTE(lm5066h_debugfs_word_ro_ops, lm5066h_debugfs_get_word,
+			 NULL, "0x%04llx\n");
+
+/*
+ * Manufacturer specific status words. STATUS_MFR_SPECIFIC is already exported
+ * by the PMBus core as status0_mfr.
+ */
+static const struct lm5066h_debugfs_reg lm5066h_debugfs_status[] = {
+	{ "diagnostic_word", LM5066H_DIAGNOSTIC_WORD },
+	{ "status_mfr_2", LM5066H_STATUS_MFR_SPECIFIC_2 },
+};
+
+static void lm5066h_init_debugfs(struct i2c_client *client)
+{
+	struct dentry *dir = pmbus_get_debugfs_dir(client);
+	struct lm5066h_debugfs_entry *entries;
+	int i;
+
+	if (!dir)
+		return;
+
+	entries = devm_kzalloc_objs(&client->dev, *entries,
+				    ARRAY_SIZE(lm5066h_debugfs_status));
+	if (!entries)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(lm5066h_debugfs_status); i++) {
+		entries[i].client = client;
+		entries[i].reg = lm5066h_debugfs_status[i].reg;
+		debugfs_create_file(lm5066h_debugfs_status[i].name, 0444, dir,
+				    &entries[i], &lm5066h_debugfs_word_ro_ops);
+	}
+}
+
 static int lm25066_probe(struct i2c_client *client)
 {
 	struct pmbus_driver_info *info;
@@ -1117,7 +1178,14 @@ static int lm25066_probe(struct i2c_client *client)
 	}
 #endif
 
-	return pmbus_do_probe(client, info);
+	ret = pmbus_do_probe(client, info);
+	if (ret)
+		return ret;
+
+	if (data->id == lm5066h)
+		lm5066h_init_debugfs(client);
+
+	return 0;
 }
 
 /* This is the driver that will be inserted */

-- 
2.43.0

