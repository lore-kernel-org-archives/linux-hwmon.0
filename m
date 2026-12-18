Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607762;
	b=CTpxlCgtwzINxg4HyAxAxZzi1lTPc2bnDKyuHuUPEg6JRC+0rNhU6xT82F3aGR5/HLrE
	 Ve19+81bQvKloNBXUbZlubb5kJW/sN/A8abcQ6T3QqQh+brmjlWo+aVCCU6R5ApX4VaVQ
	 58+oBENswb6/jrst7pO8hTBhYMWucb2rxcCXs2kPTvt7X7SZc0VYOB9P5ULgIIfH0uoIe
	 euy+8o5XVEsiLVF9R3NUeEysqGHRFQxfZLZwrYOJ6zAtvj8sKMQBDOQafQhB+VSPhGRez
	 TonlhWm13WXuBvpQgkR92YHPEa4L2j65wjXvqLRLVJ6xcKUZr/awcgVYxpWlAkjp9rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=8CijckA0UxOcwGiAbYadXhw/dUOG1yAzaede0VYM1TA=;
	b=5NklRZS/q4IiYD9tsWo5FiVkWg+UMDvsBJeAXZFXHyt0AJe7e2WuBE6RtPzPuSeKBYzy
	 bvoAWxsPNKYppwOz9jYv+dt9JOuumnqaXEfeypTOewuayMX5v1ZtPJ1nF5rNrHHPfD3OL
	 u8IfTQkmdW73bJQpJodPl67iaB0K1L7SrFJpuMfU3DXllDz7BZhXT+p54JPudH9AUXZ+U
	 TOAXbUPjL4miYUvkJ0DJsutdc4t44+PNYsdsuOVV9qgRDmCRogOajJSv/pFRliaORNLND
	 LsC2rTlb1pk+3SXaDiXJZ0f876MEei51B9fFWPri5zMwT6egAj2x1lkBBRdqWhj0Uag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=acBJTLVa;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01196606A33A
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01196606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=acBJTLVa
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1065702f8f.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607760; x=1798212560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8CijckA0UxOcwGiAbYadXhw/dUOG1yAzaede0VYM1TA=;
        b=acBJTLVat65ArI/a6Jj6YXlCCpmsViGThReSMEjvLchOakDD0bc64Cw/WOuDJBFOMp
         hGiyK8PhNKq4qGx5DoE+Go2Il23HfmaxXXfs/0CCWf4+nUnZkHcp00I5UgcUUgeTuOrL
         PiRjYGxmb5M1ebSatjWDDfr136tB1kRrlTbNbnJ6pC5cR7FqHY/V1syDNT5iPac2OUch
         wKOfx2LhtwDuSRSfIYzcPqTTm6vGz28mQjvxCkGaenG2XM1vqHefi3vmGkTPyFwEuxmW
         7mKbcxtJVPQntgj3pySGDdL21sHqmJ6cEKDM+sZEaZNdXs4sRHN3Oysl3M24aQRhm3pT
         WfkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607760; x=1798212560;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CijckA0UxOcwGiAbYadXhw/dUOG1yAzaede0VYM1TA=;
        b=O344UPVdbxxjmOsppiBGN2TD7LALfWYCbAqnRBYSpHHhiHpFBgLPWJbkLezMlFeJXG
         ppXdNot5nCrbRoElNSjvGpzrTk9qRgL/7ToRuOfXeiNSBigKgKhEpYvlj8bATbdDwIZ7
         sPUILStoafAf2bOR4SMRZG4Dgd72k5HdAteXNbnpTfFv4vpE9vp6qFEox6jAvDPLRHax
         PKHi5ZQlk13XOa5yl4tQ7fUjLRsrC7ixG/Z7s0u2GuzIaH2qgvzJOT4TtgpGnzdu06xv
         GB+kKvrbtjI1FO0DF8c+Jmml3N60aB9iZqUHrwqHfTA9ICjgJtoJywSGyUQrNWH8NGUx
         2Giw==
X-Forwarded-Encrypted: i=1; AL+hErGkz8pqZZ49wOa+4fGn5AIkgd6w2iAHguwpHEiqLR5p8Kqlwv6YXGjBn7+4n+R7hldCuSmh+xSXOJnFzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjuY2o1uhDs7+nNol3LAMp4ZEHdLB5b0LmjHrx4C3zM9AIUrfj
	M3jQiQXJqHzZZuBUfNfKjl6q6gUCHEtOMSiL0xWSYTrtIYdE51nheVTFMKYSX5XL7z8=
