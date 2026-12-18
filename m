Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574812;
	b=V13Wh8hQP+aCEl6Tu2NSRJuh5t4SP5/ZLgD7tJJSBASAZ4uIqPjRR3ZslVjLEKVrrXiB
	 Lw3hb2dp1EX4PbPJ++BH7WCfWAV2n98FOU2Bbqo/7CXBlb6zDAnZ/F0nylf5+drKVkkmw
	 MrMJ0pAG7EFOleRQcHQ5vAqAIqVjeohLevtpg/oc1BTpeu8ouzQL9v6I3s47uzKS60oTe
	 cj+j0uw7yQWLkDvayEP9wprIDQtVX2zCnURzJCSwNrU8CdzmzfH2ZA5c1esbpC7YhL+FZ
	 pcc2/W0zK6UKDLMOdu/anPvYxRXLksRhMBfbJvvD6L3Zm1Z/v0/XEWlFSbbw7xWaInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
	b=XlBaqMnEzcYc496/1X9pGz89oYbV/HClzVULGm641A4FPptDvmzsgA2knyAuYPfvI/Cx
	 3iM+9WK0Fo/vmzHZFDKsr+vGrABiq7mSDZsgoWdlTmaQOb/gbZ4doMQmMHWiVVXMSvEBK
	 G/5KGQvAku/tSqMu0dyseOu0vnKhE0QSMQpXCUJW2IKQlG1+2pIYiAqgsOb53t/+K6j7N
	 HE4TNO+S4PTqlCtu+GzbRjnoh+CnpVunhIIbwieuYoWQLZReWS9rPKLozh5CRZYPixXid
	 bK2m7rZ/8bLx+fguCvlzh5qp2XuC+ZW/oMsfpDP9SzoVmwOlWLZ5IHecl0GJnAQx7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZgYbzn7;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977FF606A32C
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 06:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977FF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZgYbzn7
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so124481eec.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 22:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574811; x=1798179611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
        b=qZgYbzn733VCqU/ukm37hT9YmbhulDV3JXHFPmz2OuRYShfM5JzIeAGklu4IYNe2d+
         YY8XE2QhV0aTAToZxWHz5iw7DalpsFpOEoPI+p/IoN+JrSHlXPrUIKmmvS1WoGd8lk9R
         uldoMTExUb3W7cKumUfLYWXJOcVoBtGjkr6MbjskBh3qsrpjdWXNbhD85bcp2+dFdT7A
         pXNt4VjuI/wAwUMaJoItVCGoNGIWZBc3NHtDmRyenwTQS7RYcnWHNwHVIApQhoTvbaLe
         bPU7PAsREH02WI85SdiZGve5mXdbVDsruEKUH82VhOQEOAgXKM7NxKr95XhcRug4wQBO
         5CvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574811; x=1798179611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
        b=RuYB5bRTyjW+JltaLnCmDJkcJZkZEhYSAMVA3Kh3h5Mgf4Y68ixMylrE8NOLlaePaR
         37NVdpFgrp2HohYiSSg/bBopPyoY6VsO3SfzO0skK0zJ/1+glrxxU+rwDEQLXdCxVnA3
         WkUS5a/FzePtlgwfEOKmkFA6ZVAah4aSdVdii4NUCFdIW4M/lFl3qTwO0DgBxJLz4xg7
         akmE2jYNCI7ciGhLFjebIGIdTG0ey4TVlIHm5ZUWCkuBpdJ0OVyKFFac/g3+qV4USiBh
         8BQhw7ZHhUBqKIRJOlqBkQcjRuhU5eykgU0axAoFX3jRFqwqFM9MmU5z1SNvJroC0tvf
         xtWw==
X-Forwarded-Encrypted: i=1; AL+hErFuJLxADpnzPNXN6mqj7UrSmDpT+b6dGVhkBNyef6QPdNsXOlN7GUFS8Jy5AeeXlZXdm/yZPs1jppBq4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwLeUARCEIQ3NVPlaJUuKn48C9WM/jLPs3bnFiN536kr7ZJaeA
	MFLga/EzZNXnbpG9WnDitL8y1rwBHxAYk96bGugLFdOjBi7kGGm8ZYdy
