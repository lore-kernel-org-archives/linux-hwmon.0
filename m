Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543430;
	b=FG9LQ1qIjE1tLODnU9vg2WyMKfXnTPZIkn4KRjp5bkjA3RKWOt78p9pebtpSBj2USrqo
	 lUrqo2dyNvWfrq4P1u8pNa+1X6pbbk5vm2y3VkloWS+SjyQSDA3bIyjQyRnFv1uTxDMtT
	 9Z+4pSuOP+ZX+f+mK8p9bF8Dhj3kBdKmtNJHcaqKIcRk7CJ8NwYCwcT0LxhV+z9NHg6Yf
	 9KU6BufFqRnr5s/rcG9CqDxyTOnOJKUAnOry2sB+ENllCEN+SSWsVF7oihdRnAHm5dvHx
	 tKGA/xpPa9dWHZq3kr/eR8CpK1G56W+kfGElZiI+bLLkmN14d3ZdB11Yy3D92MCQXyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543430;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BLFNgEVY8zSV1L56C4pyZDKwmdSxL89vUbeKp6tjbXA=;
	b=Flr6jxiCz2fwTqc4Jz+YKKcFqtPXQktT5qtQQ7bLMHgZwAio0KfPtGI61uooh3BGonMb
	 HqNsA2tsGk5xTojnjxAwm6PWKcSQxv1s9efR9ouMoJhfzqN2bYJ+h1Rc6Q++nccWmyJTq
	 Kh6bTXVy5P1CmqUOQYsb7xCDRaEgecr5eo+Iu25RWj+HCFAZpc7GE64quQIk80uQ1wo4t
	 5C7Xmm+zRkQd1M1Aqc75oMK12XwUYQ+3Vbnin+VKtpCmqBJ5I1PVjjaebqjZkuxbsRUws
	 vqhDPTeXqu1+yPZ1t/mOnAoL+Bi0ohLup5nahv8X44EiWmfLyXwy3lg1j2NM2CYqYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=roussel.dev;
	spf=pass smtp.mailfrom=roussel.dev;
	dkim=pass header.d=roussel.dev header.i=@roussel.dev header.a=rsa-sha256 header.s=protonmail2 header.b="O/7EOG4V";
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E15606A68C
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 11:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E15606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=roussel.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=roussel.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roussel.dev header.i=@roussel.dev header.a=rsa-sha256 header.s=protonmail2 header.b=O/7EOG4V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=roussel.dev;
	s=protonmail2; t=1798543426; x=1798802626;
	bh=BLFNgEVY8zSV1L56C4pyZDKwmdSxL89vUbeKp6tjbXA=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=O/7EOG4V91fXWhF0fcBLDIsOf8kqaplZop1wRV/26uhd8p8rKo1hN/a8tc27AhRmP
	 +grhWv4GIryfFabQ08S6k8YkAOfj+qUV+oc31Yc0RHBxAJ+vXzTp8VFFehlUeZRlTJ
	 3vZRigsRBMThfIwG4thd55kKMZrSN0NR/1OsigWC2nQHN4eyQ4CHPOpQvxZQsNgtaq
	 p5qKGyBhpZJqS4OZzBpaEK3yipOFCF8Qp1/dNwpM9NNuVk26tvqCan/ETktramRpEs
	 jyMoSZsWTeseHjqaFes1srGLKsgYs+BvAh541ikzyOVgbhJVlLJVYhiCXo/pOgc6Uf
	 zscXBMYcZvfJg==
X-Pm-Submission-Id: 4jz9nR1fvMz1DFFC
From: Anthony Roussel <anthony@roussel.dev>
To: Clemens Ladisch <clemens@ladisch.de>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	Anthony Roussel <anthony@roussel.dev>
Subject: [PATCH] hwmon: (k10temp) Add support for 1ah/68h
Date: Tue, 29 Dec 2026 11:23:23 +0000
Message-ID: <20261229112323.92753-1-anthony@roussel.dev>
X-Mailer: git-send-email 2.56.1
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

1ah/68h uses PCI device ID 0x114b. It only supports Tctl.

Tested on Lenovo IdeaPad Slim 5 16AGP11 (Ryzen AI 7 445).

Signed-off-by: Anthony Roussel <anthony@roussel.dev>
---
 drivers/hwmon/k10temp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hwmon/k10temp.c b/drivers/hwmon/k10temp.c
index 03f849bb95..e5966669c9 100644
--- a/drivers/hwmon/k10temp.c
+++ b/drivers/hwmon/k10temp.c
@@ -94,6 +94,7 @@ MODULE_PARM_DESC(force, "force loading on processors with erratum 319");
  * Defining locally as IDs are not shared.
  */
 #define PCI_DEVICE_ID_AMD_1AH_M50H_DF_F3	0x12cb
+#define PCI_DEVICE_ID_AMD_1AH_M68H_DF_F3	0x114b
 #define PCI_DEVICE_ID_AMD_1AH_M80H_DF_F3	0x1243
 #define PCI_DEVICE_ID_AMD_1AH_M90H_DF_F3	0x127b
 
@@ -582,6 +583,7 @@ static const struct pci_device_id k10temp_id_table[] = {
 	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_1AH_M20H_DF_F3) },
 	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_1AH_M50H_DF_F3) },
 	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_1AH_M60H_DF_F3) },
+	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_1AH_M68H_DF_F3) },
 	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_1AH_M70H_DF_F3) },
 	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_1AH_M80H_DF_F3) },
 	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_1AH_M90H_DF_F3) },

base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
-- 
2.56.1

