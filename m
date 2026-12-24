Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082865;
	b=TCP1ZUXhn7VpXCN0z3C4MnnyizxNBLhpBj21ejanVkqR6nxFERcKyREP/Nt07IY4p/W9
	 7u4p3+O6vITtD7Gou06i3V3TPDedBvk293M7CFJ4xLwRgzReEn1+31E6HYtmSL7a5GEu8
	 pneTljid6BKTACgkZX3FZdAU9njx3ffr9MJA+3baxbQy0PQKnTWi5defrOE0zQdeG+OFs
	 bAPHJdQcFG1aQH2a6lw5+c5Wy1nlpYtnPDCmemT5zW8b/4iAG/LMaRhx/Sc8PmTMMlW5Z
	 hXk4rbX0bXccmANTjqFJ8KPRnZOg5B/eknA0O3z/Ff3XiQCuuAa3ozFXM1leDMpAERQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082865;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=bzx4PqII7sRdZsSeSGwK/kDhFMiIl64k3wwOzTzZnN0=;
	b=dO96JlH77+yKBxXYdE2oAX4HRegFLv0qSHfh2nLsfIccOu8hM5bWxae4SdUCbHDqDt+4
	 oe8ztIqdhaWeeAwlvuHLKcWO9JO8bEEw9CbQK2UMW+76qYaaHADs5qlwywJD2mfVK5R+E
	 GgUEy5vsQvVUASLsPMu3OXfJDlwHUueg5Db+YCcJ0zOfN7WgvGgG/9ETyREdMspRjSNnZ
	 eX8EdRjnc7bLFnCR+R7nYP7a5Z/Xv6H6i394apj+ZoMsPmmOULL7tjNcCCCAyBgau7gP8
	 SMIRoRhdk+EO6YC0408r8HpRmSF70BI7c6x2voVAlrGdaxQRp1GvVPR8FuC+/kTP+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=cF9M958J;
	arc=none smtp.remote-ip=220.197.32.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A33C606A31A;
	Thu, 24 Dec 2026 03:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A33C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=cF9M958J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=bz
	x4PqII7sRdZsSeSGwK/kDhFMiIl64k3wwOzTzZnN0=; b=cF9M958J8dn5piK/2h
	1qZElIkNHugfXwgGEdajCs46E55qfILuPwsGwlStfsE3inCXqvmRFgosr7oBJOM+
	2trxTEFQ3TvjmSLfrozOdCq0jLaSKg0fsmsR4FwGx7KWWijJKurUA/ITCaPKxsNU
	hG9r8LQMJvw3G+Karg57zVbZI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgD3X9X9kCxru3Y1Bw--.28440S4;
	Thu, 24 Dec 2026 11:26:59 +0800 (CST)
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
Subject: [PATCH v4 3/3] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Date: Thu, 24 Dec 2026 11:26:51 +0800
Message-Id: <20261224032651.1906296-3-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224032651.1906296-1-wenswang@yeah.net>
References: <20261224032542.1906112-1-wenswang@yeah.net>
 <20261224032651.1906296-1-wenswang@yeah.net>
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
X-CM-TRANSID:Ms8vCgD3X9X9kCxru3Y1Bw--.28440S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4kZFykJr1kKr4DJw1xGrg_yoW8Kw4rpF
	45Cw4Sqr13X3WUArWjgrW8XF9xJw1xW34DKF4DKa48uFnxXry0vry0qFyqyr12qFyFqay2
	vwn2yayUZanrtr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiIgNK7msskQMZvgAA33

From: Wensheng Wang <wenswang@yeah.net>

The mpq8746 has same pmbus register with mpq8785, so adding
support for mpq8746 in mpq8785.c.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
v3 -> v4:
    Add mpq8746 to mpq8785.rst

v1 -> v2:
	add support for mpq8746 in mpq8785.c

 Documentation/hwmon/mpq8785.rst | 1 +
 drivers/hwmon/pmbus/mpq8785.c   | 6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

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

