Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034478;
	b=00nxIooV2sqpGSe2jdrB9xTO62EOEhRVYIooJR3iWt1t/gzi6XKbqL9VMVnJKC9C7Bp3
	 5VpkXfIgsJ8hLooe5sbFFApUtpUlfn/IUNbDgqj2ZaTaH5DWXskoeRBqFDwOsy5oRjBM7
	 YpPoCTM243PrHOlCGLb3OhuI6IRwYFwC7DjgWkyVewirR/AjsQVypgNPxoHuPJQfPKsdj
	 ni1FOClJ0gDKwIxjh6N4bjW0Z24dOlu/tSNT2uBprcGue3UTGt1EDj9cWLnTqlL8TiOid
	 O0van5UvEGd4DEimVPhCdFB/+aR8uWbdpb1qv0lDAhFZyL4r5GKNeGO52gUDBELkgAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=evLx0vZxRXl9DE0S5/+3yN3MpBbEG3WXBxKLWjE9lVk=;
	b=zuxgRC7Lc654pOQvO5o7il7L1jvwIP6Kf6T7s6jTCrgzbWDYA5LSuX+wL/tio4KZIkt8
	 OfirDQaDSfaO8j0dabKjzwZlnAS2uUHibF3fbQolWGE17SflmHfhNMtUKpmcg2VzU1iYL
	 PjzhIP4rxOMjjHQPZ3FXb33s3Hk19Kj5ZB/gihRC4zWGQXvGPR2fLzHq3rcXsvueazXpg
	 5JzSkexaI9CyQhayrDciey9r4pNsqZugfQs5LqhS9EgdZQE6sttQIUNQB6qHoiAxLbVzy
	 IOvyysAwUgktkBHDawHUSMzASofoEl2SaX74Hu3ybjCagTE1mP17WgrxyagIt3bXe4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JON9RYEs;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2015C606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2015C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JON9RYEs
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF3dhxz1XMfsM;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=evLx0
	vZxRXl9DE0S5/+3yN3MpBbEG3WXBxKLWjE9lVk=; b=JON9RYEs0w6XCg2IscfzO
	ySzCwxTUhKQsZ32yxtWOF3plFMw88ZX8QT0MJmrMfP/FZuna3aWHk+TRpoLlvuFz
	oqJcBlvzOMXodwEZNxM0y3A6i/B2uzA826x0lsnWCCktu0ZTVLTNcPgBMS6dof0/
	fYJDVkDBd4jP1rmM6+g3mSH1ltrmYBj2mFDDMxDHgLuPCp0IY6V6SuZsojQK5gWR
	tTvLVht8HGIfoH7oJUJOcWs5mMJ0M9cH9VRZ6ECSOnviRfqa9yfBznQNkP98LTFE
	KPCSYmmXD1ATXbrnNiQOL6fn8myEffQA5iK0r/lcpiuvljv2drsdGfwcs8wp1vUX
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id iPw3CRrjb2iV; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl83Fg0z1XMfrp;
	Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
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
Subject: [PATCH 21/23] hwmon: (npcm750-pwm-fan) Clean up header inclusions
Date: Fri, 11 Dec 2026 16:14:02 -0800
Message-ID: <77c21786540598031b7974b87137364f6ce954b6.1797034230.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
References: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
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
index b00a1495437f..7f1dbf3f8b87 100644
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
