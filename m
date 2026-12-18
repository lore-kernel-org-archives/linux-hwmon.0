Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607775;
	b=5ag3bMwQ7gKWJya+qUgF5CpMMFSZK520O048No0iInFpvd8CzoNn+fHs9SltNOyPdIwx
	 0PsKB9rfoL0CZKD2AacocB3HTYMvdguY1dDEw6rzx2BoOJbLzmdqTL6xdB5zaJEmwVUn9
	 clYSGoghZi2CT3iw9/EyVRlDAbKXHaOALtB+Ba3msAA2MDR124PhBqwINOku6Gjy+HNLt
	 3clZF61xSIz9eGYQuapdus2iWJN9ySW9+JPDPVCfKP30AVuQDEMAw41OOOGNWpTVoeveO
	 dO/v9u479fsLQ7JRYcXUzpkrL+v63U83rpehk5+UgJF/kPi/ctxjjtV0MZMAimulhsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=D70d1BFjt2KWcUOoXUw/St/2fp/FOKOSCdFvmEnyfpY=;
	b=cIC9SnFdlisOVjOqMWy7hZOFxDNYOrPx/ANmCg8Rgao/BiBDLZ24vnCy7zi4yEPblf8N
	 vXFh2ABH+loMt3TNF5eZOVn1hOQbf1iNymkQHc6ZTCBHxCZvjacAKYA7gblOgsEghNqOo
	 uDb1nHOYts8lt8ScYDM6kiomNbCoTBx4JqhDPeSTveHtbizSAB6bo7uG1dMMl36MV+sQ0
	 kiWdvhSSmupMAdKapcsuuAXXrmPeM1b+Wx1kMq+Bddl/A+TNPHM96OHsrhlbEKWwGOZuC
	 P3FYo9RlNzh3FfjF9+vyLUwcisiGHFMF6ubu2qYjai8WhSEd+GLttTe8ezB/QH+dq6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BMhRp13t;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F26606A680
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F26606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BMhRp13t
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso13731835e9.2
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607773; x=1798212573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D70d1BFjt2KWcUOoXUw/St/2fp/FOKOSCdFvmEnyfpY=;
        b=BMhRp13tw2mMxtyiJcspOCgeiqhcIwTGEGFpfrSAC1stPOWcsTN9Eak31sIDbHZ/cZ
         /fJg4Evf92oUWDcxMB4p+dnOA6kI6JaGbdNrTsy8sXPZ8ZJw8GA/HI/1oegZA+tvoRF2
         N7Z9Q+8ocI4ZWRzMWIg0QFsjJ4QidRSkg7RkZgdcT60eDEf7dcx38vE8w4GybKWpIvux
         ebA9uVb1He1OlnamRd5vvNWBVFt/IAoQGBBPCm+oENXqdmADVTw3wVooZD2dpcYG/PdE
         d2sQKBi1Sn1A9vO6/NwSESzS21pUtUZ9wxae/X0H4yIwHViwbVqf9StQw6CNYB530nek
         0y2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607773; x=1798212573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D70d1BFjt2KWcUOoXUw/St/2fp/FOKOSCdFvmEnyfpY=;
        b=1jDzXqDzTp8P+5grU8M50K/CgDxXrXzVE1qyIUd0r8mzQeIU72xfZvfpXtSQKSEnk2
         6eXtJmEHI0M9ed4o9Llg3iAscM3JDYoZ4HaQVrzjISkKusLkHmMpKMBBozwYBgn6BYc+
         HdF4Yn+JkNyN4aDiHIAfjDasyL4Ua4SpqCheGkp7mEc8HRLI2oH3kJXeeu4rIapeUDBx
         NuY27c09NI0bPTHQLMgpW0yE1J78oGmaxAprM4OT+fLr9i+3vkSnY4Fn/GC3l1C1cDJ+
         wThVwLk4gQfzkQCd9r/McLYPT/vi097KRmDQclLgFi8s0G8lg0UrmKWyrxEGYFwqq50m
         Nozw==
X-Forwarded-Encrypted: i=1; AL+hErGrSF2Qyl8YH99JrAqO3rioWxLbc/o0bX+OvyoTIb8BVgNwl0M/k5Onixkye095GJSQQa4Ytd9Tkn9+yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uESuJT3ShAacGBuZitrx7OkcAmE21GUhTI3Yk0f6udhbPW+8Kmc
	0REt5fYEjxZgWky3z3j8pxlliZTUPjYh1cPtNXnua/Z8uFfDdGu8DZlSWif7If0Elowcxbk+Edc
	HPpRxsVE=
