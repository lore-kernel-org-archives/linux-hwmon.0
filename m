Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390562;
	b=tE9XkkD8L7jGe2CYsDx8VCbu4eGcJXtK5KXN2sLpbZlY5nfsgDuO4/J8v5J3YvjMC5LI
	 soihQnaokARhsLXdXJX6CraY02UEB75ToRBsXk0WQA+GUhB4gHO4CvMHnw3R7cpb6ZX9J
	 JFC6hVok7pkZfRODkUNGCxmTEUulRl+2keuoXPC6pK8yeZgWt8qsWYugXxr+jJDhjYPt9
	 WYGaidpnqahUp7OAuAFtrgASfAlL15FLeN9J7n2wrlUSlPhkcBBxHsjbG7AR8Qu+h8E55
	 Skf0MBHiM1N4U5f3ACaOc2BiVAMgCCsJEx98WmVB4fqsZ5ETP+60B4db80gCuL3y2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
	b=HRSmnMoohHMNeyUBOQdSSv6oU9bQV2ZwxGkVpPUwYYyyYGlBC50+CwXSW1WMOTGGJVOZ
	 W/pb3CLGMSPv+oOH7nvIjlReAxpd2DLM1o7p1SoXMKVZJqQSLfWRzLPNm6wK7Ljtp0/tf
	 brVYGSGh0y8LXLPNLlra5+a5ocApOy+L7nYqo7+5Xsgdtjll/rsi+jXJKvJTgpvvivR3O
	 Qp1q2GsNwoGlhnF7ImUVCqekWLZA5e++MMD+kYaOEqNyLSHCVbgs/Ok/tJX/IxMuCK3dw
	 3C7YkE85uzf+8t8SSHz3NOBCslqjzEbaErbR6fypYLJIAENrKpuMfVp5qZ2pg/nWltQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTnbEKwE;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2B0606A68B
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 13:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A2B0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTnbEKwE
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-380c28f9e35so2041094eec.1
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 05:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390561; x=1796995361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=TTnbEKwEeYQQJ7OSorvy77O3gJp3FddLBwsAEP3QqkIn1YCObiM7Nzhs+K5FnMwZtx
         dJvU/tohZjm+v4xa+/J93XBPOQMD/dhyDTCarrNtDp/UfuO3eYM0vyZUmB8lMlM3856C
         5mDMEusAsQBLx+c1VocqHH0Hg51h1lucDfclwr/PnBNFeqzhb3uO/RjEy/5xJDMjrdWQ
         dsfxq3T5tBQYToQ3UR+OOxRfCk8h6gZBjasvHzuZ3TSqaP1zHOEB2CZE+lR99pykM8fY
         RlLT2mEf4tol3vjyDhIldJjt77MYufW1hbuzBWWbj2hXZBk77S0mlkQsoCfWV2R74KyI
         +gtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390561; x=1796995361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=r+h2AUpq9T1bmsMLVLhHbhRVO+c2/cacX89zcGsApdpGp54qmqa0+uDf/3l/USzpCj
         hgrl+stN5N3dJwzZxue0HIXUz0AM1i6Q/sYPciT8P51A5VwWzRaJ3lPOX7engoNN00Xw
         5kIGWNHdhTvh9Ogf8QRgamjZinpn6OXxJr8fV48SECZttqJMUnr4AehPinhlOu98B/IG
         zkxvphZBGc8vreVOwTPM7PDyGGHdvZZOVTLhHW5dfgsrPgX7cD7gtI4kB3M6EpNhzByP
         iF7KD9+/JJQ93aVD7kEmHlaXr9F0jdxfFfiB0nzWuRdAi6xv/T2DgGmK/7MSuC0ZZX1I
         kEig==
X-Forwarded-Encrypted: i=1; AL+hErE75iTVl02VeQdSWKewVGAOyawXotrV72Qn0WK5KCle3/oJ63H3I68zcPFWj/cxMrkWuKvcykF+ClL5zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtemIql6s1YRj7Tt72TiK9rpaYSYcOjk/cRRVIfZusPMw1lFum
	8ZQrkG0CEHAes5MsPe7JgZWVl7GvQ7sYlxp0tyi6eh6FWvMTrrrjG10=
