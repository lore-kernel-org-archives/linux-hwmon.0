Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154168;
	b=isIhO05iKrS6vaDUavjaK1q9Jq1a/TcGw3iiOFbOP3+4aDw29ebfA+JKbEfZy6riRh4a
	 TQI2M2rMy/xED9JddE3PkHvFUhxFQ0dwLRrqdBCgLo5BsQZK8LkBhkF+hjil8Asfso6eB
	 /04oIxUnw5ffL/iTnqWixwyTwfFz+bBwoaNSzfXVyFytjOyhk6M+UYs7KSo60BuMGRE6X
	 DHmSKMRviaz/M8LehxEJXUE6NxYHmuzxZiAiX8Ll6q4lXq2PzwLnGRe70+871tu6dpdhu
	 Q92yHtESGl/A28DqpXmiViJG9sU++PND8mKtkubkGvg6EdMT0NRUKTab0hy92USMD0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4+JoGBtrBvzEwfAzb8ZyvN/7i2lR+akeYYx8x5bZwk8=;
	b=NzJiu9Q9RVPScjryXNuup9KrQx0GyvVP9tt05n21AWBO9nzEvIWKJXuty3D80avNn+Km
	 hkRgwKm5AkwqNr5z/qVHMtSSBe2dATUFAJVbiM8RUu9nY+1v7i0srmRe9wXG2hYj/+ZdW
	 ImjO92sotWBGRi/nfaW5MaElRaKi52KBYVHunmNXXd4qD07eom8EDiPp69nz0H3BI1yem
	 RTosSfAy1wOEKRv7wznTi/3DiUnp1140RAw4WGYEvk0mznrBPDbm8c4l88bpLsVDRCmCP
	 eLZw3HlF/8yy6UZcRYtmt+DDW8jY/C5qV55WHJqWG1owFQYwwLIipCfEVgWXfPlCNVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xawmFFkM;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA21606A322
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 19:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xawmFFkM
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so125871345e9.2
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 11:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154166; x=1796758966; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4+JoGBtrBvzEwfAzb8ZyvN/7i2lR+akeYYx8x5bZwk8=;
        b=xawmFFkMcSFdNUN9OdHrmzD9cQSxxrt3i5FJ7vsiMelibiFfTGtdV5XFB3THeeQ4r8
         PIs6OE7Jc0J6bGFVsBXcr7XXyj0nMjmrTJLHPl1mY7K5pi/1XtH2xIWb8b6i1H3IA5bj
         2ZHW7KJLnpfH/qQjNEH68oZy866pVvwc8ymtnxqeHgj/BkdxEeazDQzDnY0wbp/SS2d0
         OzBHPj+abOx/ZBSZktllOTY3VXSJxsV+P2rLVM7bUKtC5BxH1fx1AyiHK95OjdZoT3lm
         3Bel0ntzBQNQB4A4dbSHwAJl372S0NdlqDe0AibtiAEEiWOkLhzyA+gdrutlWZqNmy1b
         as2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154166; x=1796758966;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4+JoGBtrBvzEwfAzb8ZyvN/7i2lR+akeYYx8x5bZwk8=;
        b=Kr8tdEMJlWzZ6b1Fo1RW6OsJOahbJcAWotzZYKQU1U2U7Yju1rvnwbvE0pe/ZspRZn
         eejktC5XFGI3wnmjaAHxP+OVliG2P5AbMrQk/4NkBhJfHxDD05XcLZto+8FqoKewQJNO
         5Jv3fXg+i8lEhrua2vAwFe70UGd3mFHTd+spiyyo0Rcw8JFfosYgvzU2yi0rQxv167Cc
         NKFbAKZwWXTSAKjPsZDSIKM2D3JFtl3q/55Yi7WCwab+2bcRjpzA3BsmgsL0FJ7cyOp8
         KGCCep5JY7etaIdhHN2sS0TQsjhCMtutiLFFP3Hg4JBxoReeX3KrWATI2IMu1UxNOnt7
         c1bQ==
X-Forwarded-Encrypted: i=1; AL+hErE9qQF3Rif0alOJlVRDcKsH6VaBNQxyye78HdiFamMG1xG+2zSWg/g9vRiq3lgEuhBUOmSDy3CRaOvd0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/haLCsxRGyqBOrTd6NNdpTxy+uwNCWWRFU2HS+8LpspL1bO9Mw
	4WelElADagNQa4LlzZNn89lAXuIg6QNwRxbGtNuuJYtjHpwWh86CgNCY
