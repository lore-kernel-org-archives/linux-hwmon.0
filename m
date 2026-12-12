Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034478;
	b=cKLcHan2wzS0Q+F0HY+O3L2TngteWAifs536TsTylYSmjMKQuKCrtIwD8Re1RfjCTbuK
	 VPQUFGHs1xta7nlfsUYz0fGddooHnh1m9ZnVcQTZbPhlbyBv3+4ZTiuxwhsmpOYyQUgEL
	 2UEsKkq/FdF66rR8/2AkJEs/Y5B1lUU7orZTmhKkszekbRZAZKJohMAtFxkSQtw9ONEVj
	 g/Pcc5zfftxXGOIrWqEvRrKYbaOQEDyxweAGVvUCHKsjhUOXWPXt3fna3tSb1jEM+mkRS
	 hactITG//dZAdjhkIjCj66/ospsErybn/U73cBSmFPkc9nHs71ncnhbXpbZcsUMU0wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=i8T3EX3JG9iKTaDde4Yhoa52peIiQ7t1kpCo6eXXQfY=;
	b=xTM8SPRyZgCUAWtO50/yRrSocXQyjTIwZg4inlEzApSb/Faq606gM5tZzyq2/MGICsy0
	 xfLu9IKqvgGSqQe9PfKt4cgj3KFLPvv8xOnkhvXjBkw/+Zeou0wwgdVDDVgC3yVEvUqhI
	 I848PrI/2NMkAR6Hj1JFHp1wlkNF0Qk1Nn/M3Uzk2DOGdhrykurCzhJ5H1vkhV8+32v5i
	 Fxbt/lqFjGSWd7YxSsIe23s/wSnpAZCb8tay3+GYz0RDQkFRSZ+xetPM8/J3ZIbtNAsKg
	 xPy3EzQwJXITsHoZr00q0YKfFEjXmgktEAsW19qhrtZzGAxXERVSp1rFGiCv6OQ300A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ZbSQLHMF;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC79606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ZbSQLHMF
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF2htgz1XMYJY;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034466; x=1799626467; bh=i8T3E
	X3JG9iKTaDde4Yhoa52peIiQ7t1kpCo6eXXQfY=; b=ZbSQLHMFrWiUSJX2wfKvZ
	vD5T1kTgNWCFFrWS3CnZM3uEIQ1yqShlhs2kfy2pmrFp0z/PIjKuKKVXYaq2NUHk
	sMa163zMp9iRiVs95/cv70fyARCgnot4k3aTu1XOazI45PGXCoIWgAs4vNwFBapt
	9M2/9fbCNOJ93UC9iWAUGEIDMiFHtjD0aASsLgHN7Z7Keko5em2StkCj3b7Zci1g
	FeJ/l/L9Rrws22BIdg+O/xkH6Tck1RyDPik0AXobRnLctPBhed43gH73zkb3k4HF
	G43I8to/S1+BAh8Svq7844SajNTqsMwpHvia/00Xhb2KTeoW9fAJj23RHR0rUFVA
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id BVe0ONfqsgzQ; Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl05PbXz1XMfsH;
	Sat, 12 Dec 2026 00:14:20 +0000 (UTC)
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
Subject: [PATCH 06/23] hwmon: (npcm750-pwm-fan) Parse cooling-levels as 32-bit DT cells
Date: Fri, 11 Dec 2026 16:13:47 -0800
Message-ID: <bc83c7aaa41aeca9ab531835577c429455ebf175.1797034230.git.bvanassche@acm.org>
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

Documentation/devicetree/bindings/hwmon/fan-common.yaml defines
cooling-levels as a uint32-array, and several in-tree Nuvoton DTS
files encode cooling-levels with 32-bit cells (for example <127 255>).
Because npcm7xx_en_pwm_fan() and npcm7xx_create_pwm_cooling() count and
read raw u8 elements, 32-bit cell arrays are misinterpreted as byte
sequences containing leading zero duty values that unexpectedly turn
the fan off in intermediate cooling states.

Read 4-byte-aligned cooling-levels properties as 32-bit DT cells via
of_property_read_u32_array() and validate each value against
NPCM7XX_PWM_CMR_MAX, while falling back to of_property_read_u8_array()
when the byte length is not a multiple of 4 for legacy /bits/ 8 device
tree nodes.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 120 +++++++++++++++++++++++++++-----
 1 file changed, 101 insertions(+), 19 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index a01933018936..27072a7288f0 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -12,6 +12,7 @@
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/sysfs.h>
 #include <linux/thermal.h>
@@ -844,30 +845,115 @@ static const struct thermal_cooling_device_ops npc=
m7xx_pwm_cool_ops =3D {
 	.set_cur_state =3D npcm7xx_pwm_cz_set_cur_state,
 };
