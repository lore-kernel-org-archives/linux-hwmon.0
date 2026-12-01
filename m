Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154171;
	b=iqw+letB1IiSQ4g+epakHdP2lrQUO7tWXzn0/Z62ZXORs9fPgHdJPyTAjbfkly+UsHyG
	 DGQuiI5RMBj/3UTeT5zHqDJYbt7f+QkBk+OM83wuJ/nh8gGN33m5O8JCQEPd5G44N7Z3g
	 6DhnzhOY+Lslz0dKUdLwup/hS941CT9qkANqKOloL3NxLb/OdURG6aLPZO7LidhN9BNfh
	 KVYiygQ9hpKbQ5uErYMPtj03Qax9aRYxgSXVReritFiIjLQvtvczXkT4xeNuG0e0SXq4u
	 QOlvncey8e5TZq1ARqxz0E0QUED1jgSARbG+0MBV4K86X+WKJBHOoptkNII1iLJKZ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
	b=oSMXaxixFrk3eIYKIFz+pIqKWHWYb3e5caPMERIvuypD2zWnUxMCjOgzO065w9CAmjPQ
	 mN6Py/GsudALgoNF0AKL+b4L6xOYWy2Wm4qwAPSbci4SpdPQbOvy3wyzB45jsaM64dbtd
	 FlPipowoQVL1AfaOmFonGtVw3bGgxJMINVWTMNwP0VvhKfrU47jK65xGxRPINER0kaWng
	 FuVjoRMMEoeWpPDhO8wSptC9SwwnDsHLFLSZBXcm6rkcPZWlKDbp/GCLwppMNupCoiOC+
	 aEptOMeKNMvw6CZY8V/frBmVLsS5kGXqorSAjU1iYukwl1gKrTq7mzubmRB21QrucMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saRVD4BZ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EEE606A33D
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 19:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EEE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saRVD4BZ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso94914085e9.0
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 11:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154166; x=1796758966; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=saRVD4BZ4i6LN5JhJPStRD+AZAKeaZPRwyNbF/yfrvv+HPBZvz5zEHMhhL2StAfTqZ
         9nFF5wMuufwRlwFHQpGRurcHMWE6l6ge+shkWogfhl5JD5ur8eAfzhFLXrBpKELmjyQR
         +kZ8zdQ22WkEG8Z/cRBXVacMsOfQUnHOp/Nq8DEk18aoGHIxCkvtJJAT2nlOzIRlff2S
         kYXA7F47bsaw/XZ0oijCGf5bz48efIKNKmCaJ1mI4i9tK7P5vuF2xGlzolL6vj9fPLJn
         iRM9JMVdxJmYYg7BQ4s1vbunNK3LwNFXHrMC7xpo7jPYfJMHwm7Y8N91XxtXWe8LbxXt
         NjFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154166; x=1796758966;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=b4QdYNtcteWpnHVRcItuyxqoVsmJnDFyf5HfPJJcGdIkwL4gjJQBZyQApSA0LQpsAX
         7rsDG0FUxiuQySWgpzUpXlaEQTlkddaDs4TYvaPnkoGL9FSf0SBQEQ3ypK2kcOy/6RUv
         yvLmOnNkCVAqITlq4IbOgSJhQnNgsJ1Wo2iXIPNTxFoXRp+wSLhVGzdDqS1JmlLg9QeT
         wHKfqHkbo7KrylnM2XYQPTAAlmPs2c4bDMAxpJqySNXG7Lkla+0QrOO0bhm2azqXSziu
         8JT2KtC0g+LmzBcady5hBPVv0T2+04TokhhJ5Gp2nsRlCGOJrbqOyBmztKJ/vhkzgCTc
         RvqQ==
X-Forwarded-Encrypted: i=1; AL+hErGFmFbY6N0B6ifi1yDp8gMb62xNyXk7bS6jq5onE1xL86qGks2vzCTqHDKEvYLzAwCmpsW9EGwq8L3GIw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/s3NdGUhuAfeIVHbZ/la6vFeHBoFjGE/0bvVIW0Hk1AOpYAsT2
	LPNixShYHlLYG+qoIYdmBl9F3IiXglaK4Mnk087z1fxWFus2yxhzgcN6
