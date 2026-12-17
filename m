Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495942;
	b=bm2XyWJCwK47v5lYAuK8++VyEZ1NWzE2er9oHeoz6aA8xfXxmA2/Xz/Uyc+FQv4cJExN
	 p4p+pcZ27Rngbdvf4d26jK87sOxYPE6Xb5lMNFlQlyk1Xml4VPk324yEtSuPgAcxwKNMJ
	 sMRh0FO5lNrncvx5HDThq1wLM/W5ceYfYCu2n8YzsNLcAT1ojY7Rdhcydv/I8vIapzuKs
	 JqvfddrIDVC6PUDJR0bfQ9aqS5E2L1HJdGQBs+7r+m8bmJECnWTvoM4Oiwl+ZvRlv+AD4
	 PrUMBovgkhM2OKvyEQA9pe/1+/lZLxfiyQzbJsvbqLRzfBwLuTQt0FKGMhuzB6Vhc+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RYYXQjhl7WpsYvsPJpRwZt80yd2uA8uy4wRegnMEvLM=;
	b=bcjlszXvAv5HILZVKWnNQgMDRW9f+ceZ+hEyyuu4WcrCklE+RSt+023MiO6j+9tuK1L+
	 qNpRWJYG7wdSRtmm7S3CcLHEDUJmdGU5oH3iJhKSsxalPeTmd+CPnhHBs8iuvE7UQ/nqI
	 VyWcL6aeBX6VRgtwrTgiMiSZ4hnT7FISGrjOaqg1HmACsxX7hJ4ghgDj42pYySy84YL8F
	 uc06ROgQcNQJg99lTDNzkID5L8OPPabgSkPnOjZAEbC+pZ1Am7E6I3UA9y2Rg9ofvHUy2
	 VJ0CiD0Tmz5AalL3+Bij7UAhLBYtGxfIyf/JEYWRWpWWxTtHLZJXJrBTct3qjbi83yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrskE6QR;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00141606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 08:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00141606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrskE6QR
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f156ce1844so256625b3a.1
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 00:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495941; x=1798100741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RYYXQjhl7WpsYvsPJpRwZt80yd2uA8uy4wRegnMEvLM=;
        b=XrskE6QR7lxiuV5clUVEc5VlCO+I3oDssnNjhqSX/BSeC8rtgnLu/K9zzS7vsUV+q5
         hX8tlLt257ceZcoRyx/p6w8CAWiS+akyCU0w1vfXs+uYxnDAr9C2yZUK6hXDVUFRE880
         XxZ3D2uN5J/qCslurei8kf5DklJl/cX5iiDZMoHBLuf8ZnaALf+xX8e0gx89tMnkCqN4
         SIex6KuNIbzf5XCZVIS/AJA6PiFvjbH1NBIPooMoApDJ95BeTf7DUWS90JRC3AxSAqpE
         f17jfdfXV6yIADdNel7UIF4Srj54zpVtGrginXuMXqRVvIXhX59hEa6T//cVzXqR/v2l
         MFtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495941; x=1798100741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYYXQjhl7WpsYvsPJpRwZt80yd2uA8uy4wRegnMEvLM=;
        b=FWIsmSy2/f5rQ09dOIpxjBwn5PsmktLgnfn8cGTGo9JxXx0egnBtT+kOuf7H5pEGxJ
         sTt8aG32IZCkTodK/EhLBkUnnfMFWVOeABuWHPatXwZskYZvF72MIldsqcDWaEVvvnLE
         jXBY/JorUzXHNek6Jpc5VyQpG5FU5yHNeDX4RoalgDh2vFCTzIYpl3hXxD5vrOREsV4I
         xFIWrdpJTK1mao1eeKqNHSnif3ex4C2hZmwRCHuJeuf9aCgE7xyh+A5iGJZU82jxmwtT
         uuairSCngzOxcQx37mWssRvjN5IFyvP+zPbDb4sXwL/VHE5L56ZCEoKMiTghBi6/oyCQ
         2SQw==
