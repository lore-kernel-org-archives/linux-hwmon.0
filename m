Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373166;
	b=GB+d9NOK4ka8znqR/PimaYBhNSr8Zf9j44PNAGI5QxUY8AGmXD35zYOBqDDM0VXB2JrK
	 UqutJoF1kYC/cRJSV8HRBjz4Wey4de1okLIaN5Txfia+J93H9vFZH1dhzrqThG8tVyWhZ
	 90R8MIDZiKX5GP69Q5bf5Yt6+naHnlpoNyP6hJsuM1tJgPWZqXRckhHnZVwPQpdICYKKu
	 8HuBMRU+CJQyAH/50Qa1EFj0Y62jiVs+N5PKwJ85k7+QRjAKpAMAI8L4j0Kx0xSTUm5Ll
	 v35N3qNwH933OUr8k4qgR2W79v9ghcPiRnhpUCZ850cmLkcuk+eykc6CdGsYCaSUldA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jKkhfua6dQDP2cD5dTEdJ2WR8ei3FCwWhgjXg5T3EDk=;
	b=NmnSmfTZlbZUKsi1LSZhylzk3yclgpU5fUiAADUFvihneUos7+WFUM1LbhBRPqBL0Anw
	 2MCojG+k/C/ajAOXxbCLJNjK6bTUnr/QaY9pSUjr/CrdIrhSTqRHeVvXBbzKfvg3zwDnI
	 l3R4XNPVXGHsdZdTnqBe6bFmb+2c804xROyE6vrhJ6ZROlAme1ju2YhP9vVPqMsLBX+IJ
	 ZGyjKbwX5cCGiAeGSJ6gmI52oiUwwbf5Svrt8bePiDcomfRIrqxL642ZcxIwQl2C9iPyJ
	 S5DN8TppEANApAut2l2xj47acqSis8t1xoD2aUZ3xgutLkh4rBN+5cnzFGFt8R4a8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dXlpma/e";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12061606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 22:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12061606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXlpma/e
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so816177f8f.2
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 14:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373164; x=1797977964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jKkhfua6dQDP2cD5dTEdJ2WR8ei3FCwWhgjXg5T3EDk=;
        b=dXlpma/ecR5SEzqvvT53qnVmTvDelOwZKmCT4fXuDsIMTsEuFyRBKhO+lYHLmryMnc
         vX0r3veikT34/n51EUA9c3OwOSckqhqwpEHmhMyoSXKhuPYNkTHMZIBUvtSrDNxzaFKm
         yo2oTZtt/VNBB/7l2pBdOrt4afdaUZXOEnEC2EcLNAwqhv9z0VKNlZpIwaZdPFvScmNn
         5P1TZmFanpATwa6o1nkJEf/1bSFEd0Jnne6MWUFZX2jzedSqGqahv8TSGI/KtybTAzRx
         uuSY+tptib8Nim1WQZAV1CjwR+EtaKV7oVc1Uj64wozpMtBs7dHoft6DHktnb0gmE0kC
         TpFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373164; x=1797977964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jKkhfua6dQDP2cD5dTEdJ2WR8ei3FCwWhgjXg5T3EDk=;
        b=n/PxVWQDibjvOfCY+QrYqaICYXlIHnxcsiAgvPUZQe/L8a8wbg5CXkAVBOz5rdld3k
         Fr6vOsUJLtv48Gy8sqP91czkN91JJEwL9ds0h78MrE9Da2XoPQ0S4mH5IIANY8aourp1
         dkQkJRqKZOYTT1NHj2GGZs1Y/F03GBF3SseYwp1bM5kgZNkWudMoGgy3ZFaKbZBs+H3N
         DOKJh3KQFFV9ay2ZBgDTc7Jdzew/zEyAn3y0mEq4+qEGHxBOzTWbH5uXMLUXMdhQgp9U
         BqSbuflhEegG/mV+tG2WwRSOtSQdAZUpn/7qirqZ9AqQIsmQ8d9kH01fu7g7CM/OL/N4
         O+Ww==
X-Forwarded-Encrypted: i=1; AL+hErGF4RUBdS2c+i5M+2MpCqrGv2UJ7q+aAMTSfVWuJokXbG6nA6xXuUsBnAJmd2yshHaLQBaCYOsx0vNyQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHh79Qg2NtMhTeNHebI7vXoWik4ZYlhnmPGk9W4SxYO0hfE4YOF
	/ET/8HTM84hRofWuWYVlJ37CsAxl9iox3BHgxYLW456kbjWfhRHlF8sQ
X-Gm-Gg: AZFdTZeaFJFfGdvx0TldBlgILZ+661w0AvBM2+TWYaW6D3EucyRYIlKPPl3ajbaPzdZ
	d/0Uo43y27TZYjp3ZeJqrqm/htgS4DrxD6cSYes5WW7FKPO6A1FWBRvg3WDpJZVtMu3UW7uufku
	rnVgW9yZgpipH3L7lVbRYXQTjsmlML7yybWsziCyaVHdiOq6KkTP2k6bX7u30uxBaX4FQ9ahIPT
	kygLzWbwkW91akNHLm6A01R33Ejvkgd8VEYRQQkVBDsnuS64EWB5F8Yfq5+wYiTOnwo1Zw3TEas
	jXqsHYqQPPoFv13e01LsV/hC9QUWWblHHpfVp6106uFum83e+BmRQO/7FuBIA6AlRnQljMw20mY
	ZcgTsjW7PmBKo9ZiaF8QOmiZ5OG3L8xiZlUYwQmTpiEntvRi29U3PUoLYlzk59/9T+3r0Zpu6xJ
	3S8ZbHLJqSMRSE2PeV+AcSvshgl5Hi8iNlhvXkQmVVEmttLVpCd6zR2RU9JnipuPn/fmejt4bUO
	JTJ+ZYw8iirGnOeU/RaJ07FKCGzSFU2qkOGLr41QyzwQcobefZMAI+A6I770GUk+xSqdQyZzSYa
	jFzzfiJmlweuyLD2HgMjKR1vST4MbKej7G4stFpur3FFdTjbki2Q0e7aSDHxa8u5w4w05Q5nttA
	VOHtd57ahtw==
