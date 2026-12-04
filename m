Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395796;
	b=qeXk1BKKXtHa2i8H5ytVyL0RjFm++3O4kAfAWcF2XTJgPkljXiVhOyiBy6qncM5FIeCo
	 wr8xZA8KtacV41Go49/BqXwx0Dk37CL8t726UzFiUm+lhi1mLDo0DlI4PHi3ZK4lDaPQd
	 dzSZpf8FIn2EQqdWOOiYMC/b3J1GBu/1JrApZ5D0br8nI98pk0JHIaALDFDyFPKaXUcwj
	 yiIZpMbt/z0ESTavfW2bt7Vs2YKJHHfvjZ5XjTE3CuXkzyOPBTxfQq1s8ZvE6eCM2s0rx
	 2ndquzWLNuXeOiTo58swLEZDkKPZcW7LTv52mpO3n/G3/IrdHHsC4UCEHT+AmKN9x/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/1gcgXPUOHccq8oiT1nxlAfsbQRlo1mZVnFme8W2kMg=;
	b=ZKbWU2JqKbHXFTenjNru1Ba0l/iM5rBQouISHwsrinRxJxFvJQb1cIfYI9XFHlvB6yUh
	 iQi4pkN6tbMequDbAnQRH98gniNuSWBQfh2rIDXFYX702K6sM6wnTjEHO/VsUcTyyPgyk
	 MTkqbRkyQZHBVTAVj6P0kpgDxUov/X/aknJ1S75TP7HC39F+6SSoSpjrpBapJgAHsluy9
	 8bmIpUxqykCxAb8nrCiIGyaq8lqZ3a49SGn6eIZeLXu4gZOI1kABQrCcNv5mnV5EYXjWG
	 i+XSeAyek0emQywWr1H5BWNEBcF3MjlNWAmL14PQoWv7vIwKwaiSPIRMcYNyZ0xveHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQw4vfwI;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D14606A32C
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 14:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D14606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQw4vfwI
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso262793a91.1
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 06:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395796; x=1797000596; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/1gcgXPUOHccq8oiT1nxlAfsbQRlo1mZVnFme8W2kMg=;
        b=JQw4vfwIVRpVvgGkqFKqe1e5enrAVGV4ooTtFQbzYpF3bKs0xy8fgatCwzctK9zUa6
         k3twXvXVEnSb8GbydpkjmsFD+PXDeCUsb/mGZGbZQ0NOOaxMdbfj7nZsszdyUSeacp4l
         jU3zgLPS7rQi2uymswXa2DWLbQ4NQME4Q7KvgxvlCMFLh06YW4W9xKAZZ8Lr1fZaai6Q
         hxOT4+AKcKyRUVHdgGjbpYvRxPw3PwwenSr/nZw+2XEJs6KBcdLLCPHG+af5bnjtkLiO
         WKxF8uv61j0WVI3oQzNfG7mWiMi4op6LQRcm4lDeppReF6rGs/6nM1M26Mf4KmXxWP6+
         Sw1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395796; x=1797000596;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/1gcgXPUOHccq8oiT1nxlAfsbQRlo1mZVnFme8W2kMg=;
        b=i3epIJ+UtBIoTjiw6p5UOK++1n9z3qphi4NTKSLqkGh+geHFKpzpd0IcVWst3sNjCo
         GlpszgAIcXQ0MN2vZ+hh1fQudY3k8PUFj6EI0t/FHtpLpGLHFX7xHgwawYrb10Fq4gkx
         AWkbjGN0Pzub2lk8wJse6fMA/AIVWdR0zABGv78zAXf2Xbid01Aq8k73Q5wQTS/F+asP
         Yxjfr5vL8ZkMgclbQ3hWEb2VXkNwpTrIISoKYMaK5SvN4mt5lG6GnPH3f5nLNHPaBRNc
         0jFkOY/nbCdsvOHjYVgQ81u7HRk2APDn9rAYIEC+MGWiY3ezSNLyXTg8qrfkOWTA6hnS
         wgeg==
