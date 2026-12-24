Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097650;
	b=ltFsyPtHY8penSMUeXGdHBVRckbjKRGpYqEdiutZ+e8SW2lJ1yeBL1iGmdBtZoL5kfeW
	 EszhXDTMKi1MnbOQiDoJAjn9raRhswrRjddfeAxKrnY+mVSKNKrSlOfylh9fUl2sgVt+Z
	 5wRHbrfmQ5Rbqm/saH0X41kGjlk4IbrkabvBR7RJUa5QMQzJZhYQclOCPFQyKyipFIoOU
	 f026CN72bXce4nBb5Fj9hp6H9FHF3OIBQv1YVqYdvBLehTkhjhXPii97OdQuKG/Y7OkJj
	 6mY0CloCOpfzxrE6IshCVVZklVa4peccNXzthGaq8+BX/7Mif32XMl8OIWhq7UNaXCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
	b=4O4xZHC0sZwHieAMwXvjc12eOqaxysYRMS5ShSn2nrzi2P7Zk05NP5/70Pm500BmiQRb
	 C+PMMefTndfV3x9sahJFQ53nH25EE5DgNfzGyOxR/lN9dxT1ymatL2mX5vPcZwdRNkjac
	 VKB4z4hL5rTIhTUMAd8g+B9Me6qPEzFKT9YW5wbW/Bx76gBgpCQCM+Pd+JI9TgcsVpCGq
	 rrP4ndAFH3zd2i6E4d8ozQdEtaGN0lJCvoJNi1LYvRAted5nxXgmXBZ0GK/NOp1hjM8jR
	 SuSFFOmVDLnLO/MyraD6fI4qi8aNk4s5458sV4Ih4/Uo+3q/1rSIaTKKhG+SKpIcBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF60606A322
	for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 07:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF60606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so30548eec.1
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097649; x=1798702449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=Kf6VjN0eXa11n+P2WOLx400y0qlU1wbHvo/ZMkZe66jfqRXOJbqC5xBOfh//PVgu4s
         CO7WMUT+RZZfxG2zHFZ1weHVCDGFO10+ZjuBgJmHv9knW6bX9Hi/eN5gX+Oe4p46bFbb
         KcotzJ4tLpCFAtXuSZpV1lJflKGSIqsXwBpudo8moJFAy6Xa1TGlrEsy99uGcct1SRuL
         dVKjIlZ0Su3sbtHmanFCqPpklhIhAnpjhg24XY8oi0gd3Om5PLhomxZg4k0sEqtlwTO0
         yLDil6q1eMzF7FJg//j55TXMJYhPJDdskK222q9HbkGTGd9dH6pWm4eJTWQHx9Nci+2E
         tbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097649; x=1798702449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=AeAWwOqSJ7B8hbJTcJjEX6fJAEvpgFNfHTkI8KDsz11gR29dsJbZhV+bVAX7iG/j57
         7FWH1zW8Zd5jxPpMkh371xtMsZaqmP2vjs+Oqx8G6JB0IGzEXufxOlVGsIGdQAQhBFBD
         B31pFMbSKqPnTa3TqJneIHHM/AT9NZoBfq2qRlLthRXEfCMXy1vlPCLJJ+rjB1M9BF0D
         m8xL+attvz583NlpsOWpkT1lDlSyQhCpRDVkEIwT4zcLwUmtDddh5URDadlN5CaTpKJ8
         zkCghIFKKxuaMV1aSwr792ZVrBmAHzfA3ofsK/2HCvN7GuPYotSymiskkB8aTqX6a8e5
         6dpg==
X-Forwarded-Encrypted: i=1; AL+hErH9R4sBjcoH6HwuzhlaiBr5xjy70ty5WOsMEVhUdaTwyctC7swJUVkW8kVB2XilSbvKg/V3Fk/A7c5pLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXBqDezspJ+YScYletl6jxjOd8Yn3YCPWphQfSz5/Tc9M7XlLV
	AHyTuZJIxYVGu1xvSQqtkp0AAS4WsLMlH3iNYaGda305RrM3qRyudJXt
X-Gm-Gg: AZFdTZdS4idGl15C8cwXVVwGoUfMAjbZ4Q5TxJaLs9/e2B5rbvrJG0ELCiQ46UUp4Nt
	I5XgPaPtoshkkcnmNnCrBuIBFksRHp9CAWg1b95Sz8ooq55uo+1U24gVnMmw0XWMMceyx3UdBdK
	hIF2BizJeWXOolQaPooS5wvJDrUzaiptAnFZLVODo2SD+d9f/C+0F+fUh9i4kiD5eXE9N85I3/o
	BFq2W2CiPFJ+sM0e6/8Bq2nQHcQRn6tym3IxwUvWvNAqOxuR+c4S2JQ5+JApQF8Ztjo/Q2WSLTU
	sfclorVkWDbfMeP2kEGWbHTdQJVrLLCzXnb+GQfCYKW3dJRFQvfJOjtDkyRE3VyvSApfpzp1jZW
	LaqYdL9i/uVUj5wn22eN5sLFZk8sFsCVsLGcCIcDqv1WRSEDs/zfNaeIMRo5ld3VyeoRHaRKOcq
	ac4/HOd+nUioZRjWo8pXDsaj/k7e6EotZ+XFpewRjix96cmDd4+UsMSmqsWXsMQk3j+M6KjnEYw
	uyi7p1SSpAl+CPyq0mO1VXegQP2MxhqmXha/F+MkV32CsMjAGf/6xEd8AGHu3iFPf8FEKdWZu5a
	8UfXcJMM98PacQ8ebxfBvuUCdgpjjj3xcH6I1X3M/tFjl8u1oIUDgHIZO1ZZMv8bCDc5rGrJtJi
	ZfS12abIcSLUNrEPuD1lGhoAlTA2feRPbDyGsKTI+jjp/1gzhlIhuKK0Rce2ppLQvGg==
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr10537789eec.6.1798097648923;
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <20261224073316.285601-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

Add the PVTMON acquisition reset of the BCM47622.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.53.0