X-Received: by 2002:a05:600c:6207:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bd92cfd3fdmr11902135e9.7.1797373164000;
        Tue, 15 Dec 2026 14:19:24 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e8c5sm1221348f8f.18.2026.12.15.14.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:19:23 -0800 (PST)
From: bizzehdee <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	bizzehdee <killallthehumans@gmail.com>
Subject: [PATCH] hwmon: (nct6683) Add fan control for MSI boards with NCT6687D
Date: Tue, 15 Dec 2026 22:19:20 +0000
Message-ID: <20261215221920.147435-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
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

MSI boards with an NCT6687D (customer IDs 0x200, 0x201 and 0x207) report
their fans and duty cycles through nct6683, but the duty cycles are
read-only. These boards control fans 1-8 through the same registers that
the driver already uses for the CPU and pump fans of the NCT6687D-R: the
manual mode bits at 0xa00, the duty cycle commands at 0xa28-0xa2f, and
the configuration phase handshake through 0xa01 and 0xcf8.

The out-of-tree nct6687 driver has controlled the fans of these boards
through these registers for several years.

Enable fan control on the fan outputs of these boards, so that
pwmN_enable and pwmN become writable for pwm1 to pwm8, with the behaviour
already documented for the NCT6687D-R: pwmN is only writable in manual
mode, and fans set to manual mode through the driver return to automatic
mode when it is unloaded and to manual mode on resume.

Link: https://github.com/Fred78290/nct6687d
Signed-off-by: bizzehdee <killallthehumans@gmail.com>
---

Notes:
    Tested on an MSI MAG B550 TOMAHAWK (MS-7C91), NCT6687D EC firmware 1.0 build
    05/07/20: pwm1-pwm8 switch between manual and automatic mode and the duty cycles
    written in manual mode are applied.

 Documentation/hwmon/nct6683.rst | 13 ++++++++-----
 drivers/hwmon/nct6683.c         | 23 ++++++++++++++++++++++-
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
index b6fb59355..8cef7fab5 100644
--- a/Documentation/hwmon/nct6683.rst
+++ b/Documentation/hwmon/nct6683.rst
@@ -57,9 +57,11 @@ Fan control is supported on MSI boards with an NCT6687D-R (customer ID
 pwm16 control the system fan headers that are present. pwmN controls the
 fan reported by fanN_input.
 
-It is also supported on the ASRock B850 Steel Legend WiFi (NCT6686D,
-customer ID 0x164a), where pwm1 to pwm6 control the fan headers reported
-by fan1 to fan6, and on the ASRock BC-250 (NCT6686D, customer ID 0x162b).
+It is also supported on MSI boards with an NCT6687D (customer IDs 0x200,
+0x201 and 0x207), where pwm1 to pwm8 control the fan headers reported by
+fan1 to fan8, on the ASRock B850 Steel Legend WiFi (NCT6686D, customer ID
+0x164a), where pwm1 to pwm6 control the fan headers reported by fan1 to
+fan6, and on the ASRock BC-250 (NCT6686D, customer ID 0x162b).
 
 pwmN_enable selects the fan control mode:
 
@@ -70,8 +72,9 @@ pwmN can only be written in manual mode. Switching to manual mode keeps the
 current duty cycle. Fans which were set to manual mode through the driver
 are switched back to automatic mode when the driver is unloaded.
 
-On the MSI boards, the fan curve of each fan with a pwmN_enable attribute
-is reported with the following attributes, if the curve sets a duty cycle:
+On the MSI boards with an NCT6687D-R, the fan curve of each fan with a
+pwmN_enable attribute is reported with the following attributes, if the
+curve sets a duty cycle:
 
   * pwmN_auto_point[1-7]_temp: temperature of the curve point, in
     millidegrees Celsius
diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 2c5bae0f0..13f4de305 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -1871,6 +1871,26 @@ static inline void nct6683_init_device(struct nct6683_data *data)
 		nct6683_write(data, NCT6683_HWM_CFG, tmp | 0x80);
 }
 
+/*
+ * MSI boards with an NCT6687D (not -R) control fans 1-8 through the same
+ * mode, duty cycle and configuration phase registers as the CPU and pump
+ * fans of the NCT6687D-R.
+ */
+static bool nct6687_msi_fan_ctrl(struct nct6683_data *data)
+{
+	if (data->kind != nct6687)
+		return false;
+
+	switch (data->customer_id) {
+	case NCT6683_CUSTOMER_ID_MSI:
+	case NCT6683_CUSTOMER_ID_MSI2:
+	case NCT6683_CUSTOMER_ID_MSI3:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /*
  * There are a total of 24 fan inputs. Each can be configured as input
  * or as output. A maximum of 16 inputs and 8 outputs is configurable.
@@ -1918,7 +1938,8 @@ nct6683_setup_fans(struct nct6683_data *data)
 	}
 
 	if (data->customer_id == NCT6683_CUSTOMER_ID_ASROCK8 ||
-	    data->customer_id == NCT6683_CUSTOMER_ID_AMD)
+	    data->customer_id == NCT6683_CUSTOMER_ID_AMD ||
+	    nct6687_msi_fan_ctrl(data))
 		data->have_fan_ctrl = data->have_pwm & GENMASK(7, 0);
 }
 
-- 
2.53.0