X-Gm-Message-State: AB4q+uG7lSv9kHrS2YbDrnqNu5fW9RnVqxNAPK4BDv+eQvUpkUo5l7OJ
	rg3ezOJty+jwv0sgelZw5Km3QoUFAuI7mLXqKYt3GKAlVfB+PJuMP53V82sjNw==
X-Gm-Gg: AZFdTZfE8vr2P/zrOjm+DdlhCRiGX9APeYq5yNNjiZIzesZhjCZXDlaP8vKgpb+xRY5
	xy2tpVmZIqeW2JYWq5IecTLWj8JlASbtqXImn6tr9yo1HAXfdi9HR7k16pniIx/lgRQr+E7t67y
	lF+uNFccY8FyR7eVn1zroJ4isTMJG7lRbV1gM5DZaP/Zip/4PlA/nukWvLzMVF5PCNMJNsVv/2u
	9rhNyIZK2sqgJRkl5XVwuwmG9UfmdDmx3nFbbHe67H0AsJ+1rXthVmOPFdQIJgAtHaJDdN/ioEw
	fAb8WACMUe9AhOKQRz1cpNKNu3ivpWQh0McT5e3ehdvdCUXjm8m59kvlR9+mGd246WiTpqXncIG
	RZMgGZlYFVZlSG/zIFL7X3nC5f/8DWd8Uh38dmXeolk0PUvApOPnjxdvUEfda8jvENuyEInDFOa
	RZBnHtnmR48ydQ3rULBk8akRl3/OFtaYVMhBAcUAzPFpLT1mB/VWCHIgLvp5K8StCAgUPB0PWRb
	VDRdmB76EF3Vs6rksZQAoAeWsVUnqYaqgCPz+fEKhQfrDJinCMUzfXeiWq0qSxZO/5GF169TKLQ
	t2LAE/S7wQrpXYiexnHoobHDcBSwt/3bCJwHWpe34doA98oo8nys
X-Received: by 2002:a17:90b:1fc8:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b96f52d54emr968382a91.0.1797495941194;
        Thu, 17 Dec 2026 00:25:41 -0800 (PST)
Received: from fedora ([182.48.222.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm8525720a91.1.2026.12.17.00.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:25:40 -0800 (PST)
From: Manas Lad <manas.lad.kernel@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Manas Lad <manas.lad.kernel@gmail.com>
Subject: [PATCH] hwmon: (lm63) Use str_low_high() helper
Date: Thu, 17 Dec 2026 13:50:49 +0530
Message-ID: <20261217082049.65197-1-manas.lad.kernel@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Replace the open-coded ternary expression returning
"low" or "high" with the standard str_low_high()
helper from <linux/string_choices.h> for
consistency and readability.

No funtional change intended.

Signed-off-by: Manas Lad <manas.lad.kernel@gmail.com>
---
 drivers/hwmon/lm63.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/lm63.c b/drivers/hwmon/lm63.c
index 5a2a3428b..193e58f1f 100644
--- a/drivers/hwmon/lm63.c
+++ b/drivers/hwmon/lm63.c
@@ -34,6 +34,7 @@
 #include <linux/err.h>
 #include <linux/mutex.h>
 #include <linux/of.h>
+#include <linux/string_choices.h>
 #include <linux/sysfs.h>
 #include <linux/thermal.h>
 #include <linux/types.h>
@@ -1486,7 +1487,7 @@ static int lm63_init_client(struct lm63_data *data)
 		(data->config_fan & 0x08) ? "1.4" : "360",
 		((data->config_fan & 0x08) ? 700 : 180000) / data->pwm1_freq);
 	dev_dbg(dev, "PWM output active %s, %s mode\n",
-		(data->config_fan & 0x10) ? "low" : "high",
+		str_low_high(data->config_fan & 0x10),
 		(data->config_fan & 0x20) ? "manual" : "auto");
 
 	return 0;
-- 
2.56.1

