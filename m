Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651586;
	b=upYYuR3prRn7njJHKGsqhFU6r46pzbUGFW7XzNMV5jOEpqPDoh5DhpqpGLNYz5wPiN9W
	 3h1aLkGzCLNO+s4IU2cfqVZ+pD6yaSeZAUbZ7EYnmZvf2iFBvvxl41wF6j3VI4BPzRibH
	 /iqJDxvNo18XBmwIzcXZDc6phJY5mcmEuY4+C4gHlFpmkCbtj0g8qK4y8zvxHCtHuABds
	 EYHxO0haGQ24C5Qulby8KyEeULDoFPtotgi8/sb2PUwGE0f+9Q6xVD6bvj5L46FYJZfDl
	 lV34Ol4kWuwl/Aj48WHyQe4bT4HuceyFqRa2aAKRk4Glx9zFmcb7wIamujdBM9bi6ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651586;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=SWHxeCMPMhgz7HUVKNMbDvQ70NB+FeOWjw0Gb2rbVpw=;
	b=G/W3L9xytJLidV5HCHrbDSeXeLSye/CzJsxPoZugQyJg6KeQavDyK+Y+hSgqXwGWbrhg
	 PcVIiEeBv7vLt/qqs97I82MQqz9FzPpMz2ezDcYlT2evmtzrPBfiBVJgdBYCo8wurnbOA
	 qU+JnuqSwtUPOPmXnlHxaMNMOmndSXGxkDp2bb9r7g4MPiOt4Er9aFmCiPpTb2AdIG6x+
	 /irtLksTWK2Wg7PRt97RQi96cu7XkdT73G0m8zkgaN7JP471PGUjobrIzWYzKcBEoNzMO
	 9IvtCFMApp/9A5yHJJgsy14S8CfBjDC3eh7WpfgLGDljHn39V7xTDOKHIGh044CHAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PWUNfMu8;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC4E606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 03:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC4E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PWUNfMu8
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id ebJLxOVnXX1kwelIPxLRS2; Sat, 19 Dec 2026 03:39:45 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id elIOxLjX2DPUgelIPxWfcE; Sat, 19 Dec 2026 03:39:45 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b25fc81
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=Awt_QX96AWq1m-DcRGUA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=SWHxeCMPMhgz7HUVKNMbDvQ70NB+FeOWjw0Gb2rbVpw=; b=PWUNfMu8kpqn
	EnXszIxVnxbzDbnonygj3P4MEpamikauWUiGSA5CP1tj2b8RHCaCBhl7aoQXjdx52CptC+Tl4Sefc
	EbVCRPpXJZIJ6VCO8S2L34bzoNFzRRhU6rw8YqboalI90btWdc0PadolHagsyZhp0K/iIYuUv+Nzx
	Bmrg/kA12aPizmimwi6R3Lfvq9vNn8L08bsK+UmSnER08AVGFdyWqe0FQF0fRTWgwXROCYzuDw477
	wASvzoVunK5oi6x846d9frfmtAIc0Y92GPqv/S5wXfHUWWPS8weClvJe3gt60W1450d+ILM+k8Bno
	3cdRXASAtMFShmof9Dtrtg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60404 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xelIO-000000016lS-1jhT;
	Sat, 19 Dec 2026 09:09:44 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Nuno Sa <nuno.sa@analog.com>,
	Radu Sabau <radu.sabau@analog.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 1/3] hwmon: (max31827) Use SMBus word transfers for regmap to support PEC
Date: Fri, 18 Dec 2026 19:39:37 -0800
Message-ID: <20261219033939.4045643-2-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261219033939.4045643-1-linux@roeck-us.net>
References: <20261219033939.4045643-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xelIO-000000016lS-1jhT
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60404
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 19
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCb2lSzyD1da9gcJb8RqQRnN2MPHk+Guqi4DTB9R9kDu8Mja2SJOgFwuH3qIc9VcKRODUJfSq1QqHu3aLUq5T0b3D/2urJJq+TYs4v7Iu1LQSgDvkeKX
 HNwwpYs9c8xNrRHc3a/mrvvXG94zx62GTypI4nghYoeRlMI/Xf7fVMQ8hf6WM3+eFvC0IwH8dobIv62kUu5at+c/8HrgRq4+7BU3gfAZookMrvoKgsCJ5hJr

The max31827 driver declares HWMON_C_PEC and checks for
I2C_FUNC_SMBUS_WORD_DATA, but initializes its regmap with
devm_regmap_init_i2c(). When the I2C adapter supports I2C_FUNC_I2C,
regmap_get_i2c_bus() selects the raw I2C regmap bus, which uses
i2c_transfer_buffer_flags() / i2c_transfer() and ignores
I2C_CLIENT_PEC.