X-Gm-Gg: AZFdTZfrAh1D+d5Aquh/RnG7JUiPKzPbTTBdDb2OLIPRw6HCf1/vZN8+fT0P1I2Nafi
	Lfe9CNnIyLE2zuURBfsVO3S7cTOLpn7HBtkXimRrtzwefCCjwB1Ha0BvSSQiVTW/Q3ruR9qx3bD
	bW1+kp99/H/ud9FmhN+UwmDRwWjP3zWcHfysT3hRtVd33kxrahMJSR8UdDD+rx9nXjAaodX+uy2
	LzUmgiVLl+sMZs3+BuLD6pSR16DDWBMSYee3GvCqnpO8xWZUwr7F/Nq1+RuZgTjs5GGpt5KWAus
	NCKsXv2bN+V98r59E6O1ppgoR7EMvTB8n2iGoNXnKqW0uzIlbthdew93om/Ss0Mbt8KLnWnRpJ7
	FBFLzlcuVBUU/qB/BZLPhhK5fLESlOX/rJ/Mn30k4bobSHX8QB84WS7/Lt2HrQ/OmSE42h2z8jr
	tK94BOMbebu9O6MMYZrbOepKLGXww/+Bo9AUISMev7JV4cEtWpwauTI3IgZFi+iCUyVyuY57UNV
	xzS4H1jTdYDH0pDqM6/JOwX21gCwU/m6x5B4ZyZCqu2YG5/l5fwjEGK/Lcm1amUhw0rSsUHpztO
	YlNe4/34DwaDOqHtrQ+X1LUROJo57QF5CV3ZfKqknNK2Ib+s5V2WUW5yuVDVBA==
X-Received: by 2002:a05:7300:4312:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-38742d574b9mr7045174eec.13.1796390560687;
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 09/14] treewide: disable other rtc's in t2 macs
Date: Fri,  4 Dec 2026 08:12:49 -0500
Message-ID: <20261204131619.5059-10-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

The CMOS RTC and the ACPI TAD clock don't work correctly on
T2 Macs. When macsmc-rtc is enabled, turn them off on these
machines so macsmc-rtc is the only clock.

Apple also uses RTC to update NTP instead of wallclock so we
do that also.

Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 arch/x86/kernel/rtc.c   | 5 +++++
 drivers/acpi/acpi_tad.c | 5 +++++
 drivers/rtc/rtc-cmos.c  | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/arch/x86/kernel/rtc.c b/arch/x86/kernel/rtc.c
index 314b062a1..90f24e6ce 100644
--- a/arch/x86/kernel/rtc.c
+++ b/arch/x86/kernel/rtc.c
@@ -3,6 +3,7 @@
  * RTC related functions
  */
 #include <linux/acpi.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/mc146818rtc.h>
 #include <linux/export.h>
@@ -101,6 +102,10 @@ EXPORT_SYMBOL(rtc_cmos_write);
 
 int update_persistent_clock64(struct timespec64 now)
 {
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	return x86_platform.set_wallclock(&now);
 }
 
diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
index 45459a4ca..a13716451 100644
--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -28,6 +28,7 @@
 #include <linux/ktime.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/rtc.h>
@@ -845,6 +846,10 @@ static int acpi_tad_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		caps &= ~ACPI_TAD_RT;
+
 	if (!acpi_has_method(handle, "_PRW")) {
 		dev_info(dev, "Missing _PRW\n");
 		caps &= ~(ACPI_TAD_AC_WAKE | ACPI_TAD_DC_WAKE);
diff --git a/drivers/rtc/rtc-cmos.c b/drivers/rtc/rtc-cmos.c
index fa04ece15..f930a36d0 100644
--- a/drivers/rtc/rtc-cmos.c
+++ b/drivers/rtc/rtc-cmos.c
@@ -33,6 +33,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/spinlock.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/log2.h>
 #include <linux/pm.h>
@@ -944,6 +945,10 @@ cmos_do_probe(struct device *dev, struct resource *ports, int rtc_irq)
 		.priv = &cmos_rtc,
 	};
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	/* there can be only one ... */
 	if (cmos_rtc.dev)
 		return -EBUSY;
-- 
2.55.0