X-Gm-Gg: AZFdTZeh9PGYGy8jg5rVEZ/MuI9HJMfriNgstP2lIeLaB65FB4uo9uZxVHLpoHcFwlG
	5Oz9/yLJssFcLH8V6BDjhxncUQRuyy5kOt7g7sKLM2Tm9/zxx90I8kAYXFcSpXL4OM/++yehCPO
	azcxzYxL0ieZa0fktU0+RAvM6Q5IQX3/ibCEsUiCb7JKklCWxa10xftV4GTWdNFjQ9dFgz83yPp
	nxqk/9tKn7y2inqlk6iGslMMCy3ze0xdPHHh7APRJmAZ8nG+05n5s8MLRtyHJDqlV9zN/KU4VVk
	uUxhQ3KIt6AwtR+vkUKn8Y0TQy5MkJJQWEN5oVGwTTfoZVqcHAO5D0dhv2AR5niQSbIyPwFA4ix
	5nOIPNOgY40X8gEvVyj95799gUAmCcnByN9nAOG1VI2bzmWbKYPhAmAHJKXfL653sFdKXXARPxV
	cSpTeYXIQ3p9PvP8RWCxD/HiXnUNl/1bLAwGNeI0wrtg238BQlXDbs/1oC0ntmdO183IpO6SmZR
	0fU/XjHJ4jkXHQdgtuUlD5Z54mM1xTPzWz3Ta/SBMqE/SZw5YuYORhrPH595cD6RnS6mqzYfejo
	p4PoyfExZqeVHyzNGX/l1ddj6HA+mzqFkXtYRFHyVDzMIJE9qFdaNeR/g7FY4DqcPQ+6D2Q7Qz4
	xJQr2IO2hlYxBz0E=
X-Received: by 2002:a05:600c:1d09:b0:4bb:6fd3:5ac0 with SMTP id 5b1f17b1804b1-4bb88816c7emr831173135e9.28.1796154165714;
        Tue, 01 Dec 2026 11:42:45 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:45 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Subject: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
Date: Tue, 01 Dec 2026 20:40:50 +0100
Message-Id: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33QzXLCIBAA4FfJcBazQADJqe/R6YGfTWRqEgto7
 Ti+eyfxUJt2vMEu3/5wJRlTxEza6koSnmOO00jaSm8q4vd27JHGQNqKcOCKMabp/nOYRhqsAcO
 otojWq7DDbkc2FTkm7OJlKff6dr8n/DjFHMs9SJzNSEtCbKt9Kcfc1nUfy/Yd04iH7ZT6+nhyd
 fZDfYjj6VLfE/ObesRLuUfpfNz2sVSDzQXT3Hop7KdhiKWtdJAMnTWhszoIsM46cFpKDWg6rUA
 KpbCRjsxD7mMuU/pavuDMlin/3/bMKKOdlB3YznhlxUs/2HjY+mlYCp35IzYrzCnQoLziDdfcG
 lxj8QwLCpRJIxUIGbSTa9w8ww0FCkGhaKQXSqk1lg+YqxWWM/ZCanDWMPFnZ/WDObAVVhSoQNi
 BbNDC78632+0bGzCHZX4CAAA=
