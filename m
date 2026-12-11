Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020878;
	b=Jhl7K9YaXNgDApckaIVNc/TK119HzOPCgHrAk8DCxIZkeJ2rLhPvn+U+NSSmNcw0hx7I
	 +LQkqqu/HjhPTY6HcGVavp4mnUsM1TikrJIbtgny5uvrO9AIo4B7hmuT/EtPIesQJMBkO
	 uEpodw8J2rsOX/zzEkUH1NSgjlqLgGj9RS+NsB6NUaIx0VXuFiA8nuWdrpCRIPJX6AONo
	 CpqSqp6/pNPTl07x6orNZvdD7n+k7kFL6qvHz8dpwbF2m70ReaHWAHc8TE0nwqBh8qXMX
	 z+EiF9RIEhlNMFyX/XZBFDo/i1MsUcPmfcYN/FMqrTxHwTkQe4AUo0cjpjgg+tUrcCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yZBBmHQWbK2n8Pi2YYztV0Q8IXQ7ShuXUecmL4GYwrU=;
	b=fDDX/NkWxOQf3FDw0iQt2tzyxkjhiy9xtm8rT5zTQuTtHXrhLOxlvXOVsROkvx5p1Oo6
	 b2y8aenanG8VQkn1KCNpckTcd81ojxLD4YXfN1TnPAP2RK8EMKVQHrkZm7qcWWYnes4iv
	 gDwEIFEnCEgeMd0DrT5wAp+cCBPvkkDJFAdWsuuq+YXsHjlfWBnUoQgia3063nTci8REw
	 edpIHUGbvOFQ0Rq4MTQOoIc4Hg3/7ZF+6MocSDatSDXKb+KbcG7f3QEJPCayciPzjUCET
	 ntE6tfMXT4IN3JkevFOKJXG9fMAEZNgpyN4GMHpPVSuaCxNsMGh99fpTp7/qFcrKmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjp26Pva;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FFF606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 20:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjp26Pva
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bb5afa736so193391eec.1
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 12:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020877; x=1797625677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZBBmHQWbK2n8Pi2YYztV0Q8IXQ7ShuXUecmL4GYwrU=;
        b=yjp26PvaTvKp0qD7g5X/EwNXd0s7ibDp/wzFMObDE2ziTO3lvx7D1Q5eKQrV+94Eck
         o/VWC6ngv7AHQfhch1F7vnZXpaVcKSx/j67PAy5OjYpbo/nB8jTrcEDK021ncSnEcgE9
         HrKm/MTsMlQpDzbm+kULVqnRFChQiolYTBrlaySGZz1t8KoOEq97TXbk+e0gtiN/0gp/
         /Aw2RgY0PVaGoHuqf2gLojRhRf3s1nAeEUsr6qrT+bphVSnMszv1tipM4lozooatm7u2
         GETnvda6STjdDt+AU0DaGFwiLXnnb0Q478NxNPFM33Vy2FdMs2FiPVptjmNVPmT/ZHxs
         usUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020877; x=1797625677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZBBmHQWbK2n8Pi2YYztV0Q8IXQ7ShuXUecmL4GYwrU=;
        b=GDMZaqfanrhNwkLj2CW//01eqKJ9i2qrEOUP9Cg5s0gchTbi/smkMlXg4RchWX7ABx
         76Ofgxm/qYspWH3atIQLnMoE55i05ur7vPOeuDvjZO35Yc92TXlIQ62gZVQgCm7cz5Vb
         hSolJZLtYSjW9Q3CwvxT3/O40EQkQleWUaXK2+GX2hhViWp6iAs+R6SOsSBL6QVNsjDC
         NV0KoyzfWMa9POgEFGuNr0voG6IH/LgdMEDXshp6K0kqi0e8hLme8rSBcAMNB2QqWGGs
         ykdBII/1fbAq1AKiRtQtabwYccX24ZaRAdsBdnFvnMOSTDquy5MRHsJn25MJw9CiDHFy
         y5Bw==
