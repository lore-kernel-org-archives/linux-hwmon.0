Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431369;
	b=Q5YOTLkNRtW7wEoqdHfgtCqdG4rNnm+jrxCYd73pAuO9rAslzmCowjgWoubJhosMW2ZU
	 Cje6W1SAou0b6JHMm6QtQHG/6gXbd3QBooFe7DuX8jcw7dgDU5mxZrl6LHa9mXwAWZXlC
	 po2hFlEDPg2eYqSvbpvA1bKJvr/8o16n+BsCigh36iG5mNgkv52QidB+rH5LAVVbb1Wmo
	 M2VTRzvZSTkKEwquCBFTVIuuxT3C28t+p1KL+e0+Xu6wSnTsJOLckwY4xF/eveqExsUuZ
	 YxYqTILnXWmEpBejg4Vs/IHavObFMo41f93QbB01O2yedcmleFROyhvNpFF71crEWyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A/jO3a6eoLz0i0jpB34GxV4HwTIDrVJGdUo3hgxB8QE=;
	b=Va/nRw9yq2ACu+oYJntsUXL3zX8fgWrgHBj4eRBzZJAxjyRh3AkMZq3bBdrn2CgN4aCS
	 7BDB9OmC2hhcnQrlwuAS3O7mtTpcj+25TRk5WV9oAofujOkSBdzp55KLthyQWnujGFUbe
	 td6KwZKSlctdX5NfhAlFqaDJp6Al5rigeCYz5qHvKWCLfN7QazaHxWRKx9u8RN+iTJs4P
	 KqfMy4EcCGh2JT22JiFBKHvjQPTXV/JFcNkxp1lo8gU/b5TdrEBn+70rHBAoG0QszHqQY
	 hDiOpsVag+EhNUlnKPxRd1q+VNSEGk01iRcFriijMDZa7Vrck8HeDHIiBcnxFmyKstg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ4mBA2M;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AB6606A320
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AB6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ4mBA2M
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1601851f8f.0
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 06:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431367; x=1798036167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/jO3a6eoLz0i0jpB34GxV4HwTIDrVJGdUo3hgxB8QE=;
        b=QQ4mBA2MhYa2ZoNBfYDcQzRzrqcCsQRj+9Rp3XptAmIHpY7Qo0kOK4s1xIbadM2y7k
         Y4JkbQpfJvB6rplN27uWxYelZPA/03dul/d9aqSdR71cx3ydrxSdhpMho5HpnMzdgwf8
         CbmZGBbvqEe/Dr5fPTixBOgKJoD+ESXHbFr6MAoPprxAw/N5rOi++ifIMqq2ptya+rLX
         uq8iLhgQiwiowD2+nbXxqYrm6RV/5i7A33cq9g6bUHaWb63VXPVciti7UTjVeXyiRXv5
         H8z963nM3LjUW4rxmSQHHCa0t5xOAaFiylX89Y4Y9Jrs93sP1V3w1JJmFr1dSEjSMQsY
         lJdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431367; x=1798036167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/jO3a6eoLz0i0jpB34GxV4HwTIDrVJGdUo3hgxB8QE=;
        b=z52f2IdaBv6LxYezSfewHZ2DG1Bq9g46LTzXELz8xrq/vvKDVxxHs9UUGkOc6O4BJE
         0zAVSf95qaE9fTB83QJSz7OsFrrL181hsXLMnIycw4kpd/yMeJcG5vlg1SsgoYwHLDVY
         kDXk7S5HOt5uq5aOBXXvN+cG+i8AlttitIurze0VVHy3W0WKSYAOOWdYIGj6dpdr20Tm
         F1gNPlb7RmkovBPDKWgm4ZgX5OW72vwOnCKL2dEo7aOVT9QOgkmPeuxHP4EmMgF+Wpde
         hV8rp8AeIk61wnGey1yLuIgiBYvEqA7snal9lIMFLK9jArPydOaf2sT5U+q1iqyehTOZ
         lddQ==
X-Forwarded-Encrypted: i=1; AL+hErEVsyMarxBb1uEaZhPuXK+QKsZ8wYPmh/QpQjz9uAdsTL2YGq2fr2jXqFiX5u78kskd9cZNeqeDQS3OWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFAwrK4ahuwqsBFvt4M2+0MCtIY9JypdU/SckXhAGn44xBBXwJL
	ZZxI4wvieOkyJJL9VpJShL8s0LVD5FnX20jWs1o+aH4KiO76lKmvAMuS
X-Gm-Gg: AZFdTZdyPulQyrxjhUMzlASvR3PLwmL8du2uEaLdPUIY0yKMMh+jZ6U3HsHG6eDloEm
	hgYawnEymIKfDXBDr6NY5tXbzPQg8CeYLOUVIo85AGxXdRJQYBf6ef3TnatjG1nQNVS5x6nvuKk
	8FvTxjMcrPlUDnX6cYVbWeZCn/WRM+xxPnRnuc01uABGyj4ITLblxXfxzAJn/z5kvNoUlfwIlgy
	iIPGfhK2Tp51hb1CReSk/YxE+NAqkw2iv+Gt4f5apIc1m+s9KEotA1tmK/FqMMoF+4BKkpoelBq
	qDTHcxygqxYaYWySQgQ6IqiDIMX8sD7Bp03QFg9o19qww6t5xzFUOGwCpydkMtsvy/uDxhQ5VBE
	Cw/z8zSF9ixWul/GOnUxrepcff5HfeeOeQ3oQOkPDWMZBNZYM1pJj7v3FscF7lp1dJFb4Vrje4z
	TDN0GSP6gzhCrCgJ6puBbJMFK58+kgxnwGKHs3kjMIS3tMrAsv6FyeJ6wxwaUBTTzgnUyQ6Q236
	UG0QGkA7hcahOdx5qgJUjjeoc7t2lZ1RFrN4Mb+KsnL9m++CAiWxk/e6RfT9n+0hzhDfsJJUsBg
	GycgPn2nEfCDpi0+448rQ8MbCIb+SuQvYwNeWlodtgRuAcr4FAQsi9UbRCx2J50jA6xqDX0izG8
	pfPtIM27iMgvwoji6IhWGKAKZrxcwmrc=
X-Received: by 2002:a05:6000:2888:b0:48f:88ad:7b54 with SMTP id ffacd0b85a97d-4ea7e41ec96mr4341168f8f.19.1797431367119;
        Wed, 16 Dec 2026 06:29:27 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm6207062f8f.22.2026.12.16.06.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:29:26 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH v2] hwmon: (nct6683) Add fan control for MSI boards with NCT6687D
Date: Wed, 16 Dec 2026 14:29:23 +0000
Message-ID: <20261216142923.438942-1-killallthehumans@gmail.com>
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

Based on the register usage of the out-of-tree nct6687 driver.

Link: https://github.com/Fred78290/nct6687d
Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Tested on an MSI MAG B550 TOMAHAWK (MS-7C91), NCT6687D EC firmware 1.0 build
    05/07/20: pwm1-pwm8 switch between manual and automatic mode and the duty cycles
    written in manual mode are applied.
    
    v2: use my real name in From and Signed-off-by
    
    v1: https://lore.kernel.org/linux-hwmon/CAMXKxQDbFcBxziyfPGNnFH2g7winuQYgar=sRof3CT7tdWS5DQ@mail.gmail.com/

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

