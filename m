Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097610;
	b=FGXg1OgLxC6ArShHzqn3/EYWlfSowvAdgirCG5HZ+Z8QHUnPDLVTxJI0b5nGn+Aobay1
	 e/v2QfDVDLnfQUoJKHcPDWgrdkD+CV+BaTV0vpx0n7eON9i2n3b/9TvqJ8ihFCyLUzIjT
	 vBBFmQ6uCxT5Wbpv5K5IfR0YvWQQJMVCriHAzJrhPyNtRaUMvOJr3PSu4ogxrkGkmrC1L
	 2oCrGCtNpsJTsS9vgQ1zlS5jVdqu4jzJyJ1iizke5nC1c2s2ZAJHq6P4+B95opHL3niXD
	 DR9Gjs/yVsWQUkTeObw3nwCbOiEnu+b5StC1uj9tAc/Pod9MvlVh5tW/qDGkos1/B8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
	b=Kb9Hrr3U1BAK0uWeA+PUhtllHLd2kwyhvhSfd6nTlW5H4vDUPzSK776hDCnWpqqTQL+A
	 yEjRKW6/eqrrGSUg7FUjFQMco246WL2HRPoaNf2ZFRfYyl0inLNFEZYCxyuB1+cB/634y
	 epv7nuKp1b2+ai4qR2cWbJm2yTKlMbKI2RAHnVlw3cQOV7Ek3t7yoKGGG+EiaVijF4e2Q
	 m2U95VO0aRctt6pWKkWbFtBCP11VAfWb2Zz29bNkvU0BZwWVu70ZRIcLb7TVYaDplO9Fg
	 v1fqCUJNsnwS8uw8Gd66TNka00vFUlP6QkJq2XqtQMBg4VzAgg4HVxCdeqJ4TepGo8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78446606A320
	for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 07:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78446606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6041907eec.0
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097609; x=1798702409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=n7BhNDgWjurh7IF1g7Jf5MpeOaFEUbX/QPG7Xbg+vvmmKnWOROQkw30g7oXVn+6XaN
         sOi2+k2Xvv0BbBkBhIvrH7P+VVMH5FQkoNG2W1oWcFO1C6OtRoeoRA9kb2A/AWeDz2OD
         QEC7DftcZgjxsoCheoDVRXFcOgplO+Dp+4g+usUU88eAwUf0Pveoo9WISx5U6Xnk07Fr
         jQROpffOfflS2vEiLF0yLJfvkloovsqxgpzKhBqKeZnMTOqTnVPBGtt8QPbZVQ77kvV8
         VOlRg8ohgN4gbKLq43ZSMEn45LRt22m4Cn2MEHUDvpabBnLgNUJBztVujvXQE5hHgpK2
         4jzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097609; x=1798702409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=ZMpbnRkjCVbiHnKF2YDTz+Ogrv23E0Yqf6wI4NviNIdtJykMjkTvciioHxlQtweTUE
         plX0QaRYuzMPF2baINPfRNpaTYojF7E7zv4XxrOEK6Kd4WUKrUwHDjHtJmjVccw4TMY6
         0ojESr2AHZBo6uUd4o9iA15vjrTH/WnY7PdNYeSS3vw+FfTHKNfqVj5lgi94HH1pFWW/
         92R7hKefCZvvfi/cCdNJXg6yQ/y7mwCQ4Bm/oxOgK28YQqjKP0ZKFvQSoHv9ncWClQQ3
         L/+eqPV2tny/xt16fvI2KkFec548Fz1vFdv7AN4f9E3Cw479TR29xce/VIDeAFiIq6+O
         8rfw==
X-Forwarded-Encrypted: i=1; AL+hErEHO1lI9JQelCn4D+R/gKhwQUDjZpUcLLJSUZxNwvMcqQZlOTMW03J5QJz/7Gi6neuwlK7B5Jo+elqLLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+hqQ8cG76LvdAE0BxpqB95+cix5AGCkXQ4uWwYc9Uev/aonz/
	dLnKj961tOhvmmlXnONePN6kfHNv7RAe5KW31wg4A/g4bdU9eeW8qAOn
X-Gm-Gg: AZFdTZfjVD0db60oheLril6eC95rdX5RBT1EjgBNAUuRNYBMelnY28JAjdyg0kkOr4l
	mjIZX4aYc2Q+C5Ry1zM0mW+vn2kHrMOgnY8DY1JKtH+VaWSCoUDqzEe1YB/Hl4fFco1Su3vaReQ
	InQaRYA0Prp/kSFwXaGMZqyTarHM7B5RIU7HIYzUCn3aPO0hGT1YKt+e2YniQB3yZxcQ4NsiX0f
	SRXpf12jA2+oliL192ngKJ+RaktRUQmUvbLK82Bz/Ft4zh0Z0NUtfIht2auPHMomnP1uZcK+wcV
	T705HTlsgzKJ0OARL+CjrqydAgtkhBKoK7S+RnWOcNr35N0jBFV9kLfPaAnAe1Vno9KFqJq6ugc
	dPduJEl5eVJHPcAur0G1cBzzicoWjrbw1+YDbN6tnqh5VankK4aEzDeq/TCdRx8phun5J1zAnXh
	ASvwnEC4W2AADp5Ew+t3dQJXloXmd3719XFsuhmREuqPasqBUUlmMvE8bFVgbTu6H+OCkGL7aJa
	epqVOlesNajKj+fD80Nbi4f7pqdum8JR7rUu6LBWwSHO6XOSxwc23SSmzcda26XA6KmUkp+3qUR
	eyCm7LUxiqIarJaZRR1Sc7nP8mWRxYdjf5UgqIhSBOfk4KZmsCMzXhqEMF68mjOKVCVlfBxeRf6
	8rTwtwndVe4YKQYDK21+89AVquPgYKLePSmhJWi5Jt1wZoNxjtQ0HxlqMcOCgepwM1w==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr11626542eec.5.1798097608459;
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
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
Subject: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Thu, 24 Dec 2026 15:32:52 +0800
Message-ID: <20261224073316.285601-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 42 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 297 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.53.0

