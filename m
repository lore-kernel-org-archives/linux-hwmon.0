Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304443;
	b=wDHh/MgcJKoA7dJxH+c40T6iRYJuk5Gs3Br5JPHArlyG5GY+Uq+O4IHHO4KnifR+0Rpl
	 RY4rPtRnjbZJ5Yyeqiq2C2l7aU8EhFCF8qcUtiPIyZ1E9ZjBJypKmfhSZnlSdp9QUOtvi
	 f0vtH/2YmtOKFREU0DX3CVGndnHxZyowaycza70kQPb8BiaIcdk0JfhgXE5krAlsJeQmK
	 urnAR1tVmSXqVRXABqg3K/VQq8vokgDwXtdWgxleE64cu1UCZTks3lMM3o83aMNu5q7dg
	 0goZJTjG+uiyO6rH6HYx+/0CGkvStAnQRXtGs6TylDBm4aQxB8ZJv/ZuJ3Ycsqx16Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304443;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=MRYa5uv4oXswwtJLehq2k94YuswjBtBkLzCTlK/PZ+M=;
	b=uHHXoxwfEnEXiP9vVRJP4vdOx6IiNB4aefAd9zKAv2IrNuxu4yCKo2vJdyePnNv1St2E
	 Pqj54HU0V7w2Skgul/wiIiWX6qZ3nPhjPoQbb088M/eFVy0hEERS/fBgzN6A/mvWiFWJf
	 1U6z7cqpioNFBBfpxkTCFgdQ7K0ujWMiznd2IPTyshCPsW7GHvhbYcj04zMgRdyPknltV
	 shBe/mF/gtV7lU9UdtOhwDgFg48Jke/cOTZz5dS+kDVqBWFmYOoOhmAODzC2SeyCB/4om
	 ldG6b9yyFrHtjixSwmzTHa+g6lyNZyRTecvMS1JkOb1fLF0kNZfN8Aw1KoKGihqBawQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=Dp1BfN64;
	arc=none smtp.remote-ip=220.197.32.18
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847EA606A31D;
	Tue, 15 Dec 2026 03:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=Dp1BfN64
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=MR
	Ya5uv4oXswwtJLehq2k94YuswjBtBkLzCTlK/PZ+M=; b=Dp1BfN642nA96q3vQP
	p5DbRYN3mNz5HAjF9/QDqbJXV79xeHYxY4pLgb94hc6W5M6NDkslbK2/Yu4UUXf2
	LWE1dTC4O5IhwpzHOvf4xQ4YmoDrZ0+ITLcqsqFMWl5vMf+YdH6bu2uu2PO+Wj0r
	OZkFKG1pGyChgziKBTfeBwSK4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgC3viw6sCBr28_RCA--.42106S4;
	Tue, 15 Dec 2026 11:13:09 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	vjardin@free.fr,
	u.kleine-koenig@baylibre.com,
	carl.lee@amd.com,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v3 3/3] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Date: Tue, 15 Dec 2026 11:12:54 +0800
Message-Id: <20261215031254.1532369-3-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215031254.1532369-1-wenswang@yeah.net>
References: <20261215031056.1532069-1-wenswang@yeah.net>
 <20261215031254.1532369-1-wenswang@yeah.net>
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
X-CM-TRANSID:Mc8vCgC3viw6sCBr28_RCA--.42106S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4DAFW7ZF4UZw47uryxGrg_yoW8ZF1kpF
	45Cw1rtr1Sq3WUArWjg3y8XF9xGw17W34DKFsrKa48uF9xWFyjvry0gFyqyr12qFyYqw4I
	vwn7tayUWanrtr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiOAUgxGsgsEVNhwAA3t

From: Wensheng Wang <wenswang@yeah.net>

The mpq8746 has same pmbus register with mpq8785, so adding
support for mpq8746 in mpq8785.c.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
v1 -> v2:
	add support for mpq8746 in mpq8785.c

 drivers/hwmon/pmbus/mpq8785.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index fd7fe89d058e..5b03b6fc9c1c 100644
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
 
@@ -211,6 +212,7 @@ static const struct i2c_device_id mpq8785_id[] = {
 	{ .name = "mpm3695", .driver_data = mpm3695 },
 	{ .name = "mpm3695-25", .driver_data = mpm3695_25 },
 	{ .name = "mpm82504", .driver_data = mpm82504 },
+	{ .name = "mpq8746", .driver_data = mpq8746 },
 	{ .name = "mpq8785", .driver_data = mpq8785 },
 	{ }
 };
@@ -220,6 +222,7 @@ static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
 	{ .compatible = "mps,mpm3695", .data = (void *)mpm3695 },
 	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
 	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
+	{ .compatible = "mps,mpq8746", .data = (void *)mpq8746 },
 	{ .compatible = "mps,mpq8785", .data = (void *)mpq8785 },
 	{}
 };
@@ -252,6 +255,7 @@ static int mpq8785_probe(struct i2c_client *client)
 		info->R[PSC_VOLTAGE_OUT] = 2;
 		info->read_word_data = mpm82504_read_word_data;
 		break;
+	case mpq8746:
 	case mpq8785:
 		info->identify = mpq8785_identify;
 		info->read_byte_data = mpq8785_read_byte_data;
-- 
2.25.1