=20
-static int npcm7xx_create_pwm_cooling(struct device *dev,
-				      struct device_node *child,
-				      struct npcm7xx_pwm_fan_data *data,
-				      u32 pwm_port, u8 num_levels)
+static int npcm7xx_read_cooling_levels_u32(struct device *dev,
+					   struct device_node *child,
+					   unsigned int cnt,
+					   u8 **cooling_levels,
+					   unsigned int *num_levels)
 {
+	u32 *levels __free(kfree) =3D kcalloc(cnt, sizeof(*levels), GFP_KERNEL)=
;
+	unsigned int i;
+	u8 *buf;
 	int ret;
-	struct npcm7xx_cooling_device *cdev;
=20
-	cdev =3D devm_kzalloc_obj(dev, *cdev);
-	if (!cdev)
+	if (!levels)
 		return -ENOMEM;
=20
-	cdev->cooling_levels =3D devm_kzalloc(dev, num_levels, GFP_KERNEL);
-	if (!cdev->cooling_levels)
+	ret =3D of_property_read_u32_array(child, "cooling-levels", levels, cnt=
);
+	if (ret)
+		return ret;
+
+	for (i =3D 0; i < cnt; i++) {
+		if (levels[i] > NPCM7XX_PWM_CMR_MAX)
+			return -EINVAL;
+	}
+
+	buf =3D devm_kcalloc(dev, cnt, sizeof(*buf), GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	for (i =3D 0; i < cnt; i++)
+		buf[i] =3D levels[i];
+
+	*cooling_levels =3D buf;
+	*num_levels =3D cnt;
+	return 0;
+}
+
+static int npcm7xx_read_cooling_levels(struct device *dev,
+				       struct device_node *child,
+				       u8 **cooling_levels,
+				       unsigned int *num_levels)
+{
+	unsigned int bytes;
+	int len, ret;
+
+	*cooling_levels =3D NULL;
+	*num_levels =3D 0;
+
+	len =3D of_property_count_u8_elems(child, "cooling-levels");
+	if (len <=3D 0)
+		return len =3D=3D -EINVAL || len =3D=3D -ENODATA ? 0 : len;
+
+	bytes =3D len;
+
+	/*
+	 * Per the DT binding, cooling-levels is a u32 array, so parse
+	 * 4-byte-aligned properties as 32-bit cells. Fall back to u8 reads onl=
y
+	 * when the byte length is not a multiple of 4 (legacy /bits/ 8 DTBs).
+	 */
+	if (bytes % sizeof(u32) =3D=3D 0) {
+		unsigned int cnt =3D bytes / sizeof(u32);
+
+		if (cnt > U8_MAX + 1)
+			return -EINVAL;
+
+		return npcm7xx_read_cooling_levels_u32(dev, child, cnt,
+						       cooling_levels,
+						       num_levels);
+	}
+
+	if (bytes > U8_MAX + 1)
+		return -EINVAL;
+
+	*cooling_levels =3D devm_kzalloc(dev, bytes, GFP_KERNEL);
+	if (!*cooling_levels)
 		return -ENOMEM;
=20
-	cdev->max_state =3D num_levels - 1;
 	ret =3D of_property_read_u8_array(child, "cooling-levels",
-					cdev->cooling_levels,
-					num_levels);
+					*cooling_levels, bytes);
+	if (ret)
+		return ret;
+
+	*num_levels =3D bytes;
+	return 0;
+}
+
+static int npcm7xx_create_pwm_cooling(struct device *dev,
+				      struct device_node *child,
+				      struct npcm7xx_pwm_fan_data *data,
+				      u32 pwm_port)
+{
+	unsigned int num_levels;
+	u8 *cooling_levels;
+	struct npcm7xx_cooling_device *cdev;
+	int ret;
+
+	ret =3D npcm7xx_read_cooling_levels(dev, child, &cooling_levels,
+					  &num_levels);
 	if (ret) {
 		dev_err(dev, "Property 'cooling-levels' cannot be read.\n");
 		return ret;
 	}
+	if (!num_levels)
+		return 0;
+
+	cdev =3D devm_kzalloc_obj(dev, *cdev);
+	if (!cdev)
+		return -ENOMEM;
+
+	cdev->cooling_levels =3D cooling_levels;
+	cdev->max_state =3D num_levels - 1;
 	snprintf(cdev->name, THERMAL_NAME_LENGTH, "%pOFn%d", child,
 		 pwm_port);
=20
@@ -905,13 +991,9 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (ret)
 		return ret;
=20
-	ret =3D of_property_count_u8_elems(child, "cooling-levels");
-	if (ret > 0) {
-		ret =3D npcm7xx_create_pwm_cooling(dev, child, data, pwm_port,
-						 ret);
-		if (ret)
-			return ret;
-	}
+	ret =3D npcm7xx_create_pwm_cooling(dev, child, data, pwm_port);
+	if (ret)
+		return ret;
=20
 	fan_cnt =3D of_property_count_u8_elems(child, "fan-tach-ch");
 	if (fan_cnt < 1)
