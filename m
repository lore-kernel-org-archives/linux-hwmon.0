Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023670;
	b=NjtRHJB4pGj8EkWcerMSDrCmh8nwkZHrmnY/exBA51rKr3JsPREOQPmVLa3v/YFSdU78
	 17tMIxnAQTNS0FmHMT3uaCrnCb9EwQJvhsFMZ0GhHCMfKsHxrLRrh/YD1SGozDqsQ06Vt
	 tm3YZ25vbqH1Hz6GXaxLgzFD9ysuNN18SRiz9XhrA4ugPZt0QVKCGbcXzYtBUPnXsWj0p
	 rnGUTsAPphbkWYemuySNpqk3LnOrdYFaRnYgcYcIEMowjfh6f3RE1hvn7gHUREd1TvaDa
	 jx4zntPILwkiaKJqIPiDGHEQg6jCUFN6TwJ64R4clIkzfRv4bo9cWHTvBAAy1jEDmSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iPHtIGuvNZN00QEADcLWT/l2o1V/B/A2Y0bN/pfq9NU=;
	b=ROhwitqHAVUUMZW+PsQPRd+YdQYpUVZlhAeh5MhqNDTmISoHwIJ7PdsmKoHMS/iExE9J
	 wjmbsY2Ks0wJjoMNmCf612+HV2S4S2i6oxpsA5pkfobHA32DF7phzDM+gEwPkxGcLnTDP
	 sg3MdRdVXzIRVFoIhCiKCOwewrik6KRecNKV0MCVtZ5HZuIV98mqLHQglYYDYZOAa3n8T
	 mElLjSdveMqFLs1qrEuw+TbVNqbCD3F/8CiYO9rJmEajNCbaxHmutiK1AyA2nyIpGZPnm
	 pLQH3HMJfgADpHOMi7BU2V/4Qx1JKel/qSs4+RJfU5dhY0xPl7MOOGPpuUucH4ZMQXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r977UfCX;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B895606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 21:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B895606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r977UfCX
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so1664975a12.2
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 13:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023668; x=1797628468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iPHtIGuvNZN00QEADcLWT/l2o1V/B/A2Y0bN/pfq9NU=;
        b=r977UfCX0YgWUga/mbbcRiyScoBqX0sE9ag8n6qKoAbVjkRNSHJCdL/8sohwOqJoVf
         fOPqssnSvlhKVpTqunNxXfDdMMnLOMSvv8hlHKFT5yIoZ52v3jdW20tJCoEWM1q4u+TZ
         UvkrlU6RZxeV+WtqFEZpsZH3raSH+2mzzUWJH+RWJOB+dl2UijVFhTdKZIH5PGrs0BvC
         5mGC4u+JTVZCAxjL7t0/paTrSLneNQgrHiJW/dqXOXifxWeysPGNxSf9bJbvV+XXkFiT
         fEvW5rFvGKufsS+LPF0oDWCVyTttHRo5q87vUbyBuPGSqIhahKfaSfoESMCF5qoGaVBx
         7J1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023668; x=1797628468;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iPHtIGuvNZN00QEADcLWT/l2o1V/B/A2Y0bN/pfq9NU=;
        b=jnGQdOVRpge6G/O/dFI54rweSj8IuFWt5WvcGbz410KeNfm9ntTIpGsKPKUjZz1BV4
         FS2Y9IK+qpKNlzkTULmtEdOBUtSoHGo8ci8tovzJqbcEc6PD+4G297BJGg8ou6NguD+S
         zguLYXKSCVAZ53UYXY2xTZpc4Z111Iv8N97q36gLvEWlX26f7qDz7dHAgrS8wqHPkRwc
         Ku4vOkVtdmTsH5eSWNBWEUTgR3nWbXYqyxVl4AECNGwQan0vPOnn/GWhZVvYtFcFcfJz
         eVyJge0Z/Dbo1hR5KKeRbVAmTMMs1yRJ1LHPnTKJ+R/+oD6BCRwUAtZYXkrxtPh2QLSy
         A8Nw==
X-Forwarded-Encrypted: i=1; AL+hErFyAEdABTUXZ0nLLM49bctvr3+jfh4onus+6WC9FYqojkpSVyy4tTqv8UFPESGEMmSgmAA80MYc1VSgxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEvdcOHWA0j+9B398EKlnjPHBKfrSgCrbKjmA5GA0nFQ+QVyz8U
	BaXD/uncoqjRiDybQaG0qh9zYdUGhhCOTYRgQILRjL9KxIHPvDcTlm/t
X-Gm-Gg: AZFdTZfdoTO/i7saCYfNT3hgmdIIfFuWkjWi83O2bDLrUf62Nlg1qGbE0blsA0yUSUU
	Jb7Y+QOIswTPlDgqpUxK7gOPba/0irD5qfztvmHvzPLGq71FI2PNE6AVB31hAER02iwx0Ea+n6A
	DAXgmONOHWVZ6PzovXArkZ0VYgM+DQkWyHUKq1Ev2I8CjC5vfqbbwMwq5IUbxLkFhErHI3Uyhkt
	vP6/LK1uNlZo8gfhFDd96fRdv2AmAYWb+yM2TBcETCVs+jk4vthCrI9tiUKrYS2Zav5WiwJmXtQ
	+ZiSyCkWTKaqeefcg9EyEqBK9Mk/XLw83FR8oLxjEu5GFTUSCAXkIbNxF2kNTLlsD6O9c4dzN2w
	iMaDiQEsFp4KXurOw00Kf0AxTaUfmU9Eq5E/KOjxZX0z++aJl3gRt46h06KN4o1Tq0X6xgJGb/+
	ZbB9EMNT35dU6sOJ6g3xBdsbrckh7wMEt7CA8SMEVGRnV8yEm/a58mknGlWKUSANCrInBdF7N5J
	CgGNsI6XApXaQqvC+RfakB34XnQa3TycAiEIR6MzeV9n9tYfLakIJhq4aJwbIr+unjaVyNdfnow
	6v28V0VithmeJEgonnaS/SHasfanKlhsjg==
X-Received: by 2002:a17:906:ee86:b0:c55:4874:e8f2 with SMTP id a640c23a62f3a-c55d10e33cdmr305825966b.15.1797023668289;
        Fri, 11 Dec 2026 13:14:28 -0800 (PST)
Received: from CachyOS ([176.33.117.255])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09931a6sm125253666b.39.2026.12.11.13.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:14:27 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: linux@roeck-us.net
Cc: jm5905938@gmail.com,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Change my coretemp entry from reviewer to maintainer
Date: Sat, 12 Dec 2026 00:14:00 +0300
Message-ID: <20261211211400.537276-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
References: <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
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
Content-Transfer-Encoding: 8bit

Guenter invited me to add myself as a coretemp maintainer when he
applied Aveline's maintainer patch. Change my entry from R: to M: so
that I can help maintain the driver alongside Aveline.

This changelog was drafted with an LLM-based coding assistant and
reviewed by me.

Link: https://lore.kernel.org/linux-hwmon/bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net/
Signed-off-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
---
Thanks for the invitation, Guenter. I'm happy to help maintain coretemp alongside Aveline.

 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 7a91924d8da3..10e58cdf1127 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6910,7 +6910,7 @@ F:	include/linux/coreboot.h
 
 CORETEMP HARDWARE MONITORING DRIVER
 M:	Aveline Noir <jm5905938@gmail.com>
-R:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
+M:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
 L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	Documentation/hwmon/coretemp.rst
-- 
2.56.1