X-Change-ID: 20261117-hwmon-da9091-7aeeac6d8ef8
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3200;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=hzWYE2bRuF1QvSnDOKMMV7D0p3KBb7oaG+U4lJeyGfw=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDyMoQGqZp6QB+6Qwzz6uctpFa8DHN12HRkL4N
 zmDYg7RLk2JAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw8jKAAKCRB4zXhFDAXI
 Zx+qD/9DQQGGA3LnZ8ATHR+gDwS2kvYoNmuYQZmV4BIEEybVW98sMZu24ZoN3UE1uQb6AA1eBhD
 7W0NbmjkBDCFJtBm4ZbsVYJvVPKLG9IZMR4JXTGLvu3EMZpm1Mg3fX70X/5AlXxfbBLbyMFQz2E
 j8T9dvMvsgUFkDoh6CO5Y3ehOaGkfIqOvFxK+CRjJ5vXcvxSkVJmCbARdainV7wQOE9cawhlDFv
 EhYiT0t7Y8yWVwJVtkogfKJjTszaaY/e/Ir8LiEIXmi7TotnTZhjve5Zi1XHBoZiZTDTrtZnYda
 8UZXJUKlt/XpspktwmpZ88jxm3AlDnHDbX0xI3Z63uFaeNJv2hkBXKYLl1DhLPDL8HdAm/b1Cul
 9B0kdIS3P/5FedXx5OFYOazP9G2gkXspUrpMPw/CD4CiuYnqgGBd02pFGP8CRT6+Zlrxun4HcNb
 c23rG6HdjPL6UUQS4982/Fav0fTLJg7G2lp1+RWgQyQS95kv4vN7xdRu/KnGuCbIkCLMUnNW2hy
 G8Q2IP1sd2m+Md6F62tVlDy+SWk4VZWCqa1Ki1o6cINJut3+gz1umoaNBwh8MJMbsDFKuf8WBzI
 nkEnaTCHp/hETKGy6lE5ESUz4f8+u1rBerDUz8i6h1hjM7qJ+eIJ3NP4pg530HZrin8mor/HFSF
 POqxUtx2CeUTq/w==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

This patch adds an hwmon driver for the PMIC used on the
Raspberry Pi 5.

The PMIC exposes a set of voltage, current and temperature sensors.
Access is only available through the VideoCore firmware mailbox
interface; there is no direct register access from the ARM side.

A structured property tag (0x0003009f) was recently added to the
firmware. It returns the ADC values in binary form (index + length +
array of values), which is much cleaner for a kernel driver than
parsing the text output of the existing gencmd interface.

The driver follows the same instantiation pattern as the Raspberry Pi 5
RTC driver: the raspberrypi-firmware driver creates a platform device
at runtime, and this driver binds to it. All channels are read in a
single mailbox call and a short refresh-on-read cache is used.

The sensors are exposed through the standard hwmon sysfs interface so
tools such as `sensors`, collectd and node-exporter work without
modification.

Dependencies:
- Raspberry Pi firmware that implements property 0x0003009f
- CONFIG_RASPBERRYPI_FIRMWARE

Tested on a Raspberry Pi 5 with recent firmware.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
Changes in v7:
- Fix check in firmware
- Remove initial error log in probe 
- Link to v6: https://lore.kernel.org/r/20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com

Changes in v6:
- Add a check before registering the driver
- Log mismatched msg len once
- Remove goto
- Add a log for the initial mbox call
- Link to v5: https://lore.kernel.org/r/20261126-hwmon-da9091-v5-0-0c3570ba9133@gmail.com

Changes in v5:
- Split include into a separate patch 
- Move the firmware registration before the driver
- Link to v4: https://lore.kernel.org/r/20261119-hwmon-da9091-v4-0-0d6e345c3666@gmail.com

Changes in v4:
- Fix sashiko reported bug 
- Link to v3: https://lore.kernel.org/r/20261119-hwmon-da9091-v3-0-15956035d7b5@gmail.com

Changes in v3:
- Fix sashiko reported bugs
- Link to v2: https://lore.kernel.org/r/20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com

Changes in v2:
- Add documenation
- Split firmware in a separate patch
- Remove DA9091 mention
- Remove extra lock
- Use 64-bit jiffies
- Remove lookup function
- Link to v1: https://lore.kernel.org/r/20261117-hwmon-da9091-v1-1-f55f0af9c6a3@gmail.com

---
Sander Speetjens (3):
      soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
      firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
      hwmon: add Raspberry Pi PMIC driver

 Documentation/hwmon/index.rst                  |   1 +
 Documentation/hwmon/raspberrypi-pmic-hwmon.rst |  49 ++++
 drivers/firmware/raspberrypi.c                 |  28 +++
 drivers/hwmon/Kconfig                          |  11 +
 drivers/hwmon/Makefile                         |   1 +
 drivers/hwmon/raspberrypi-pmic-hwmon.c         | 298 +++++++++++++++++++++++++
 include/soc/bcm2835/raspberrypi-firmware.h     |   1 +
 7 files changed, 389 insertions(+)
---
base-commit: 7d51eba9dfa7d30abab0b75570e9f7605366e45b
change-id: 20261117-hwmon-da9091-7aeeac6d8ef8

Best regards,
-- 
Sander Speetjens <sander.speetjens@gmail.com>