X-Gm-Gg: AZFdTZfKPBRFCkKz5MP8UwaDE2xLDQ/Mb/RtN4XW5i3t5k6dF8mjFLf2OvC2qXqfGzk
	McJdoLtCVizVKhrnNhcFFq3jKqSkn2muRHCqupeY+vS6JbxcVVt5jUS/t4bxZ4X9pCyVIRUfBKP
	lM0BUs3yGWUmr9S7aYh1Hlto3P26h2sa7ON38HAUfj2DGZditTNUzRmBbqhsAsyg288gdc00RZ+
	EriX9ZiKQcug24Rb2i+wZVC2ktwJ2Yplz/mROw22Bc6YIyyC+BJO4GWPVQd3RgY/XKDlO12LLby
	E/zhGRUEFM+HVLCJDXp/SkaGD6fny1W1W9WiSJHGhg/Bt+13/vzYIUDZt+VkYfFEbJwOb8I7Jvf
	JerVO28F5jW3I39E6RXQMKhh80HcJIUUxb5q6KccfBdnTO7z3/L4/qyMotbbcjVFnfLA2TNDVLf
	0o+nkhd4WPzPqES7GJlVh+jFKp/5yp0NbJFjoQtfuFd9t3rJg76eMldBqvluPbsBfmSR5mnDsj8
	ZTj4Un7BMJb3qz77yedL3IEUCsCaI9Z0mQDY90QAm5qndc9CaQMz4vGwCELofsdOFvmxHz55Omb
	8xvBVcOpXewbHaZZPv8ytI0SGActFLB++6tbbfrV9RMQszyuXtYIe3Kq5sR5wyNF8o3fJqGqxzO
	SJC0HIAb7XUumI7r6LS52IfDatDM5UYW2DZn55Q==
X-Received: by 2002:a05:600c:3e10:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bd9e0fe1f5mr101109725e9.15.1797607773025;
        Fri, 18 Dec 2026 07:29:33 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2cc854sm3213895e9.15.2026.12.18.07.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:32 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 11/20] hwmon: (ltc2947) Drop unused assignment of spi_device_id driver data
Date: Fri, 18 Dec 2026 16:28:07 +0100
Message-ID:  <a56a7ea1a79940c6c90c8a29e80692588f02c43e.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=837; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=mjST8ti0VtxtxRk576GxPp4I5vNHrixlXo81PxHhnRM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEknjSxlnT11ZYQcqqWJ6gzCaORLK1D4rmAd cCPWkNt58uJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRJAAKCRCPgPtYfRL+ TiwgB/0fmUutEQF1sH8s1U9tqwrP9p83Q7x3esVaea7984CYF30qUtYDn1tf+pKm1loH8hX0J2z B7iflEgjwdkPtsqdrhnLKztYPOVpRHo8IVqx7x1dHUEPOgP1fDGDpRJyjky8t6ezpRu1GBrDnzg hafYOJBXf5IwZXftSj62BmMhCn1PAYEMvHzXOqo9X6wtzXcTywR0KDArx4ssl/3dpq8y4ODj5A+ ykxCz5MLyoPgnQXuk4SzG3JJFPZ0haVb1POLrs6u+P/gTeXq5e0akTPqzP8YON4iYjNss7x2VGW Bk1pVIhtMqHcusN01L34RrOPXnNis0fXd0wOBfEH9RoIa+xS
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver explicitly sets the .driver_data member of struct
spi_device_id to zero without relying on that value. Drop this unused
assignment.

While touching this array, assign the remaining struct member using a
designated initializer.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/ltc2947-spi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/ltc2947-spi.c b/drivers/hwmon/ltc2947-spi.c
index a33be110098c..537fdc6d1aff 100644
--- a/drivers/hwmon/ltc2947-spi.c
+++ b/drivers/hwmon/ltc2947-spi.c
@@ -29,8 +29,8 @@ static int ltc2947_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id ltc2947_id[] = {
-	{"ltc2947", 0},
-	{}
+	{ .name = "ltc2947" },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, ltc2947_id);
 
-- 
2.53.0