X-Gm-Gg: AZFdTZcb23XNbE2qXQFflyZBJLyJPbu9H4oJF/QxeVwa+kv7F10BDBqE1WCG9LyXqmf
	819IataBcqleP3nyhKw2HmC9JHKpTY4LMI7zklglbHsTD7Iu7g2TGplox5ytkx+BzS89A1YBe7N
	3xANIR3+Pzy1cZpDG+cn77y6McnhpF5gsHTFmaKPpFD6jZEdS29HpBOyo0yzJ+sshXLX/vnapgx
	Asy3rLb0HuycufgbFt4TS7pZaALEC0ZBZ4zqgwKaeQahqvweYmIhBC1xmcdW5FBWwzh2wwwRjXL
	pmpoKNZn2LvlZNiqvXJ9qyCrQMKe2g5NGNCmLeFhkZY0hHaowSmm4IwMcaS0hDKq9jc7Z7w+iAQ
	1Y712ngamqoBpC4mNx9huTbVCWamvcaCy0dkXk8HffMTQ6dv65/sQmQis2Ia9119VFv0v0HAKs3
	0/WIhSuiEczUgPc8iWEgQsuY6TY01ywjB4+5YPcwowdpkQXJsRbzwYW9Gy3bZ97OE0mGz1WBaO1
	7VZdp2celjl1fxJqv5KtwcvrgghSa/8TsGLhhkkiPDJLDzvT72pakck2HJ2OWYiC4c7ESw0oaCo
	9TwS0xntdzGqCFF7Q0REYcd3bubRAom4C9ylJBV5Toieuw==
X-Received: by 2002:a05:7300:748e:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a84d4fec7mr1379765eec.7.1797574810528;
        Thu, 17 Dec 2026 22:20:10 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm25260699eec.5.2026.12.17.22.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:20:10 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-pm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] fixp-arith, power: supply: Fix linear interpolation overflow and VBAT-to-Ri bounds
Date: Fri, 18 Dec 2026 14:20:01 +0800
Message-ID: <20261218062003.2728167-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

As suggested by Linus Walleij on v1, fix the 32-bit intermediate
product overflow directly in fixp_linear_interpolate() instead of
open-coding 64-bit interpolation in power_supply_vbat2ri(), and audit
all 11 call sites of fixp_linear_interpolate() across the tree:

1. Affected by 32-bit (y1 - y0) * (x - x0) overflow (fixed by patch 1):
   - drivers/power/supply/power_supply_core.c (power_supply_vbat2ri):
     31 intervals across the 12 Samsung SDI VBAT-to-Ri tables exceed
     S32_MAX (up to 2.19e10).
   - drivers/hwmon/ntc_thermistor.c (get_temp_mc):
     14 cold-temperature intervals across four NTC tables (ncpXXwb473,
     ncpXXwl333, ncpXXwf104 and ncpXXwm474) exceed S32_MAX (up to
     6.54e9); binary-search lookup bounds in lookup_comp() are sound.

2. Audited and unaffected by overflow or lookup bounds:
   - drivers/power/supply/power_supply_core.c
     (power_supply_temp2resist_simple, power_supply_ocv2cap_simple):
     products stay within 2.3e6 across all in-tree C and DT tables;
     their descending loop bounds were already fixed in commit
     093d27bb6f2d ("power: supply: core: Fix boundary conditions in
     interpolation").
   - drivers/iio/adc/qcom-vadc-common.c
     (qcom_vadc_map_voltage_temp, qcom_vadc_map_temp_voltage):
     products stay within 7.88e8 across all VADC maps; ascending bounds
     clamp before interpolation.
   - drivers/platform/x86/{acer-wmi.c, hp/hp-wmi.c,
     uniwill/uniwill-acpi.c}:
     fan/PWM scaling products stay within 65025.

Patch 2 then fixes only the remaining table_len - 1 loop bound in
power_supply_vbat2ri() while keeping its fixp_linear_interpolate() call.

Verified across x86_64, i386 and arm64 under QEMU TCG (34,973,472
table points tested across Samsung SDI, NTC, QCOM VADC and fan/PWM
curves with zero mismatches after both patches, zero undefined symbols
on 32-bit i386, and W=1 CONFIG_WERROR=y builds across all 13 translation
units including <linux/fixp-arith.h>). LLM tooling assisted with the
treewide caller range audit, temporary KUnit sweep and patch drafting.

Changes in v2:
- Keep calling fixp_linear_interpolate() in power_supply_vbat2ri() and
  fix the 32-bit product overflow in <linux/fixp-arith.h> instead
  (Linus Walleij).
- Audit all 11 in-tree fixp_linear_interpolate() callers and document
  the second real overflow user in drivers/hwmon/ntc_thermistor.c.
- Split into a 2-patch series: library overflow fix + power_supply_vbat2ri()
  last-interval loop bound fix.

Link to v1: https://lore.kernel.org/r/20261217105111.1325580-1-li.richking@gmail.com

Li Ruijian (2):
  fixp-arith: Avoid overflow in fixp_linear_interpolate()
  power: supply: core: Interpolate the last interval in
    power_supply_vbat2ri()

 drivers/power/supply/power_supply_core.c | 16 ++++++++++------
 include/linux/fixp-arith.h               |  2 +-
 2 files changed, 11 insertions(+), 7 deletions(-)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.43.0

