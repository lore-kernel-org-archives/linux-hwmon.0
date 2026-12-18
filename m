Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607790;
	b=ZchS+lkkvE2mxdzmP2ALqwpvfyMb6NXachtezg28HqhfubzHzCJhyu/hmQUJbBF0Q4Bj
	 KceKta8OtRtHWfx8KHud258cWPktJiI+u0YWR2BwVqzv5+0tYZvHy3+NjbqMz6N+WMdWd
	 3M5z8IcvxMdwsruP0oXqpjCK+BuM2ElFsjDBla5ortCVeCVJSo9HtHdZCs44a/ucqxAv1
	 5xbvBxthk18enlrDt2AI2tURptHqwqq6ErlXsVzbrBgWevS+Vip30rTglxalh6Q+aQSYI
	 rGrVQejNR2f6TnsDP5AyiN8wigBZv7+c83j5HOE17pn13kjj0C8MDR2bC/YnyJwxGtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=PJq2ATPnwLGBNbrZXXl92JQgYWN6uJWokzoFL+UIYkY=;
	b=I7mVEKsVNicj0lkQrpFZrbgllGijuL7ZX9l1yNBO+5yupNEqHGeoVmZl2z/WF0eBImXx
	 GjThH3P7dPSd5Ct2GXzh5VIGohiVlsFql4QVNlzREpgQUqVs/i37TjafRNn0JrYUYfzFR
	 wF47mVRJd94+233F/hVfaxFyoDrnajJzQGzSexs/qpRQo3rDJwcQQgaI9v4ww0lfZ7wAb
	 oQRJj82A+u0r5kW/sO72PrVg3hGutHBnajivcZH9mKfYXshn7WDg66rOBfhXXkAeeCezW
	 TA7vpG2L4wf9K9jmGXUL0XRkBO9h7p4doNtg+zua/QAZD+DaqFjGb/yg6uHLX0B+FIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nl7BwP2E;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F68606A687
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F68606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nl7BwP2E
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15358705e9.3
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607788; x=1798212588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PJq2ATPnwLGBNbrZXXl92JQgYWN6uJWokzoFL+UIYkY=;
        b=nl7BwP2EoOPZE/+5Babt6JzhsilnNFQOtF/RXScT5Ctm3qIEOjL5dJOBf+P8J5atT6
         Zy0ya+ZCrQ+WCVJeAmekglfqwUmR5SHIhEYyurmyOpOkTHhbVxPvWVSSBmj8EZrUxYtH
         tNst2MrYelMr127FGrqaNplqzKs6+iIYWRen44m6dG2IQkPExdPnabMdGIRsz3Tbskz0
         FXt9NWpcpKNWz0quMFwXExp5WEpIK5pDk5XkMEFA9aqaZWHVoZ4Ar+fjf0JBIzLB2jcU
         5Qc1fl/DO36PejLRi1z1IpqCeckYgUxc3uqJCEhUSCiGW7PtTSgds6h+HpgcIKsdYS/0
         uBgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607788; x=1798212588;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJq2ATPnwLGBNbrZXXl92JQgYWN6uJWokzoFL+UIYkY=;
        b=XRpyfwJMRlpKS4OdrXc4NbYCW5cH3dVxjz/Ygvteoy+ovnbASNZpRksVdOM5a+ZsUU
         B3H5f2mw+m3wB7hcUhs6alHKcwY82+3ryfiZF6GMJ+0cgJ7o4aFWYCFCEaSIvjMkYACk
         IoBcI+LwpaayjeufeUa+4BUIRJ+C8J2uhztA8yMTysQWcO0Aw2by0hLXMXvE1f2xmQ9k
         5OzsB6iR0UtajyJkveiS1G5p3brRdl+vuxPSXnYbbpumzw/L+63UkfWc2OlajHAxnFmk
         XziEW+19fR/0nQ3Bd1+X+99yv9JEu2C01jlpq3wvPLK4Er+8sXsnM7DCAQoL30+qUoI8
         3xOw==
X-Forwarded-Encrypted: i=1; AL+hErEwvEOqQw4Pq3Aiu1E9wGH2Pg19xPm8hjHr7m7pKSZHuPIRd/1Ny24hbPn//RIrkBwsMxIf4dsm2BTrDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfxi8qxrs5qosz2IlWIZpxPLLiMKoh3LpRzNJSoy4gQtOKY8M9
	8QTA37rsJRCnUNM1qveUiMB+I9IPKI1x55ESP1GzbTb0rTEyG6j5+771pzavT+AK3gA=