X-Forwarded-Encrypted: i=1; AL+hErGRvGq7h4J+bIb0P/G8tRWe0GlGW3gmVyChAWBW3NoKh7DKbgttivGJVRhKhB32qdCeQRuwnAqHT+ynJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgk6IDSmmWgKAQIo6XwOcO/bw+X4AUF/O/jGq1klNKpQwZa4Dc
	A1vivMp4A4ev/HeJwvfw+hg45j8U8nSHxmlLOTXtkE2C2LlERhIcnGSq
X-Gm-Gg: AZFdTZdtShE0REuAc0w6vfr/JBf8newK8JavL4KeSaZ/xYG7R6FAsMBB4eGkP0Fz7OT
	/ZQ2Ocl2IK4dirlm+yisgx61HC9l7utRvY2DZ2eQ7cjP16jaoxd/sYpqzGa6YVfhOrf8/qT4mPE
	GFC+6o97mEyLvX4FJqQSNCMdCDSyGY+u5Aecqqo6LnQyQDvKyTuscucoD0KZ8kPgUYt52v+vpDQ
	SCSYjrs+zQApQeqkuENzj5d4nH902qydLDNdynk6HEMIcxseCzaVPu2QF+Qq5HnUvXUBsoxRqbg
	4yivZysWPk95lKlZQOl9QfzULl71t5s8h6GCEkDnVhVn9IBWP7e9/LEDRtRik0VZup/wAUwoVfQ
	kXjErw4kTNEIpmkMyYdpVo1awyV/3GuW5JxvVpuPV2mPnV4U0fwf90+EOWprrklecUK+50mgkP8
	f/zK0LNeyYFJ+dQ6Ms0U2klPwZZNoG909Ij1VaR5alhIkd7jCcr6W7k/8EDK/8mKuyUwP/ygKyQ
	75iinS5KwMj36oE2ghDR4GQ5H1aqJTe4veBZ1ZforCeW0dYMnf+ClysIUHIG0sjgYIjO1RaHzcx
	fS4qAAEAaUiNGhvZQBXdt7WP24XUU1j+XsLodk8TJF1JKxnBNThYEN+fLraMMpsZfzHrS7h7d7d
	Q3Kw4X+XZRKgrVvAIqa2wL+KxZoC8sQo6SCx+2bML4AjpECMEzJ5PM1BJLyIXZg4=
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr1807764a91.67.1796395795501;
        Fri, 04 Dec 2026 06:49:55 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm4416310a91.2.2026.12.04.06.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:49:55 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 01:46:08 +1100
Subject: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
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
Message-Id: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ7CIBBEf6XZs0TAVhN/xXgAurZrBJpdNCZN/
 12ot3mTmbeCIBMKXLsVGD8klFMFc+ggzC5NqGisDFbbs7F6UCEzFozLHtSLIhXVY69PPowXbwa
 oz4XxQd/derv/Wd7+iaE0VVt4J6g8uxTmVmWmidIxOinIsG0/6ghNMZcAAAA=
X-Change-ID: 20261205-coretemp-core-limit-4e403bcd7b15
To: linux@roeck-us.net
Cc: bakshansky.lists@gmail.com, linux-hwmon@vger.kernel.org, 
 sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
X-Mailer: b4 0.16.0

topology_num_cores_per_package() only counts the cores of one package.
If another package has more cores, e.g. because the BIOS disabled cores
on only one CPU, the extra cores get no temperature sensors.

Use num_possible_cpus() as the limit instead.

Fixes: b89e1255c92b ("hwmon: (coretemp) replace hardcoded core count with dynamic value")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/20260516121622.1E9DAC19425@smtp.kernel.org/
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Only tested in QEMU, with 2+4 cores.
---
 drivers/hwmon/coretemp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/coretemp.c b/drivers/hwmon/coretemp.c
index 96d57fe12de6..2353d2d096e7 100644
--- a/drivers/hwmon/coretemp.c
+++ b/drivers/hwmon/coretemp.c
@@ -491,7 +491,8 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 	struct temp_data *tdata;
 
 	if (!pdata->core_data) {
-		int nr_cores = topology_num_cores_per_package();
+		/* Packages can have different numbers of cores */
+		int nr_cores = num_possible_cpus();
 
 		pdata->core_data = kzalloc_objs(struct temp_data *, nr_cores);
 		if (!pdata->core_data)

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261205-coretemp-core-limit-4e403bcd7b15

