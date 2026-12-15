Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304440;
	b=alwcvJ64olJOAJYd/oTk7HNu0yBWVyndKlg57T8xVRitmqd1A82HOFnrcPj/TQ2enFRf
	 bDv/D5bQAHxZm6svJj+asjEYF2yfhf9QqWSa/xAbiyQViiEpt7igKgngcWGtoro94NoM0
	 14Pd8IZpgtovl95kbc3RiorZP1lD3oO5LWkcgUIekzHmFEk7eGXGLQzTAY5bYLBLg4Kbh
	 8ltyDQOIyC3rz+qA04lPlkmIwwadWmZovE+TC6WZRupGlXZjovcMXk9TD3TE/cTb7WKxS
	 mHhRMkEaijpMj1M5t4LPyAIt6BNTqUBCx55jHJc4hxg2Cb4NQ7ePPxEpVOWRWFAscdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304440;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=c5N0i1jB2WBqg4rZYvLtIpP2PiNhp1/m+SJASLyk6ik=;
	b=rBb2HIdakAxO6OI0CGYlMWssZGHZWb20coYAj/bd5pJi7vhnVK4zeDwFa/icG6I2GlBn
	 HBOUCX4a2dnapZhBp1j7qsLUfglW23R+opFO8eKkWVKyDM7zaVisRg/EUg2PqNaqxTe00
	 Z3kIAhnSuk3LYjOqSLNpOIiLK624GaH6Y+LutDjgOwKMc9NHybOLQy0P2VW/2tvRMMevv
	 mHcF6QM9I4Zb6axfRYvgQ1Nab3VLeL7kqfFgPC3DlYPkotJK6XwpsSQFwqrcimcA4bBry
	 wdakKN2x3lshAGYapZbKRFsy4CFOnCyBfxivMET33k3XO9hvuT48DrZEYQX/lv0Z0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=C+UgPR1G;
	arc=none smtp.remote-ip=220.197.32.16
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C9E606A31D;
	Tue, 15 Dec 2026 03:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=C+UgPR1G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=c5
	N0i1jB2WBqg4rZYvLtIpP2PiNhp1/m+SJASLyk6ik=; b=C+UgPR1GXpbNQL7OrH
	hFzSVgge4LIytnuE7rxkbY5t8BeYwEE6qNXUm+IK2VUo2QtFTl7PiRSBKWbp/wt6
	K0c3qtM9jvqEof/o8c+zNDxF7bMAAIqyizuAAhfjNFEcNi3UcyuwXR4wpo4bQFty
	ELIdA5+cQwq9ACYo1wAIXUza8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgC3viw6sCBr28_RCA--.42106S2;
	Tue, 15 Dec 2026 11:12:59 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	vjardin@free.fr,
	u.kleine-koenig@baylibre.com,
	carl.lee@amd.com,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v3 1/3] dt-bindings: hwmon: Add MPS mpq8746
Date: Tue, 15 Dec 2026 11:12:52 +0800
Message-Id: <20261215031254.1532369-1-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215031056.1532069-1-wenswang@yeah.net>
References: <20261215031056.1532069-1-wenswang@yeah.net>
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
X-CM-TRANSID:Mc8vCgC3viw6sCBr28_RCA--.42106S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JryrXF15Zw1rGFWfJr4Dtwb_yoW3Gwc_KF
	47JF1DJw4rJF1Sgrs5Cr4xKF1UtF1rKw4vkw1Iyr4kA34Sv398Wr93Jw13Ary7Caya9r1f
	ZFZ5urZ8twsrGjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiOBsdwWsgsDtNYQAA3T

From: Wensheng Wang <wenswang@yeah.net>

Add support for MPS mpq8746 controller.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
 Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
index d7a32fb3b7af..e4b46ba0a250 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
@@ -19,6 +19,7 @@ properties:
       - mps,mpm3695-25
       - mps,mpm82504
       - mps,mpq8646
+      - mps,mpq8746
       - mps,mpq8785
 
   reg:
-- 
2.25.1

