Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848558;
	b=AOUa9Y1E+UN1FTqAEucyQz1z3VgcTt2LbwnXVV+lbc7iQG+qBLZOcDZel5FaP9R8tskw
	 9AGyeJXbon5d8P2zTbjSUhldl9P5oxKBAhn0Wm9Cdkrxl9ywkDwHxNSka3VKZQtjUG3B2
	 ZhHNE6B6kaW+HTRqMifud0xT07VuVDBR7DptHGUNdGoZh6zRE8+TTKKGg6qJu7J4bf0fp
	 TCHB9FNkQwzG8VaSSuwxTCdLPm05KfiRRLTl+wKzaJlrjqE1j92B6wvJNkSOnUj+2n/xT
	 TcxsIsb8Nv1gTB6iUgg546L0me46f0DEBuwoLULYURxYquees5wnfU4PjWt+DsvscMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pWm5DZGuie6ZnmFJzyYNbWm5RV6+xEa1b6sBUyuZXco=;
	b=SAPBDwxQYucqD2kKFGEjjpZDZp3ANPA4Ny50bL7+BJlePEBLUw4ZLqERmhHNKjrBwtHW
	 0SV1Zh6DaoccCk5WS8NYpbptqxmanKVhQEZS+zsFUu3tgdfoWvvGR13kQXp2qeulgIIpk
	 Nc2p7c1kpiBuxUFL520rFqh45gTBW0UTrPXw+VkFXd4pd56N+aX1fKg2h08emwElbd/bs
	 o+pH0zzg1R4Nqnt7gPKFUWlLzDH4THrAifbS72ANcJKL+MZYUBlT+PU9LWjXVM5CYMdDr
	 RkzgNhcQdbHZt+bTwVG5JeDomGJcNYYCaDkfySRu81b24Y0cSYauT++eliyep/okVkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQBEWnTV;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC72606A332
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC72606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQBEWnTV
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so35921355e9.2
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848556; x=1798453356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pWm5DZGuie6ZnmFJzyYNbWm5RV6+xEa1b6sBUyuZXco=;
        b=AQBEWnTVCnfZC3aLMusbteSiA5IoqvMRy4j7XCY58RaJT4xWPheXmd/OvGxuwmLJbg
         5z8/4a8zoEcVczHU+VdOd0K6mtxtlK0Ll62uArTcHRgEwDdNsDARVHmHUCP6K/YZBaZu
         4JEzwqbGBiHnIkgIBHgSlm+4LDOh+XUt1yNAtjHhL82pN4KmGW3P1ul3cpM0dGPVgOOl
         6vilCYT3VcrG3JbB5zA/z0f7hFXkJY7nEGAwDLihufmaRW1muRMZnTtdf7JuaQfjkb24
         18vtk7GCOz8BGvyJHOCex+jAtGvoTmrK3Kmh055JKDOAVsinyOmFrdgUFdhZ7PatrBkK
         2nvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848556; x=1798453356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pWm5DZGuie6ZnmFJzyYNbWm5RV6+xEa1b6sBUyuZXco=;
        b=aaJAO9ja/2UY7YbBWeHRUFqyva1paz7c9igtE6sjB1pZA1jDnu38X8jSiGCAEcyeK3
         N9GyW+Q9SAsMGbF+QP1ytrZEaFmvSuXQ7Bz5f1a6RUTHFuXK1oDK+KjaqcAq4PbvTLNn
         ab3kGV1Qo7LrKHMe7852QTJkSbKnGJSZJqz0TtsyzJ1XjvCkmR32+GdOIFvdyReAp47R
         E7vw95YpIRSZONM8QZPu3LtvRi82colcgFktzkPi/W2v7al651ZyHmAGlyihMGk4vPT/
         ERtvtaXxl1mcFq8SeY/AT3BYwY3WKPjc2O1RcKibnu1UO+xhsF9Mg6l/5KtNqSHCOpV2
         1mcA==
