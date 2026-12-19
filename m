Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697304;
	b=XgGT0R3ie0BsTJVW9Mlr1bwa4aY2V3b+gjBVsU+lOwIIYa1gQUVhUgs0pCSlRsMse/cg
	 66aolBEOoJs/BnAvbkayimfPgWjf57RY3IRh9VIAIkZetG/KW6BoRb3nVZmCRBVfd4afT
	 Yvq/XdKJFms9TsN5x7iPV6PwSixtXffBJuCRmFocXzrjx/MKFS8QI19ngs3KGWgXrU/Z9
	 sFvZzpPcetuPsZND7HWbT6sQoDMaT+nbjGprRsUklBtl7DvqsQk/kixQ0LBFxZ23e6R1j
	 c/jdAATUX0Z7m2z3QsED21yPoNSSVpR+OftVpfad4p7yNz457vLE6c3gNH3LkYzogrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
	b=H9n4Qr2Zcfgj1B2ym8/v0/nmFNue93/2NoT8xpe3eEPTVlxLer0iH7MONQLO31OMnz8G
	 qHJhgfQowur/joQiLC/rTCiZiWJCyAEik7ILoArBpNTTdvg054nT6n1syKOFTHyPAz7E9
	 xwIbbaP9HlVeSH7oV3bGMuun6CTzUSTLLkyHMFmTFqy4jyLfYNJrcELeGBz/pImCNi1Ud
	 WONYtufuRKbQAqL9OSJFdQ/C5wq3ENxZZJ/3Ewskg353rZu6968yXkY5+l46DwfN+dR+H
	 flH5LROK2C+9FuFdOKJHPeOIBWttyJGcv1WrT//WjBKqM3Swpc23jZ54TQ4ZVWKANYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E058F606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 16:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E058F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-95284f2cf2aso24977485a.1
        for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 08:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697303; x=1798302103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=J4YhzvfMuFgrjjRlP1KsNHb+fyF98BVef2gh8vJob71Rxg9N0b4GNVP8rPpZr9eqiv
         n7MictlTZdhGjCaY8+NbqT9GTx5TQN/IZf67iMwAMNQXliybO3MFzN90MjS1Vlx1MeK2
         Kq/fgyCItlOFXWl0/nffBuTyuiv0LL0CG1INM9WS/WfMibhWZIkby9ZAESXZtGKOlWEH
         IPjIaITonQy9ZmkZLfpjqi19pjIQDW43iYHEdLZCD9EXb/03Y/HfK1jcEm4YHOeO23v1
         r+GnbaBIOrXCub74Xtd65b/9iqjwcOTXQfy84pSagy/PWr6Zz59cnpDUXu5dUzhREkpJ
         qhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697303; x=1798302103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=JM4bOBe1WNFE/GtLeI9Om26Br28/xest5FJBNTHlbx81syrygvfvqcsGIj/Js+jvvm
         kNqXF4NXerFT+n0W9KOOKs/FLBm1YrPAWm4xQfiWJwVeWueOuTftlHopFHaqTPJk6tKP
         xeHlGPVkYn493CSyaZevSHMHzb+5wA2hr8ngQ2lp7X+ttrBeIOZGb9oEbFh+8SwMF2Ka
         KTaieoggkDIolIQ5Jk5gjAE1s0N9+VYlhCqCs6M1GkwlDIHFymZCxzvB6IdwlgAZ7VML
         22aKmiLnvJu6jrjigt6WXc8Q9jkvZNCxVBIDQ4Ux4nzuJJyRlApKMNVcEtzHFHPKLldh
         EtXw==
X-Forwarded-Encrypted: i=1; AL+hErF1I5PAZYs3JKPfiLRUY9OFajdEmOR5welUKeGA+n42tCtLZe+6wWplYsVrYfsDwkBo4OemP6sEUEuRcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6ZIMU8dJAqhCK1H8vVQ5TKjrvnG9AlQsiNf1GEud4KEtiBs6B
	ggqnq9jnIAJefucaudRp7ZVQ52D8YyUKkICHfCQYEdm2LF41btql4aNb
X-Gm-Gg: AZFdTZfX/1h2waShDgWkZvYVtmlG0vEv5791IwkQyZR9V4L1L0+kAE4ys2W0x4IQJTn
	IZJ1+Yxny5CgUHWudABnjXxRHWAcRh5NfGSp3D0wp9ZQLRF3zyWM/bf7sHq+JvD3mUiVHgP5kxw
	7Ehh4AWJI1GfQSLw9DwOHX/b8t16l6EMRB9Th1cUUm+/0gSVkV7oXTxGg7aIRwUGuEDnh/X7vEY
	cwc7InZS+XdXFpTI7vA4yFTEAkV6XEgL9prugFSkdd3I3eMP/TY7sk5cVYRc+gWPxZ+FhyoDczr
	uc9cpvdoYMNFJyIDdNQowd02DpZaAnd4t6cVwBh8EnJ8xTbIpcUJOMnNt3UlfDLsKMWerODAsPc
	BI76SFnJmKiYkBpvJ5kdR6Pz26acZ9khKHp78eRsvXUcP59u7ZFJCT9ROPrBvOBgoRffknFL0po
	uB2nyPEbokg6wyJ8PN3HtLD1l08aJ9m+ipS9zBWL5BqTO39eu0bhgNtqQbupZ14qLzPb0nx2Un7
	5hgrisnVhhms5vTVyrFlJ3mfdm0VqPsPI3jssaxaNBGXZvSyTRGtJM+H3DszPaIcu70O9LJbbpW
	YS8Hzm57MfesDZcNUSaqlmSrgwC9G/9S9BO7e2u338VCjXwEIQoH/095WuRnlma5VDoHWaBjI72
	+
X-Received: by 2002:a05:620a:2309:10b0:93f:6c76:215 with SMTP id af79cd13be357-951de3721e4mr260774585a.50.1797697302618;
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] dt-bindings: regulator: move silergy,sy7636a from mfd
Date: Sat, 19 Dec 2026 16:21:00 +0000
Message-ID: <20261219162102.25791-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A is bound by its regulator driver now, like the TPS65185 and
FP9931, whose bindings are under regulator.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree.

 .../devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (96%)

diff --git a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
similarity index 96%
rename from Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
rename to Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 4f829fe75d41..06164d6191cd 100644
--- a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/mfd/silergy,sy7636a.yaml#
+$id: http://devicetree.org/schemas/regulator/silergy,sy7636a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: silergy sy7636a PMIC
-- 
2.53.1