X-Gm-Gg: AZFdTZfETrDQ4cAmYVhl97nOUVzEKZv1GQ8QMNWzHgQ7fc0IHuegJLijb+rcxBemK03
	uyHt7N6/dpo9+l+c9EtKl2ViJHr6ybolRv9oNHr61vSv/oAqRatwnkrBsZ/8L2g6oa2gXBuuhbC
	/1RjBd9gkHAxToF34fCXWfCLZGDVNsPaRqa5bBusn7LZAkNh4Bu7OH0ieNEkPpjjC9o+lwvYLZK
	3rIXYQyWd0m+8aenOGItOrAH0xbPzZHAg48ZoEBcFBsHQ3fsRWW7IuHQF154nm1c7eI2oYLbtUb
	IvBoOiHERgTlRFz5XbEWDz1RWcIV6ggLUCPIm9c39wMZGGCK+1WZCQTdTWlpgikSqpZP9cX3idx
	C47igkURZJuyF148v6IETJEBPfUSIrlDen0VvvJ+QUGGFX4aaSA65opoLBz/gPmWceMPy8OVyQd
	60QQebY4vaKDy54Z7Mk9uspDAVZCMtLSyEl1Q6dZUuu7/Q4THDglZ2PnmuxAgsbShkA3y3jYJgr
	tmE/nXbjK1ZFgTBFd6j+iDpFUvj73PQy+lqW4Y/da/xQ6B6YlFzHvWNbsBM884nUJjE0c6YTMrx
	TZa0jRSFjXB0kHhgWiEGEkpXYOWKwQ8jI19HWibfkVa0v8envx1sjEjqgQpu+ZAczMYwSO1VwbT
	+4xOXLh+sgSv7+h0=
X-Received: by 2002:a05:600c:34d3:b0:4bb:c483:ecb2 with SMTP id 5b1f17b1804b1-4bbc483ee3emr177618165e9.2.1796154166217;
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:45 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 20:40:51 +0100
Subject: [PATCH v7 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC
 property tag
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
Message-Id: <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1334;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=/iUxca9FTu0bgiQQeq8SBVCAGFP6lu621MvCErbuE0Y=;
 b=kA0DAAoBeM14RQwFyGcByyZiAGsPIzSjVL6Id61J8eU+GtmMGTlMYAnO4nScpKchTpkjucpSJ
 okCMwQAAQoAHRYhBFZSSosAGhHD7slRAXjNeEUMBchnBQJrDyM0AAoJEHjNeEUMBchngtIP/2A2
 wjGXNGaEMYw5XAxHitCmwEoM4GGCBO2pG6BjOBdjhtiR+Aw80mfF0FJpO1y2OjmIqIjhDU0fhf2
 UEzF4Z5RnRIi7oFdEhwiXFIOTMsoOrpWx+R27GGohabCf+XzQEWCO9Y/azVGjAI2XAoAbWqMZy9
 vZ7Ku9fZaee6ilYi4zm2NbdHHThs9jKlV4nbS4nQXTuIYr6S4sO4PoQRX9aKPDOF96Hodx4Pt2S
 veEmNV+W+YS7I/wwtY/QA/se30pOtIp1SB2jkUcH4c3S1k8DPg1MAROYGy/5JdrUdwS05J3obsJ
 WeSSt2GS38oGEiJndlJu0uNf5DvVS7X3p9VUBOYEisY335Xjp2xV3RhayQDuzynH6/noLCedqiF
 QUCwnDEzCC6xTzO094dF+Sh4157hF0peH3lSC0j4XZztE7l1kLADtMmDRNfhOAxJHlx27AKwWuZ
 +kIpdoFUzJ7+uAYUZYV6DCvvJs7Y6/zPUPUMyDMP4HTu/eX9Y4YKctTUZ3PtZNOC7XY4Y+mDIR4
 rWvlMwnuaxo63AtzyQjV5bHDJ8W5nzaY7cXHsP6oXgf5co6VZeeJbP1DwiekVmnLkG/nHSSYr1k
 U0FQ8p+bUvZvqvrYFvBNDSFA6gXlPZxRj1x7/Zp5CYGX/pFoPv0/GHsnqA6sqGsd3j5jegl6KLv
 oiYzD
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
tag enum.

Recent Raspberry Pi firmware exposes a structured mailbox property
that returns PMIC ADC readings (voltages, currents and temperatures)
in binary form[1]. This is required by the upcoming hwmon driver for the
DA9091 PMIC on Raspberry Pi 5.

[1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 include/soc/bcm2835/raspberrypi-firmware.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/soc/bcm2835/raspberrypi-firmware.h b/include/soc/bcm2835/raspberrypi-firmware.h
index 20141eb2cb67..90d7b66b96e3 100644
--- a/include/soc/bcm2835/raspberrypi-firmware.h
+++ b/include/soc/bcm2835/raspberrypi-firmware.h
@@ -84,6 +84,7 @@ enum rpi_firmware_property_tag {
 	RPI_FIRMWARE_GET_REBOOT_FLAGS =                       0x00030064,
 	RPI_FIRMWARE_NOTIFY_DISPLAY_DONE =                    0x00030066,
 	RPI_FIRMWARE_GET_RTC_REG =                            0x00030087,
+	RPI_FIRMWARE_GET_PMIC_ADC =                           0x0003009f,
 	RPI_FIRMWARE_SET_CLOCK_STATE =                        0x00038001,
 	RPI_FIRMWARE_SET_CLOCK_RATE =                         0x00038002,
 	RPI_FIRMWARE_SET_VOLTAGE =                            0x00038003,

-- 
2.56.1

