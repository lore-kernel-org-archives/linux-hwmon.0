Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632992;
	b=JH9K8w80QZjRoGHJz307SWgS+AKHM6FCEZ7qlDxcWV/Zy8jcdNv0mSAQchka2PvvyJCS
	 2mFtfsFo25FNt9sFX6ixegSu71e93BuJW8UOCf175APdpSE4mQ99Zr8cdzugqRhuyOYSX
	 g3joKXQwihT6zy+KV+Sf6xer5B+D15yRqnA08Z1WsO9tGms713eJrxM1VF0v0LjW5sxjr
	 thZQeCS5VwnMfF17On80Ghj09xXqnazlkEBZ29oiep0RNJ2NdFdkhPzdq+GW1kdBIye3j
	 JDn4FeQG7nm35XaFrlaiN5ZlJeNNEPEqwPEESZFQDw4u6ggNGnaGOr/vlKNnp9WrC+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632992;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=CvorHalilgAx+lg10Oa354xPmysH2QLh27FIxKGjFYI=;
	b=WRqpJILwPknGJmEQvBIwWWU2GmZQnPNn8YmDNSQ/aAsEMYYrrL2YEfW4KyXdovtZVnB/
	 qB7pDOYEf+B7Aqcf/kbB0blwegNG6btWcgK6V29dqNzg02fFHE04/lZlnQPcQuP1PYwQh
	 kil9r0EC3tOBxwqnWizHXeTk1eygWesq9W+5HKoXZnx6F+uRy7mzaSOL+xyj0KsYVVS9Y
	 R9FRoytp8quk9PqOlu3xTpbd8rZh6lZdqdglvvkmmcfNwRd1Ng+wyRUDFfRCfQc/+KmIm
	 NiU1aW1kPi+h6Wu34baHmyHB0iUMybtmQqsNeY9eEv+FQzQ9kxqmLN+u98jbIv1KViw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b="A7d04IN/";
	arc=none smtp.remote-ip=220.197.32.18
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA07E606A31F;
	Mon,  7 Dec 2026 08:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA07E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=A7d04IN/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Cv
	orHalilgAx+lg10Oa354xPmysH2QLh27FIxKGjFYI=; b=A7d04IN/FX9HocaTkb
	GWArjwMH69pSMkPPzJM+6+YtWQidT0ytWTGvFppxwl8dEF6lRgZ8MRA+3+vqzbPh
	TG2fuDxWz/m9rAPZCKJ2xt0OQUbeDtK7B90LEe3jdNkaGehc5WzD+3oh8evbyJwq
	XMgc4MmqF1YeL/RPTeJy04KmQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgD3D6BfcRZrn6YSBg--.38288S2;
	Mon, 07 Dec 2026 16:42:08 +0800 (CST)
From: wenswang@yeah.net
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux@roeck-us.net,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org
Cc: devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH 1/2] dt-bindings: hwmon: Add MPS mpq8746
Date: Mon,  7 Dec 2026 16:42:01 +0800
Message-Id: <20261207084202.1430938-1-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207084012.1430605-1-wenswang@yeah.net>
References: <20261207084012.1430605-1-wenswang@yeah.net>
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
X-CM-TRANSID:Ms8vCgD3D6BfcRZrn6YSBg--.38288S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JryrXF15Zw1rGFWfJr4Dtwb_yoWfWrX_Cw
	1xZw1qkrykJF1S9anIkrs7JF1UX3WIkF48Cw1ktF4ku34S9FZIgF9Yy343J34xWF4xur15
	uF9agrZ5uwnrGjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiNQHUeWsWcWHXAwAA3g

From: Wensheng Wang <wenswang@yeah.net>

Add support for MPS mpq8746 controller.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
 Documentation/devicetree/bindings/trivial-devices.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index a8b2b9deade4..70682b37c684 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -369,6 +369,8 @@ properties:
           - mps,mp9945
             # Monolithic Power Systems Inc. digital step-down converter mpq82d00
           - mps,mpq82d00
+            # Monolithic Power Systems Inc. digital step-down converter mpq8746
+          - mps,mpq8746
             # Murata D1U74T-W power supply unit
           - murata,d1u74t
             # Temperature sensor
-- 
2.25.1

