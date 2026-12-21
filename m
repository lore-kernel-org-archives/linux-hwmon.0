Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848557;
	b=cNDijlISA3z5LhSOlpQtqoOdLqIGi8eOc8uZtUClR9Lmlk6tmc53jXFtQSN5hWwKX17u
	 FsiG8k/NTBNYp+rkcYFJluN6y2J8JwPmfvWi+gnKi5oUXzLx691EIUyRmt9hEYmqVa8sQ
	 5VY6flny3FDkWIQt26d1/WyAMuWxipzWDZTP7LD8J35+U4sBn7e/NHp90Um4/ZDGqyHQA
	 OiRdf+98OElMtvzXyH/vxJfqe1JQxKs2gw1/1KUkmz/dMwhquAHtrc3BPJ2RoCNqUSFOf
	 q0PbOrm3CVHopbZqjAAlc8myJ3Hd8FcMsd+IDAKo9VARsLo1xIK38vwCok3HR878k/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BezX6hUi8sQBqhgup+cjCrEoRZkjHt1c5emm6DMrmM4=;
	b=kkUourpJ3IJs2jpipPOX2ZYSpq7tPbHq5+Uu/ReTGZ8pkbljNcAsPzHlJ3XteUxRB5QF
	 FHPTvNTW8tAkOVQvCI2b4ly2kiBror/bRm7x583QXaZETgC3RpSxHu1p6osv7wGeWLWsH
	 fT0jAAZ+rOtoRL2DvHqkf39ZP/ATtMwxLGgBwkX3ScsK95sgWUtLOCX8t2BbrSe9rpopp
	 ztrGPvdGwzGs73MXZlu2d3661rRZDA8D7O997d2rx6As/KSq0MolRcojmoh+LITqrqfxM
	 UoGMUDA+aFpCnJgw6d/C4QlGycBcre1jq2LZdSFAcEkcbkANJpTM130SQ6Bk0njr1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eD/D/Cpv";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1A4606A337
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD1A4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eD/D/Cpv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so32070815e9.2
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848555; x=1798453355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BezX6hUi8sQBqhgup+cjCrEoRZkjHt1c5emm6DMrmM4=;
        b=eD/D/CpvX5KS5ZBIQG61V45MdcI7fPa4Tjjfs7FupSqMDEaWhBe7Tf5XHbyua3aOsT
         s28PQirtRLwFa4MVnrV98do6Z48aUevxvdJMRBj3cfL+NrLTVealGqEsL3Im4/iu2EQu
         CEAlCQGdl4fYWXpwCl4Yfv2aqmb2JFpNcaCMv2F2TdEMxlvitgHp826vNxhdHuoFmXof
         UZ1qQHGa/aV6ojvF8KK1B6bpvAZ6bkmk15upPlDfu0OrzCx6+iKll6lK3kmctuIt9BDm
         MB0zV6DD4lxWp+fpBy0k807pkA73HLwQL7ojY8Dq+fnHehkXZnT2R3Zmawszdq1FrFHS
         jqJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848555; x=1798453355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BezX6hUi8sQBqhgup+cjCrEoRZkjHt1c5emm6DMrmM4=;
        b=BrvuiSxmIooYyhEIiPP1KhNphEtoKZbCWJRh+NRomsTN9f2HcMsgFX1QFNUVizylVv
         m0RwZkP3sJNzC2EnYpkzEnNea+xWy0rhS5XFtyJrDiJ+GCkrWYGQo8is8bYIwret5KYi
         uxYr+tgSFmyUrakV3mXjV5JAvaQUq6jyXIMOMZpRzKvkTss3nOa5O5TqT9zOFgd+us8W
         6q16JwJ70PiHDHPaHQR3s2zBJ5NTYo3onJOpD0Uv+5plTfhbVXYOTPkqureD7EOP4Nla
         GwqP8UcfhQFMDHkaANbc19/qDObicxtPwoHTfSjhdOcdpk86w/ZIq5th9DRkDBK47S+X
         cR0w==
X-Gm-Message-State: AB4q+uG/o0XCtqAexBp0Zodmr/l47jRfNgmg/VY7YqTsqleQ6OtUAbJr
	FmCTVVGrlIWxx+S0zdsfVlkTc8wjELNNjhbIt1zzJ1ZaZiMX36nwEmJb3Vjtla6h
X-Gm-Gg: AZFdTZdpqPGk9pURX9X4rs5sZ4TbcJr2hG8iadQuIKFg8vL2ArXZXqW6qgIim37mZvT
	QPSiyft7BA135+QmGVy4xz6SmqdnRgFYFMmb4QvomGdL1g766aOcvz1QaybtgThfGP0W12Afg9l
	TW/N5UxTmlnftamevxF+QU5VAZz9GXksLgn50OMuRs/EvRZHYpXP5scR93lm1mX1hJQt6wM/8jF
	sOtRNEnQkFuU5gmvRg08gOuLVC8fj8rvFg32FmAMI6zDPkE6gnAeFcwSxbxeI1yakqSUzYdwGqJ
	T1RA8CBYc9Hu+rRp27XDq8KYo57yKBvgrMpaH0OSJs9vVyh9cDR0BIdx3qD2Q4PpIRnwu1GY3Qz
	YcExA51pf/t40E1dNPWhhFaNUEwklHakfGxo1oAAaFN0rATSE1/7b9ycUGLQ4R7PT9wwdTnTZNJ
	YgfHwXLMkcZ9xF9zR3jcxPKKGPzvl6EKUBknsqE4szQ9deSI9u3ALoikkuzgxaaJ2CMb9n8rElh
	kv+isxA9Dyym3w3+gYBrghxZq9tuLZodhAeBonjxpWN0r9sN56wqWd2+K+pZLUyWTTMeiWLRZLM
	bsHbSGGnoGxLmLlIPHVcoqdIEdcCt0FXwe4pcnB9wP91a8pP1id3zLlm+B1CXnVZfWiqInXrbFa
	KwFzt90+6sYkY9dpiGgqtRrxXOm9r6OPz300uQ+tp9pIGoS52ahPG
X-Received: by 2002:a05:600c:8b84:b0:4bd:b873:dc9 with SMTP id 5b1f17b1804b1-4bdb8730ec3mr76421965e9.16.1797848555043;
        Mon, 21 Dec 2026 02:22:35 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:34 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 12/14] hwmon: (tc74) Register temperature sensor with the thermal subsystem
Date: Mon, 21 Dec 2026 10:22:23 +0000
Message-ID: <20261221102225.3299763-13-killallthehumans@gmail.com>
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
registers temp1_input with the thermal subsystem, and a TC74 can be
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

 drivers/hwmon/tc74.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/tc74.c b/drivers/hwmon/tc74.c
index c56c8ab421..4b2f1d2513 100644
--- a/drivers/hwmon/tc74.c
+++ b/drivers/hwmon/tc74.c
@@ -89,6 +89,7 @@ static umode_t tc74_is_visible(const void *data, enum hwmon_sensor_types type,
 }
 
 static const struct hwmon_channel_info * const tc74_info[] = {
+	HWMON_CHANNEL_INFO(chip, HWMON_C_REGISTER_TZ),
 	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
 	NULL
 };
-- 
2.53.0