X-Gm-Message-State: AB4q+uFZmMyj3ohPrXINupCxSf3GGy70lWWxzM4A6ztW2cqDPZFbMBgt
	9B1tgk+uuldwXYxgAdnhVzrBmLujb1uGxwqI7wkDTgKNljM8azyEL0fVHhu/Mac7
X-Gm-Gg: AZFdTZdEDnODah79iUK4Vn9zmKcAQRRc0vP6VhBVLBSG4zH7aEnGOMf9+XlgDu37JD1
	UaXbfoj944cYmC3yEBXEekoLFMC/Ob5zho7Dj3+8q5oDR9DIoXGEA/+V90DavJeKPeoGIMWC5w0
	LW37SPOHroCur9Y+55FXIu7ZBCi6QfaFAs2c9glOlqbKIKKk20eEcHUiCQm0Ivt74CvVj9N7VtT
	njo4jVEkQ2/dgFN89SM1FS5aEUz7AWLuE4h7YN0xl4ZSUcGwhMzYCswmoc4/r7v09SZRvq4hfP/
	XjhQ7Mb0i0N7QlpNmt63+HDvWZn3L4tn4kABg1glk/ZkxDkDzUSl/dREPrBRhpRYX8KmvwrGB+x
	a/PCBUOdy3m5Y8ZwirTh5XcMK6YWeSQyZaAHzORwmMGMtBKVJ0PrnEr+L+G9YQ1THb2yB48ZNgB
	ZMhy1sdceDl43tqHw7pa0aQcc656h+TyXOd1B4FgsA4lTG3jenS5YTh3OVDaxX2FNIYBUkjHWY+
	xdMXtqHp0Sw3L+cFTZx5Pyjx3twmcHfxnw6nsdOaw4zI1hArihJW6oBtdRdQdmaF+H3jha4//OO
	FxAYnrPXjoPXub1+rlOmVyK6FKp5XPmcMs+hyWBLVPgCRkSnQlNGD9v3SKGRYsWkGQdyxtVOaTv
	8XSmKyDyqdV3s4O9Jj/wrCtEVZjS+e/uhI1vZCuTMZrrwSkgw0o2S
X-Received: by 2002:a05:600c:c16e:b0:4bd:c0ee:2047 with SMTP id 5b1f17b1804b1-4bdc0ee252amr45182165e9.26.1797848556129;
        Mon, 21 Dec 2026 02:22:36 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:35 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 14/14] hwmon: (shtc1) Register temperature sensor with the thermal subsystem
Date: Mon, 21 Dec 2026 10:22:25 +0000
Message-ID: <20261221102225.3299763-15-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221102225.3299763-1-killallthehumans@gmail.com>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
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

Set HWMON_C_REGISTER_TZ, so that on device tree systems the hwmon core
registers temp1_input with the thermal subsystem, and a SHTC1 family can be
used as the sensor of a thermal zone.

If no thermal zone refers to the sensor, the core logs that temp1_input
is not attached to any thermal zone and carries on. Without a device
tree node, or without CONFIG_THERMAL_OF, nothing changes.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Only tested in QEMU on x86 without a device tree, where nothing
    changes. I haven't been able to test the thermal zone registration
    itself.

 drivers/hwmon/shtc1.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/shtc1.c b/drivers/hwmon/shtc1.c
index 5f7d4a9ca9..1fc8f405a9 100644
--- a/drivers/hwmon/shtc1.c
+++ b/drivers/hwmon/shtc1.c
@@ -165,6 +165,7 @@ static umode_t shtc1_is_visible(const void *data, enum hwmon_sensor_types type,
 }
 
 static const struct hwmon_channel_info * const shtc1_info[] = {
+	HWMON_CHANNEL_INFO(chip, HWMON_C_REGISTER_TZ),
 	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
 	HWMON_CHANNEL_INFO(humidity, HWMON_H_INPUT),
 	NULL
-- 
2.53.0

