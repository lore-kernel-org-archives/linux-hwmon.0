Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259280;
	b=J9eeGdOnV4abfeN8Vjh/DzEM4gqIi5Q6JM21vbTVQOP1V/bDMxseZu5gwb1CMq1clJST
	 JxrajaW2vz1LRGcAJGqk9ofiyHg/Ny+xQhpwl3mSWAueDo3wb0W1ZQKbkZVAiSPsJugeQ
	 ZpmXU+gLZWF3M7EhJkca3KS7FXf9l3z0G3q9Vw/IUm+Dev1X8nL5NhYW+zGbdftjknNR+
	 i+YJMye3WE+DMeFbpBhr2Fdq4p73OP3YrLAExpAESA7+5VIoHF7XPMjeA6mm3xsQ5Rdyj
	 mKiuW7C9RvXJuzRpLmpLBdWI9SwRibpxY6wx7UxxBrlKIz/9INgAtUkEoLLWRJEnKgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
	b=h9feRvlE55r6yFQdR4hXa97cs6a579zGC2goOjaYvLxbXdl4zyJn7i6oR0FA/hXclmhG
	 3yyZ7L6vsxDqxeQjQYuDcHfrQerywx8BT+kejB/H37nZbUVVNk0PwuSxCb7lKW32ZrMtd
	 oQlXTR+Zh8+qLGOY++3OCtszvYoenvaJwjl4n6Hd/ATaxzHPrD46sqWapHcR4espSo070
	 OsGz6JCr0Otmd25o+oDya7B2TF9YC90Cri17oj0Zny231PKTKqwbvGuOt/cXM4zlzgVn0
	 uUVATDWNB/fs1iPhyXF8Fx/gp+3DSPVzWEi/NgC9RSpqgU6HntV1jMLFdx0W3I8NHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dra8wfc+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB72A606A336
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB72A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dra8wfc+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2480868f8f.1
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 06:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259278; x=1797864078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
        b=Dra8wfc+MvT6wHU6e7Dm+P7LC7oVPbGfASNeemj7q4J7s9tDfCqcmH9EoUbzjtvUnI
         4DwB2PG0WIR6jwrDOtI8wV9EFyddXt3k3R7I7OgwtPYC9UEkXtRIPU/UhFFL/XMXYZid
         rmQc59b20Wwdh0OZuXgpcdVhDdMLT33bgq1nbqQeHmnmq5u7RO4vtLLmt44XOmi2f03z
         2xVde/ni868bJnzd14tn1fPqut9qTuS7aXwtxWwUeoEKmBfu/FQeMzYKIgcXMYSY5dqd
         dBarZU8rrMT71m4E8HyeSRKZM3UGylvrGkeYSR6s59uBcd09YFNZrwzeoh1XnIvW2I9e
         LmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259278; x=1797864078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
        b=FllKc7uB23n4evZV3wZauqqaCoa5NyoXCfWnY0lE9vrmdrg37KhPkVIWFmu/1gpZCC
         f9wU4flb83HayhjPEa2gFrxZzMfljsbfPuhBRFIa8JiZfZ/gFyWuUaF6DsAUUqhDt00a
         Gtn5bSZV6ldiXOrHcg06d9M7Cp9Y/aQ4CYMHt69ztpoAb4UMwxSCF/MGJipVIVplf4fv
         yRyefw30pLwMNELzhMEImUr0A2lvYT/OCuZ8zSrk4LYH72yI0qGKAL5aX5BaH6mff94e
         585ZpcAPuUzXExEAT2vEvEt5/KLe1tQqc/ub4u/igEK4lGGieM537T5/bVMq3D7EC9IV
         OLEg==
X-Gm-Message-State: AB4q+uGfAiXh8057tKJgc0udsfXq/USSVaYd0urE7uBmQscUsw+Mv3yZ
	FKcvYQ3bpQo9x6MbyhQaBiQfZffbfqd4fFXzun9QzUvnJA5hGZxFgLu/+Oe9bNvL5qI=