X-Gm-Gg: AZFdTZcsgUawlN1L6yQAWJPHwxNytL/6hw/sByU/+m1MKY6Y9L4k0v9miYDj+ooGJsZ
	RpbsBm6/mOdeFk+/vLowJDWnwXnxbrpH7zoFWUKxYWuRdFHzU2vZFV78GXyz91z/6UYPnxr6JCd
	zXQR00IWokdeyIdPKXcCHBsBVlmdRaN7IHNn1+okPUzM4Mz5mRgmG1mHRSlGYlX3zRYp4h+euqC
	8NnoZ/bUroqYRHM8mHgE9tVsQ0eTAeP67nz0sMoGKEjUCSKTXfenzoxh4pFKQ6mB0AcpfYUXuwt
	bDy8tljfxvkWpN9+dAqq5+bT9YKhdUbSK8T6ciPssaGXry16CccvJS0WyCyTS2KGYVaQ57/Z64i
	AGTdjcoJ+fyopzWMaZnrng4Rd949e03ip/M4INjfKoY1yEUa+SXuc2pfcDrnzsACx22votPUAHX
	4LJzSBi4YJpGz/Z9yu5XwdtnFrl56r0EyHuPf+d76E7KAd0lx5k3og6CpAqRMjhuEQA3/fLU41s
	TljmxQ+1U4IMdvpSaJv05Ou3/kQGJRUxEHwEm+CopfMGAC1JkJ4W8CXyOUSQfZ/TgS9k8bhNli9
	16cjgJ6DRMWD0Bqao7PPwxFm4b0G24w3xgCtFAqXFRGvkP6B2aFLdxl7gd3v1kJQXGsll7F50fX
	kxfi4Hue/EdsCX7bBBiZAIeTp15h5PfkjawjAow==
X-Received: by 2002:a05:600c:a012:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bd9e0cde3cmr92263725e9.19.1797607787807;
        Fri, 18 Dec 2026 07:29:47 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm9075468f8f.12.2026.12.18.07.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:47 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: James Seo <james@equiv.tech>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 19/20] hwmon: (hp-wmi-sensors) Use designated initializer for wmi_device_id array
Date: Fri, 18 Dec 2026 16:28:15 +0100
Message-ID:  <e5e4dd01235a71dd04e16f511a9600e818488089.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=743; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=edDDySnFi2as69IvkGzQP65EM3IrBzxBb/MUA2AwdkQ=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVE8wL/LWDTB+/qP86Rh2KDW417ZAaUrOZloV CR/koXNd6SJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRPAAKCRCPgPtYfRL+ Tr1MB/9uyHQYKZ/OqxVt6voTNCf2hwyuzQNSYNZe8+fhD4JmHYoP+WyJeDcJd3GCpcvSSX56Vww TtvZdvQ5egAL4LGFLIdxUFk+CKlfltQfbrLUSxBv3imCmypoPo4x/5cAJ2jFqtFk9ObxDT5whdE /Y0ZVxpSU6NdNnxBKLu/h6mT/UGlNRErnqDtoup7h8/BQd1K2ENg8SEChmA0d4C/Mcxqsjvx72G Ke/AnfwyGGcJX1hpim7pl1ZyPjFpioxkeMzXn5ULuFfWbI5h2OPGiobDuL8dgHwRPm9x+gx6Yuw uCHzJEzDayfbfd0vRWgCZa247328UxU+7687lfndjyOyBKE/
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/hp-wmi-sensors.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors.c
index 54550b2ae9c6..f6c0613adc4c 100644
--- a/drivers/hwmon/hp-wmi-sensors.c
+++ b/drivers/hwmon/hp-wmi-sensors.c
@@ -2078,7 +2078,7 @@ static int hp_wmi_sensors_probe(struct wmi_device *wdev, const void *context)
 }
 
 static const struct wmi_device_id hp_wmi_sensors_id_table[] = {
-	{ HP_WMI_NUMERIC_SENSOR_GUID, NULL },
+	{ .guid_string = HP_WMI_NUMERIC_SENSOR_GUID },
 	{},
 };
 
-- 
2.53.0

