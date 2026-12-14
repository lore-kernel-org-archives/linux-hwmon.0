Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287672;
	b=O++E2m1IesfySZwAn8QjRbl2aDII3Wg+L6A9gO4OIji3bVvOFzRCt2KTS50dlmpa4DjK
	 fSCMO8B2LTZ5Lli/u26BzcHnOxTsnD7V60sl2Ke3jbQF+/4pP6uyJEYMpdp2CI0ICC/FO
	 ObXpHpSOTocFinnDCpWmXgLCN4wVHMCawszbuxnjEiQOY2+EdoHNEnS6/hv4VwmNb+HzQ
	 FWVUFZVDoQiP+6SOY635PRu3LqPl1h1Y22vT2K/PFPa1XEBHBzObtQZesMdL4iTSJo6t4
	 cQHm3WwaK/ZzpOFEcqA033vIM+K1rZgxBvaCoFPEmx2eyz4NlGyJO1gFGEt/XXr1nUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=DeSuTXmW9b69VKYptS0ME+UlSyMPTEDzDVQt+adK+kA=;
	b=p8A7lfrioQlzUPbbeGJfLtfXb0ceVQZRz4ut8cBRU3hRZfvKTg11Pp2nEKyabJMHQS/w
	 4uoTaJQeFGqnEKlN1Dxq2u0AKSAmDeJgXdAUHSVaveu5341Cm0qzuOXC4YyztOgEsK2N4
	 ySh6kEY3ZYfwWJjVvLl8hFtETOh/1Cb0AtjgWI2oFJLDmFqplFewVlzivcFSAWPqTlU5X
	 va5RMoNS7+z3e63kUZQxdOBvfONUZd6grmwz30R5pQCm88VpWa+OqFXrklIR34l7n99C1
	 SpSehvDpmBYPksQ/h8hySEN0Xdn7LwrVweU26LmYGdK72wrbLVfneWztoIjyFrBXiGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sQrO93fn;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB618606A32C
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB618606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sQrO93fn
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNR321BzlfhQ4;
	Mon, 14 Dec 2026 22:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287668; x=1799879669; bh=DeSuT
	XmW9b69VKYptS0ME+UlSyMPTEDzDVQt+adK+kA=; b=sQrO93fn4RUQMfBlPkm4R
	6YbMTbTeJEAe3vWlfvxXTVlQgRNCXKLjhheF0j/Ww6K1oSlJ2iu5a+mlmOSuWsn0
	EHEu0pqsDN4ns6kYxL62A5O9SqS2LQj6pyECWk/9sTfgQ7BzoZVgickYFz6jYiO7
	BVhOmFJe9OHSH1HZ5yhUPX9C9r7Cxb79ATywWzYKjndM27er3v12sE2hGbqGqtby
	9vZkEcTE5AQ+uvBUiULmPjN+seht3srChWDFU/7qKou5FVsVpQomQnv6Cu8XqaHn
	zq8g/WIbObOhtJ+TqNk6bORc6NmWDREi5HEVZCrnm7o5TvZT2u1EFxE/mgd428br
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id X5KZfoc_RCaQ; Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNN1BjFzlfvq2;
	Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 21/23] hwmon: (npcm750-pwm-fan) Clean up header inclusions
Date: Mon, 14 Dec 2026 14:34:02 -0800
Message-ID: <38f1eed0a11136c32229de418cafe78fb30e468a.1797287344.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <cover.1797287344.git.bvanassche@acm.org>
References: <cover.1797287344.git.bvanassche@acm.org>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Remove unused <linux/of_address.h>, <linux/of_irq.h>, and <linux/sysfs.h>
includes, and directly include <linux/io.h>, <linux/jiffies.h>,
<linux/of.h>, and <linux/timer.h> for MMIO accessors, jiffies helpers,
device tree helpers, and kernel timers instead of relying on transitive
inclusions.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 448acd2330de..957d93bdfdf7 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -6,16 +6,17 @@
 #include <linux/device.h>
 #include <linux/hwmon.h>
 #include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
-#include <linux/of_address.h>
-#include <linux/of_irq.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
-#include <linux/sysfs.h>
 #include <linux/thermal.h>
+#include <linux/timer.h>
=20
 /* NPCM7XX PWM registers */
 #define NPCM7XX_PWM_REG_BASE(base, n)    ((base) + ((n) * 0x1000L))
