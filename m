Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184638;
	b=MixFKApEZwIOq+d2fM2xzTwgrsmEX5MFWgUIvRO1tSUr6l5MJ0PC73i4jk8nmSQsdpuq
	 7HZZP1mi9BmJvMa2DLho3DD50rAkFfRNF/Iu1Az9ZeLPSdtRJ9rLWtftFNqUac/mwDWVE
	 xSAghR8YkxWFgZONSpqiXyDv5jWYRCsxBFsVP0Q3sUBJFh2jQrpg4svmcJMc4Bso3ikjk
	 7qnXF31MkOZn6QHxbjXer1BevY04Lka80tKVTNf4DMbeLGu3mm0vHCLSozBNn6m9AVQON
	 4Tkcy2l2tt32V13f9GgrxL6+KDc8Ih3F3pC3kRdvhckQ8UbNSqgLQ03GpnF4VZpgpXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184638;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=fJZ+4S7z3M6GzYgkK/CNqpk+Hte+04JTL55luWgOWEc=;
	b=S5p2HG4M0AzpOvztzDO2OpYr5cQNQmj0mbYy50Gqa9kelb7gYTN4fwA+omDvmSd122bI
	 e919W6oDxvWWdXR9CsD5ONYgkgXWPQXZ2tFNMbNzcPB2o+EVsmlopa5bAjSG3T5hjn+xj
	 tztnbItD4PSLdnaeNfouhrrJKdA1ZA6HwkoQqqq/QRiAt2uXgYE4a2rEiopsmcF4t1fgj
	 qDJX+bJlXcFhBzt9pTwdmT40bcN5jSjNcNBNFF9KwHx4NejAfbdQ1QfHGx1S6NVlb98CN
	 PmbRkB1eFRPJ0a9sLKNrzEQDew0OA3cO7jFbWupAdKD60K2KCLiDcVXebAA+djUiCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=KAsid7+E;
	arc=none smtp.remote-ip=1.95.21.16
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B614F606A31F;
	Fri, 25 Dec 2026 07:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B614F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=KAsid7+E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=fJ
	Z+4S7z3M6GzYgkK/CNqpk+Hte+04JTL55luWgOWEc=; b=KAsid7+ESqr5zodJy+
	rsrKS3HANabMM7YJCz9q1Ve5qIXHEwNO1ZiMRsQGKqM/qF9V7jm9WdLbYz0wovOX
	3EVR2tp99tT6XkFSI6H6w+sYkvWtVEQvbvVdccBWLVSHaWYQMvdYeMuWPllKTlot
	r7oTzANsLn4bcnZrxic+P5hGw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgCHxUeBHi5rOatwCQ--.52898S4;
	Fri, 25 Dec 2026 15:43:07 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v5 3/3] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Date: Fri, 25 Dec 2026 15:42:50 +0800
Message-Id: <20261225074250.1915662-3-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074250.1915662-1-wenswang@yeah.net>
References: <20261225074131.1915454-1-wenswang@yeah.net>
 <20261225074250.1915662-1-wenswang@yeah.net>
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
X-CM-TRANSID:Mc8vCgCHxUeBHi5rOatwCQ--.52898S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFWfJr4rAr47tr4kGryUZFb_yoW5Aw18pF
	45Cw1Syr13X3WxArWjgFW8WF98Kwn7W39rKF4qka48uF13XryjvryUKFyqyrnFqr98XayS
	v3s3tay8Wan7tr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiNAsQtGsuHot6zAAA39

From: Wensheng Wang <wenswang@yeah.net>

The mpq8746 has same pmbus register with mpq8785, so adding
support for mpq8746 in mpq8785.c.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
v4 -> v5:
	Add mpq8746 to Kconfig

v3 -> v4:
    Add mpq8746 to mpq8785.rst

v1 -> v2:
	add support for mpq8746 in mpq8785.c

 Documentation/hwmon/mpq8785.rst | 1 +
 drivers/hwmon/pmbus/Kconfig     | 2 +-
 drivers/hwmon/pmbus/mpq8785.c   | 6 +++++-
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/mpq8785.rst b/Documentation/hwmon/mpq8785.rst
index bd522f262b4a..ffd85cd93010 100644
--- a/Documentation/hwmon/mpq8785.rst
+++ b/Documentation/hwmon/mpq8785.rst
@@ -7,6 +7,7 @@ Supported chips:
 
   * MPS MPM3695 family
   * MPS MPM82504
+  * MPS MPQ8746
   * MPS MPQ8785
 
     Prefix: 'mpq8785'
diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index f3395dfa3e0e..d07b75dd7e09 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -654,7 +654,7 @@ config SENSORS_MPQ8785
 	tristate "MPS MPQ8785"
 	help
 	  If you say yes here you get hardware monitoring functionality support
-	  for power management IC MPS MPQ8785.
+	  for power management IC MPS MPQ8746 and MPQ8785.
 
 	  This driver can also be built as a module. If so, the module will
 	  be called mpq8785.
diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index 002df320a371..241e28947fb5 100644
--- a/drivers/hwmon/pmbus/mpq8785.c
+++ b/drivers/hwmon/pmbus/mpq8785.c
@@ -15,12 +15,13 @@
 #define MPQ8785_VIN_OV_UNIT	8
 #define MPQ8785_IOUT_OC_UNIT	16
 
-enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
+enum chips { mpm3695, mpm3695_25, mpm82504, mpq8746, mpq8785 };
 
 static u16 voltage_scale_loop_max_val[] = {
 	[mpm3695] = GENMASK(9, 0),
 	[mpm3695_25] = GENMASK(11, 0),
 	[mpm82504] = GENMASK(9, 0),
+	[mpq8746] = GENMASK(10, 0),
 	[mpq8785] = GENMASK(10, 0),
 };
 
@@ -212,6 +213,7 @@ static const struct i2c_device_id mpq8785_id[] = {
 	{ .name = "mpm3695", .driver_data = mpm3695 },
 	{ .name = "mpm3695-25", .driver_data = mpm3695_25 },
 	{ .name = "mpm82504", .driver_data = mpm82504 },
+	{ .name = "mpq8746", .driver_data = mpq8746 },
 	{ .name = "mpq8785", .driver_data = mpq8785 },
 	{ }
 };
@@ -221,6 +223,7 @@ static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
 	{ .compatible = "mps,mpm3695", .data = (void *)mpm3695 },
 	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
 	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
+	{ .compatible = "mps,mpq8746", .data = (void *)mpq8746 },
 	{ .compatible = "mps,mpq8785", .data = (void *)mpq8785 },
 	{}
 };
@@ -253,6 +256,7 @@ static int mpq8785_probe(struct i2c_client *client)
 		info->R[PSC_VOLTAGE_OUT] = 2;
 		info->read_word_data = mpm82504_read_word_data;
 		break;
+	case mpq8746:
 	case mpq8785:
 		info->identify = mpq8785_identify;
 		info->read_byte_data = mpq8785_read_byte_data;
-- 
2.25.1

