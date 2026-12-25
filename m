Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184644;
	b=hQxQ5YwJBNdEKszsqEIu9FxGFQRa+XtRtHiX/S5NN4xGEurXG8ASoQ+2ABSzRx4+t5M1
	 FlESeN2a5qX3Rj0x7A5KvNM7IsVuQX1YyRMhhGyGWweCOx3iko6Ww4s9foGGLJKeGoNVV
	 5V8xYxiEg5/3sO5wlPeeSGZ8VKVcDgQRXiKRA/Rx8Jfw6bGgZhrqfDyrcscRc3wwKGtMC
	 Ez7Z7Pgx4jCjWmKcLNxWNcBOU+l9ewRGKsiBTBKYHK+HeKUwRymae2x6jYAMysbxkQG7Z
	 NNNsvp8S/gJh+B6wiYqA3ZwM88DUEMn3xSUrea99Hask0c6e5zg6cwR/EiVpDAVUsaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184644;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=VQehmpRR0bpjwJ80jPjNtc7O2SXxxryQPZ+maLWp8sQ=;
	b=pK6ds+j2nRK3Y7LZsVNHIysAfnzYXKYnL3ChYph9LDqPg0QFS8dFXqIsP+KRL210DecY
	 fJQDei6FQ0C2BWxNJO4MPwZhSqnYdjH3xtl9/98Of7ZFotn8/eD/545XtVPnbKxagsZ+K
	 iR1NfAnhMMUjNWS+kdpTXQWOvSx9v2iqq34yUAiYGgtauJHvNIV6LWHXLFd7CwuY2zuF4
	 Y72EhmRvLoPKzPRxbwEC26a9ORRYGYBUbJ9sRFH5n0jwe3dwskkK+FiIkGqN8cW8amGUn
	 NJcQDZcbviV0DtiIyDMpdQeeFqyHeETg168tIixuMKtd1LsWyN+pDgIULH0ty9zo7kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=YGULDWbi;
	arc=none smtp.remote-ip=1.95.21.15
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A50606A31A;
	Fri, 25 Dec 2026 07:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=YGULDWbi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=VQ
	ehmpRR0bpjwJ80jPjNtc7O2SXxxryQPZ+maLWp8sQ=; b=YGULDWbihAXqz8Ihu6
	hD6fGfbtwOVeblAh6Cx/2Sk4U7UdUdkUgYbIV4TUwTYpUxPitOt94Nw6hp91ChYR
	sX4ozYRYcC3SNTYAN7LYenqQjznlWVzyycKtqxe7P3ToBVvYhCY+w0v9QL3HIAyX
	WzM3YBJl3XDAA2rgnfvaC5nQA=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgCHxUeBHi5rOatwCQ--.52898S2;
	Fri, 25 Dec 2026 15:42:58 +0800 (CST)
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
	Wensheng Wang <wenswang@yeah.net>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 1/3] dt-bindings: hwmon: Add MPS mpq8746
Date: Fri, 25 Dec 2026 15:42:48 +0800
Message-Id: <20261225074250.1915662-1-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074131.1915454-1-wenswang@yeah.net>
References: <20261225074131.1915454-1-wenswang@yeah.net>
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
X-CM-TRANSID:Mc8vCgCHxUeBHi5rOatwCQ--.52898S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JryrXF15Zw4DKryrurW5Awb_yoWDXFg_KF
	17Jr1DJw4rXF1Sqr4kZF4xKr15t3W8K3Wvkw1Iyr4DAryfZ398WF93Jw13ZrW3uayY9r1I
	va95urZ8KwnrWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiOQMOsmsuHoOrBgAA3z

From: Wensheng Wang <wenswang@yeah.net>

Add support for MPS mpq8746 controller.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