X-Forwarded-Encrypted: i=1; AL+hErEVVVnoJMz2+nTl6Q5xM2C2DHBiWzYg3QRnZYuhUxgnYusJU+wzQu5zMNpZeLgAX5zglBeW/zf1BhoBAw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9LacvzZAGEk2lOzCmO0GrXcLOtnwno0DOwHcAMnvn3yQZfgocg
	QTUHnbB3o9vBuVFQ9XionIGyc+14JITADohxwh3xgeAmZsYh2o4qVGzg
X-Gm-Gg: AZFdTZele9afdDK/SVrFTk6oropeFCiMQieUF4Snd29PRdu540io3J3VaW2qF5rE+Zr
	+UdWtpkkBXv993Ac3PZr1scOiurEaDBOicteDAwnik+KF1C57YLV3l/B7/7mlfe3+/K7wTDg+3T
	MnyYSNcPriNkzzP2lKYhWvYO6hwFrIUTRlR93m0//e+Ype3HuWXzbx7drgUenDGI7rPQHT4h0M4
	4HUOnM5cdH1wjdSvQsunh8qF9+e6oAT1rPLhYm+XNqu7GSfe7t83v8bjdBaL+/OkOXrcuJKz2b5
	Nh+ILmtlLpUMspOdEycv+FwUsIC3qcYDOv+7dsmN1CEfuDGBonYny0Y5b4WGncVRcesFBKsKas4
	JMiySGpKZHY8Vqm5oSA46Xt9ESXM18a7JaOBPz+Ltmr4aduK5S4alXdmBDoa4c+7KW/GU9VvgtT
	xmKdnUkLlYAAKLK5gKAR27RmjSIDPd4lKbFo+bcOXMkBc7x0/EEbY9u5nP/TbMFJoswvVU54Isx
	Ev4IDHZAkSkqFwNjekqaQOxpzmmCjigtfB74vjIXDnxD0OpbH71k/5Fibx29oqm+wbPoQOVe/+C
	1B2/ANjOV2RYRPx6j2+71Fit5lQ94X6g5j/Up50kSNC7jTfoW5csCaGwgkRDjjw+6uitqp7k+bQ
	Cv+inDiuBrYs6ZRJzdk8C6Aef8VqnF283zL8UhAMVVKEHNXY0xvHOW4ZnUy2g1fJAG41Xu7ZwqN
	CUYh5QHb96vA==
X-Received: by 2002:a05:7301:f02:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389ea6230bdmr2762020eec.1.1797020876742;
        Fri, 11 Dec 2026 12:27:56 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f36e2ac1sm850913eec.1.2026.12.11.12.27.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:56 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: linux@roeck-us.net
Cc: clabbe.montjoie@gmail.com,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Sat, 12 Dec 2026 01:57:51 +0530
Message-ID: <20261211202751.72157-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
which fan_show() uses for data->fan[], a 4-entry array, and also for
data->fan_div[], which has 2 entries and is the last member of
struct adm1029_data. Every read of fan1_min or fan2_min with a fan
reading other than 0 or 255 reads past the end of the driver's data:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
  index 2 is out of range for type 'u8 [2]'

and computes the minimum with whatever follows the struct as its
divisor.

The minimums use the divisor of their fan: take fan_div[] modulo its
size.

Found by running the driver against random register contents with
UBSAN enabled.

Tested with the same change on Linux 6.8 against a simulated chip, with
and without it: UBSAN stays quiet and both minimums are read back. Not
tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/hwmon/adm1029.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index 5602989df..ad51b9ca8 100644
--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,17 +169,19 @@ fan_show(struct device *dev, struct device_attribute *devattr, char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	mutex_lock(&data->update_lock);
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		mutex_unlock(&data->update_lock);
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	mutex_unlock(&data->update_lock);
 	return sprintf(buf, "%d\n", val);
-- 
2.55.0

