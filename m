Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787447;
	b=p7hNn81VUJKBip1bCyVu3pg0OZ8q7/OLYG3mlo/7h2S76PcxYgnhiAkPKITcIvPyTHiG
	 9svqyvTfAb6PNafkEJxbFNhayq85pVo2jnnvoHFFf1PV1kZtHdc6fl3HGG+kWAJoWS0sw
	 I3ORX0pqxs1qg4znyfLvknErhscKv5t2Yt0VVvtt2ZqVocwbmYgGMlXkSp2pgQDJ8dCiy
	 Iy8d4DGW/LpS2wJKzeSiLefevGbMk2ILl9zzT6Gnh7evuskC8q1fXZsmLFbv2VW3DNnBl
	 kDT+jFv7LaaQW0j3mTjMh5BtqFkS4t65tpi5beZpEt/9b0fW0o8eP9yeyxCOCkt+NMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787447;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=4lPZhaKPDjDzoiMBjzW9YJZgZVCZfRfmqWHvmo6+w2w=;
	b=I1WS30I//akFp9ebQ8OQB7trWP90xasBE8e6ZOcyOFGuKTUCsK6M9+CCF0J1hXIoEBjo
	 F/BzbAeKeGaGLf9ZC5fim5zQKTQBoBMGbb3G37CorG8XpRjN7fPD0VQ1fasw5ntVdgeZz
	 rIGOMmNFArvJ0bjN/8Y1E+vLPdnEDUn9s/uKryDqY29JzqKK7tAbfEUUk3X2FFrBMlZ02
	 iiAGl+29ABnXWm/SNblY9EbRxxHaxzEWJEYWG8ajpHOhcAN/vuJUu8/bNdcZC0wC0zmNB
	 Kl0NjIjeeG8xX+8v5bGanBiqvkglADC0NwhjakHOOQV3bKygXPB2RiPwORFZQRIiSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=haQnbtOb;
	arc=none smtp.remote-ip=220.197.32.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6052C606A688;
	Wed,  9 Dec 2026 03:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6052C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=haQnbtOb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=4l
	PZhaKPDjDzoiMBjzW9YJZgZVCZfRfmqWHvmo6+w2w=; b=haQnbtObNBo3x8XI1z
	IygKmwJZOqJZlCoiJmD4nXrQPb1nRoBAYi6Ltj3G2ilpeShB8SVojLUFpdhzk4kx
	84N/ddVDZeVay2neJxvwN04f/xCucSpHAyWcjGt4Kf8FTWux6Y+QS5V7L2LzZTVO
	0GkQ/iTL/rK9Rv776l83x0f+w=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgD3V4TGzBhrgaMyBg--.42425S2;
	Wed, 09 Dec 2026 11:36:39 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	vjardin@free.fr,
	carl.lee@amd.com,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v2 1/2] dt-bindings: hwmon: Add MPS mpq8746
Date: Wed,  9 Dec 2026 11:36:35 +0800
Message-Id: <20261209033636.1481658-1-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209033521.1481417-1-wenswang@yeah.net>
References: <20261209033521.1481417-1-wenswang@yeah.net>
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
X-CM-TRANSID:Ms8vCgD3V4TGzBhrgaMyBg--.42425S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JryrXF15Zw1rGFWfJr4Dtwb_yoW3GFb_KF
	47XF1DJr4rJF1Sgrs5CF4xKr1Ut3W5Ka1vkw1Iyr4kArySv398WF95Jw15Ary3Ca4j9F1f
	ZFZ5urZ8twnrKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiIgdF6WsYzMduOwAA3k

From: Wensheng Wang <wenswang@yeah.net>

Add support for MPS mpq8746 controller.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
 Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
index d7a32fb3b7af..1cb6465b2025 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
@@ -20,6 +20,7 @@ properties:
       - mps,mpm82504
       - mps,mpq8646
       - mps,mpq8785
+      - mps,mpq8746
 
   reg:
     maxItems: 1
-- 
2.25.1