X-Gm-Gg: AZFdTZd/365IT55QX3LyEARS7WSNbdwEE3IOQkGWxzWT0XaDFqbph4D4qk41Dz57nkx
	t1msMa6IUl/mCfssJIb503LZaubr3wlfYa6ntSAkhvI1qYIOKkzFEG/JXhgJgLmrM7z/qSVx1HK
	V4tzE4vA21Dlx89mtEaYogPfER+VeP/HKWWBy50ZR9OeE3DqSUtihJH4hKhDoz9SWijzZ9Omhfl
	ISJSaeaUDSaF8mOQ1EXIhimFUfeSW4D29qZmRg7f7m1AkvvmGlRWTXiFpuF16ILDLDiXpLVMKkb
	hrrxNVWodKsDmorYT5/773G9sll+80lU8MSg+suRzVix7OrS5CADXp3A5pfbfkz813OFJ5FdVrR
	apEoOUxSA1BwHyu+qbYi/LucQPSJZf9c/vfxexKM4JEOBVgEQtRKsY02XJvEE1i+HJ6bUqSCgnN
	psUrjXW0xIbSpif+tb/7IEiQiRAgDyqHSge8DuHfeKurN9U9GoGFRqIhdsXo4RvRhXOMeQn3+mO
	4ZpoZ1C+1NT86dcjH0GBTQJsHahqi1p58j80QUmghCpuJQ2AQGE/8BhSEanZUnhV7JXkZhu4ah6
	bPwPL/WZsdvvhOpGFAw10ZBJ9NwwlvxhuVg/QMBHty30iTkTa0HI0ZIc73Z7QMN1sSxmX/qknlq
	6Vh/IXtd9k8WdRPmOZYmFJs0JI+zc/Tg0fRfq/Q==
X-Received: by 2002:a05:6000:2312:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4ed710a2c42mr4654188f8f.28.1797607760177;
        Fri, 18 Dec 2026 07:29:20 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm14816720f8f.16.2026.12.18.07.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:19 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?utf-8?q?Carsten_Spie=C3=9F?= <mail@carsten-spiess.de>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 04/20] hwmon: (isl28022) Reference of device table in driver struct
Date: Fri, 18 Dec 2026 16:28:00 +0100
Message-ID:  <7b2395dc225c4c37bf8c268560322b404299e5be.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=728; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=kltiLapIIO6hY8pbC25PDLA46e+eRKWZSJlhYHgHrTE=; b=owGbwMvMwMXY3/A7olbonx/jabUkhmzVQG6us1/Zo+4ZSQVyrQ7Kk552Tj2dpaz4yEnTv7OqW LoLo3s7GY1ZGBi5GGTFFFnsG9dkWlXJRXau/XcZZhArE8gUBi5OAZiIbSoHw+6sSTonCw0S1vH/ uP682eyIncfSv7sOC6VfW1jwN6q3xKpaw9k/h6W5qmPut6kcjwWL+uQrD+wMSlx/vSewZpd75aq 9Wxka1pgIX8lI8TrF4b9xt6ijmIX/NRfn4vxjjhpH/p/tSd93zzJ+YV1Z1gpBhhMxQff1X++/8m yRRrdZ9t3Vqzclrch9VBNndKtSuWD3tnX+j5TUlzBwmn7zFzRf9KOETd6YZcWyYAOfc6+PHlz24 OTnFmWB/xvWvjFv/XYxXV6e3b3z+9Z809lb5q30fupue7vzBvub5JMa+ab84a3eB5RWC8rP7S2I 5H/9SfjZ9iNJS9/qxUzWrBc5GS9fLzrluEj7lv41p6QiAQ==
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

If a driver is loaded due to a given device's compatible, the driver
should also match that device. So link the of_device_id table in the
driver's driver struct.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/isl28022.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/isl28022.c b/drivers/hwmon/isl28022.c
index fcc45441f222..d91fc57002b6 100644
--- a/drivers/hwmon/isl28022.c
+++ b/drivers/hwmon/isl28022.c
@@ -490,6 +490,7 @@ static struct i2c_driver isl28022_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
 		.name	= "isl28022",
+		.of_match_table = isl28022_of_match,
 	},
 	.probe	= isl28022_probe,
 	.id_table	= isl28022_ids,
-- 
2.53.0

