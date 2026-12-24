Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082875;
	b=byzpBe/AMVyaHetdTVG4BAnAhlo5BKy70mCWQZh87FiuyErxT8gZMF9f6BSrGc4pJAXd
	 BsOreiRKONLU7eRYGbZYqlaiDeolS3103N/HfidCgFslNmwwrMawyYm+pOVHV9qI77mms
	 DBkYy8y1UF2f6XC/+fxz/FmadTZvGH/RXMT3+amkGZnO3pqnZsnQIXclJRDw3K0PtHdFY
	 VlTLADG9ijFdXPcFYehlhKMtCbD/huLDmqRzqflelkiv1TGRYHhIRcwO2EYoGEyAnoQZF
	 aDRX1qy9OfPYAkq+lou0MnUxwD4mgySSq0EsYhfNzHLvw+Vgin0vUJLclitmOtIH53A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082875;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=r7h/14yQq3x18cg/AWGrFo1ffLCb/j2FeoOzrm5XRn0=;
	b=S4tz/FvQYgOknkBRVYnS50jEmCRyuDr76bf4iSbLKaQqwx4vzUTRtWKeTBDU7AqM+xhg
	 Oj2YyWhfW7hYVxL+3YFPqg+vGNwz9RiH0U+ukmZ7nOLLbzgV/afycdqdr36YnoV6OdVNk
	 k/5C+frJ7vRA1oAib02sA6gHgS6izTJeWl+sf/HKRe53OIS4SVv1AtqSsQGAjVzVwhzLe
	 Zxh3uj8EucEXVy4u2p1celJwkULDmc7KEgpesLS3647Eepc1FSUGPsrlL+cB0tcrPveAi
	 anYQZ8ihbub4DwYJtT6hXSVDeS2U13GcKCBSq1ekM+xJ2HyJsD2YPVXv9mjTVzCiQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=RogpFpiX;
	arc=none smtp.remote-ip=1.95.21.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47FA606A31A;
	Thu, 24 Dec 2026 03:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=RogpFpiX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=r7
	h/14yQq3x18cg/AWGrFo1ffLCb/j2FeoOzrm5XRn0=; b=RogpFpiX+PHQphpKzw
	FNWi+/OqojJUI8dsmd+FyVHU0djbTnkFnhYw7plgAgcVuJ/LztnmbVXJe8Q9kAN/
	c1Dq78pBQ/kOqNoivQ8KwsnCb/tHnZtgPpbFsV1yeLy/5+eGCREocalD1rIZISCg
	EwxDsnDv2RXcw+MXQfXp3DQ1g=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgD3X9X9kCxru3Y1Bw--.28440S2;
	Thu, 24 Dec 2026 11:26:54 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v4 1/3] dt-bindings: hwmon: Add MPS mpq8746
Date: Thu, 24 Dec 2026 11:26:49 +0800
Message-Id: <20261224032651.1906296-1-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224032542.1906112-1-wenswang@yeah.net>
References: <20261224032542.1906112-1-wenswang@yeah.net>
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
X-CM-TRANSID:Ms8vCgD3X9X9kCxru3Y1Bw--.28440S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JryrXF15Zw1rGFWfJr4Dtwb_yoWfZrc_GF
	17Jr1DJ3yrXF1Sqw4kZr4xtr15t3WrK3Wvkw1IyrWkAryfZ398WF93Jw13XrW7WayY9r1S
	va95urZ8K3ZrWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiNB5J7WsskP4a1gAA3r

From: Wensheng Wang <wenswang@yeah.net>

Add support for MPS mpq8746 controller.

Signed-off-by: Wensheng Wang <wenswang@yeah.net>
---
v3 -> v4:
    Add mps,mpq8746 to allOf block in mps,mpq8785.yaml

 Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
index 6257a8030e53..edfa81cf9963 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
@@ -19,6 +19,7 @@ properties:
       - mps,mpm3695-25
       - mps,mpm82504
       - mps,mpq8646
+      - mps,mpq8746
       - mps,mpq8785
 
   reg:
@@ -58,6 +59,7 @@ allOf:
         compatible:
           enum:
             - mps,mpq8646
+            - mps,mpq8746
             - mps,mpq8785
     then:
       properties:
-- 
2.25.1