X-Gm-Gg: AZFdTZfqw6dbzgadUxCOIp+wIWOLlj7FixANa6NMlleVgRZgDXcbYnamHbEuAU+d2Yd
	mAOwsW3vF100p9Ldolx9zK09NtCB981h2XkFcJ55HRq4N74PQGb5eO+8gTbc+v+vmF5Y3gP+MsY
	LQEDMuXkqk5aPxwJwRY1LZJ6LmEjA+9LOHWEPOCn0elwMhRgz4aWc9jNawm/aSfoKWiTCX36hAF
	M/pQHw+5rfrQ86lhbdVnSRDkB6fZjYMEO0Ipie/E2zLfPDx22x+ojLuoS3PouM4KfroK2LDbUr6
	eOnVf/L9fk045KKTn6I0tdrVVqIKDIekX5trEQlsS4WsI/1sj1a4jblyEJAaiq5TllxWW5Hq7fW
	6ix6X84epyVqfvSjAWDFuIW4FntYPloSPaJPFxMPZKc8J9ZKtfBQN7bOXMqQBS482xcZ6FpcsOF
	rcsc6BMPqHfwBjd9ImCakbugEsvZFxA7AUKTv+JbuzqmR9vNdDFb32SYdpACA2NKN8izgT9ojnp
	Sa/S3zsyd8aHOpjYKJNClOr5GFSxTDrzp26BA5c2o7GqJWief9F0x87PFHSGJRar/t0rKghVz5a
	5Cw2uz9fT/JWte+5PWBfrTZWr+wRuE9JJhZrz7+w+5f+yrjLn+tilW3A3l8anPo9QEKughmyd/l
	QWen7MoRZarBLPVv/dLuk3huOYYfoFZdQ4+3PYzH6o4tcc2h2YMJvVVpXMAE=
X-Received: by 2002:a05:6000:18a4:b0:4e5:3ff8:841d with SMTP id ffacd0b85a97d-4e5593b0d63mr12398392f8f.15.1797259278141;
        Mon, 14 Dec 2026 06:41:18 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:17 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:56 +0100
Subject: [PATCH 01/10] dt-bindings: hwmon: ti,lm25066: Describe the CL pin
 fallback
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lm5066h-support-v1-1-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=1873;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=m00AVlkzXUYtG+2HLTeoBLd1UgJopLaFZutPRTVLE+Q=;
 b=mXJTnT+aHobNIwgp9VXiMPC1OMS78mltfaW/zKKIaiy9pMh+3pElpPLSsTqH3071zHRYCjSbY
 +TRC488jqFfAqybJO/5Y3i4ZBBCBS5zEK++3EVKhg239uMB7SZQbsNg
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The current limit setting selects the conversion coefficients used for
the current and power telemetry. When the DEVICE_SETUP register is not
put in charge of the current limit, the CL pin selects it, and that pin
state can not be read back over PMBus.

Document that 'ti,current-range' is what tells a driver which setting is
active in that case, and that the default state of the CL pin is assumed
when the property is absent.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
index fe42daabaaa8..30e17bca5614 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
@@ -53,6 +53,15 @@ properties:
       the DEVICE_SETUP register.
       - "low": maps to 25 mV (LM25066) or 26 mV (LM5064, LM5066, LM5066i)
       - "high": maps to 46 mV (LM25066) or 50 mV (LM5064, LM5066, LM5066i)
+
+      The current limit setting also selects the conversion coefficients
+      used for the current and power telemetry. The CL pin state can not be
+      read back, so when this property is absent the default state of the CL
+      pin is assumed, which is the setting a cleared DEVICE_SETUP current
+      limit bit selects. Note that this is the 25 mV setting on the LM25066
+      and the 50 mV one on the LM5064, LM5066 and LM5066i. Boards which strap
+      CL for the other setting have to describe it with this property,
+      otherwise the reported current and power values are wrong.
     $ref: /schemas/types.yaml#/definitions/string
     enum:
       - low

-- 
2.43.0