This was previously hidden because max31827_info[] lists hwmon_chip at
index 1 rather than index 0, so the hwmon core never registered the pec
attribute. Once hwmon scans all hwmon_chip entries, PEC is exposed on
controllers supporting both I2C_FUNC_I2C and I2C_FUNC_SMBUS_PEC, where
raw I2C transfers fail to generate or validate PEC bytes.

Use custom regmap reg_read and reg_write callbacks backed by
i2c_smbus_read_word_swapped() and i2c_smbus_write_word_swapped() via
devm_regmap_init() so all register accesses go through the SMBus layer
(which supports both hardware and emulated PEC) while keeping the
existing big-endian wire order. Preserve PEC_EN in
max31827_init_client() if I2C_CLIENT_PEC is already set on the client,
register a devm cleanup action to disable PEC_EN and clear
I2C_CLIENT_PEC before vref is disabled on unbind so host and chip stay
in sync across power-cycled rebinds, and switch Kconfig from REGMAP_I2C
to REGMAP.

Fixes: 5124d9acf3af ("hwmon: (max31827) Add PEC support")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/Kconfig    |  2 +-
 drivers/hwmon/max31827.c | 44 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 37d8611932f1..f561ca001b8d 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1355,7 +1355,7 @@ config SENSORS_MAX31760
 config MAX31827
 	tristate "MAX31827 low-power temperature switch and similar devices"
 	depends on I2C
-	select REGMAP_I2C
+	select REGMAP
 	help
 	  If you say yes here you get support for MAX31827, MAX31828 and
 	  MAX31829 low-power temperature switches and sensors connected with I2C.
diff --git a/drivers/hwmon/max31827.c b/drivers/hwmon/max31827.c
index 5abf6d9229c6..05de44963637 100644
--- a/drivers/hwmon/max31827.c
+++ b/drivers/hwmon/max31827.c
@@ -104,10 +104,32 @@ struct max31827_state {
 	unsigned int update_interval;
 };
 
+static int max31827_reg_read(void *context, unsigned int reg, unsigned int *val)
+{
+	struct i2c_client *client = context;
+	int ret;
+
+	ret = i2c_smbus_read_word_swapped(client, reg);
+	if (ret < 0)
+		return ret;
+
+	*val = ret;
+	return 0;
+}
+
+static int max31827_reg_write(void *context, unsigned int reg, unsigned int val)
+{
+	struct i2c_client *client = context;
+
+	return i2c_smbus_write_word_swapped(client, reg, val);
+}
+
 static const struct regmap_config max31827_regmap = {
 	.reg_bits = 8,
 	.val_bits = 16,
 	.max_register = 0xA,
+	.reg_read = max31827_reg_read,
+	.reg_write = max31827_reg_write,
 };
 
 static int shutdown_write(struct max31827_state *st, unsigned int reg,
@@ -556,6 +578,9 @@ static int max31827_init_client(struct max31827_state *st,
 		}
 	}
 
+	if (to_i2c_client(dev)->flags & I2C_CLIENT_PEC)
+		res |= MAX31827_CONFIGURATION_PEC_EN_MASK;
+
 	return regmap_write(st->regmap, MAX31827_CONFIGURATION_REG, res);
 }
 
@@ -579,6 +604,19 @@ static const struct hwmon_chip_info max31827_chip_info = {
 	.info = max31827_info,
 };
 
+static void max31827_disable_pec(void *data)
+{
+	struct max31827_state *st = data;
+	struct i2c_client *client = to_i2c_client(regmap_get_device(st->regmap));
+
+	if (!(client->flags & I2C_CLIENT_PEC))
+		return;
+
+	regmap_update_bits(st->regmap, MAX31827_CONFIGURATION_REG,
+			   MAX31827_CONFIGURATION_PEC_EN_MASK, 0);
+	client->flags &= ~I2C_CLIENT_PEC;
+}
+
 static int max31827_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
@@ -593,7 +631,7 @@ static int max31827_probe(struct i2c_client *client)
 	if (!st)
 		return -ENOMEM;
 
-	st->regmap = devm_regmap_init_i2c(client, &max31827_regmap);
+	st->regmap = devm_regmap_init(dev, NULL, client, &max31827_regmap);
 	if (IS_ERR(st->regmap))
 		return dev_err_probe(dev, PTR_ERR(st->regmap),
 				     "Failed to allocate regmap.\n");
@@ -606,6 +644,10 @@ static int max31827_probe(struct i2c_client *client)
 	if (err)
 		return err;
 
+	err = devm_add_action_or_reset(dev, max31827_disable_pec, st);
+	if (err)
+		return err;
+
 	hwmon_dev = devm_hwmon_device_register_with_info(dev, client->name, st,
 							 &max31827_chip_info,
 							 max31827_groups);
-- 
2.45.2

