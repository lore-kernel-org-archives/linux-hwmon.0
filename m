Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834270;
	b=cSqlxGzO1sZfdkxatksU2trRpt8IhTgQpwtlU95DhdVotqbVel1Efl3iSydy3tkgN2Kd
	 olKOB0x+0uQldAcTXGiKELrrsFpxIR2KMDWJzd019kGyZMklWK21X9016pq9pluY8EA9S
	 fti1eLuu2x3K2/d1N9nv79BUvjMqLXNXEWsPUFiCRAU+XkHG87XoWtOhgjh6v1p0l76sV
	 M9GHttLY/c9TSpsIm5zH5EmhAvf1QaKye1B637/bx50h3g+60NzTxDns0WvCXDdfil4QI
	 z15j7SxPw27Oo8Vjng4NOY1QttheBgowpVBuxd48QAzAZ4H6mvvDWmVmFvAlEJV+c5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834270;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vmme9GRM+6L3nFVvtWnMF1ffl5aN7WaUvPD1ZLcVcng=;
	b=tDPPyUurFHrZQ6sl7bw0mDWY73bLFcQ221nMmpHxgPbN8DSsKNl8W98dZ6dw5nPR9gtf
	 SL77QGxUKQaRGxbPudKNxtXn7Km4xQ/GRpw/pSKn7TRF/HbXBK7TcuMgQ1zXcZexrQIH2
	 B8LQlBxp7rZ2P7q/3e88B3N7pdcVT1ybrqtClQBn1YKRvvbSyWdEb2ThxFeCCuQqWS0xD
	 ugUpb7s7Kov0iT+sf2pbIX2Bq4FvL2cGcg71zcpqoEDclKlS+IK+rpjsZG95LcCOtvEi3
	 L9lAPy/m1KllVMqb5HO0octT6C50cuA/vFICvYezrx0ByJFK+HmWlBqD8UsNHe5SJGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObdcMx9s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94BF606A31D;
	Wed,  9 Dec 2026 16:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObdcMx9s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834270;
	b=KxwQVKP322veOHaf0KzkXMYjzItTIqbn/yO9XrZUvTO1SrGdxilwSVGyd/38u6k2n1Ga
	 aBItnVAjkjVxXsjHTiYLKaSACr9D+DmI7VfMjpgI28rAE+SbQG67YQASL0Isa3fXjrTzr
	 /ip6bEe7nNOzZHlS7cvYAckjyShhLk/XPJawX2lfqnZ0x0OYM6dO0es7jG2suqlQPhpbt
	 AsHl2TFOF/Z4pXMYDxctHrMrCb5gqqzOwR6TL0ERzCNoFYkDYskv2h4e7o01h+8Jb4Dbf
	 d0vVH7dEexq/sS087M2A6axlsLxLiHKqkoBRU/9RifEG56BemEu0K6A2LvdXFFQ/HCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834270;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vmme9GRM+6L3nFVvtWnMF1ffl5aN7WaUvPD1ZLcVcng=;
	b=ip7mLJwy359HQSddijfITKDGtDhu3qvB7unvIs8lWf4T/JAPuZ1YycevZVV2wPj72VcD
	 Cl8JsF2zVaTccaYhrnNDCzws8nxmz2hYGgvvBrCgH8OaFhPUkMaYpa5kTOQPd2lRpMt30
	 GohDbqCG5yb4T0GwgaHnHCxzar/DC59eamnbV+uA5UvOoV/jfEX45kmL6RZRs33NAKW+A
	 +y1OLpOAiSydAyecUb/FIe4xha2fcrXF8YCQt1zlrbIJHt7vtfUnP61/huh3Hj/03eOst
	 92rhEsskmnKcdX2ryhkCbyqhThcAMoSR+Z/TXPyceMGhdAy5jHXnvm3LEgAoQ2+yXhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 134B01F0092B;
	Wed,  9 Dec 2026 16:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834270;
	bh=vmme9GRM+6L3nFVvtWnMF1ffl5aN7WaUvPD1ZLcVcng=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ObdcMx9szFPKUv/vz3S0kYWC691f9EWwUq/qWcHCxx6XlEui96qfIKgYAjWxfaYKv
	 ZTxZqAtl0KDz5bOa6yTLYi0WD38kBXQLFuv+vYGY3H6JuNUxAVLPY9YtK519OeWFhx
	 iljVcGhHqqTo9NF27gipLb9D1qyyz1hJQKnAEeneEJ1Sc70YEMydXYyyb/NOsmvMaM
	 sICz+ZWeg+wuLAkMwfwnmeJGuGBlZV3l7ZpwubQZ+McVSmBf+BuSLihLqOa/rK2vap
	 oJc6b+TOChwhD1uMOt1PF98pPiQcvUKnC+FMMQ6tQK6Ude5occw91molDnpglKWVhA
	 lSsLeLECYix1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 693DD51A4F;
	Wed,  9 Dec 2026 16:37:49 +0000 (UTC)
From: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] regulator: Add Maxim MAX17135 E-paper PMIC driver
Date: Wed, 09 Dec 2026 17:36:31 +0100
Message-Id: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAJCDGWsC/22NQQ6CMBREr0L+2pq2WqqsvIdh0ZZf+EbAtNhgC
 He34NbNJC95M7NAxEAYoSoWCJgo0jhkkIcCXGeGFhk1mUFyWYocrDez0OKkGMers2etpL94yPo
 roKd5n7rXP45v+0A3bf3N6ChOY/jsX0ls3p/ZJBhnFg2WVvNGaXVre0PPoxt7qNd1/QIGTl29s
 gAAAA==
X-Change-ID: 20261202-max17135-0e9cb4752f8f
To: Michiel van Beers <michielvanbeers@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834268; l=3495;
 i=michielvanbeers@gmail.com; s=20261107; h=from:subject:message-id;
 bh=aJ0VQTa4b53Ge/CobgdDum7ZtPMSRiV0ZbnSnVfweVE=;
 b=At71ArcjSY9L7381NCMoEFefTJzqYmFFIGJJWtDrkcAq9yFfYtB/OWRX8JCGTc4w8KYGCHv34
 zsP8Y6NZLQnCxwu4Fa7SP5xH1xydYiTnkbAHqy+TtLUD40cbHnRk4hm
X-Developer-Key: i=michielvanbeers@gmail.com; a=ed25519;
 pk=C+lOje7u3+2x3o2NLMXrwz2veP2++eXfIi9MtYsUo4k=
X-Endpoint-Received: by B4 Relay for michielvanbeers@gmail.com/20261107
 with auth_id=1444
X-Original-From: Michiel van Beers <michielvanbeers@gmail.com>
Reply-To: michielvanbeers@gmail.com

This series adds support for the Maxim MAX17135, a power management IC
for E-paper displays. It provides the source and gate driver rails, a
VCOM amplifier and a temperature sensor. My use case is the Onyx Boox
Leaf e-reader (SDM636). The board devicetree is not upstream yet.

The layout follows the TPS65185, FP9931 and SY7636A drivers. Patch 1
adds the binding, patch 2 the regulator driver and patch 3 the hwmon
driver, which needs the header that patch 2 adds.

The chip keeps VCOM and the sequencing delays in a non-volatile memory
that survives only a few writes. The driver never writes it; both are
only set through the volatile registers.

Testing:
- Onyx Boox Leaf, 7.2.y kernel (sdm660-mainline) with this series and
  two local patches: devm_kzalloc() instead of devm_kzalloc_obj(), which
  7.2 lacks, and a board specific supply and preset check. 14 display
  updates, one of them after a suspend to idle and resume, all drew
  correctly. The die temperature reads 22.5 to 25.5 degrees C.
  With the v2 change: two more display updates, one of them after a
  suspend to idle and resume, drew correctly, and VCOM kept its value.
- dt_binding_check, arm64 build with W=1 and sparse, x86_64 build with
  W=1 and CONFIG_OF disabled, htmldocs: no warnings.

Not tested, as this board does not use them: switching with the EN and
CEN GPIOs, and setting VCOM and the delays from the devicetree. The
power good timeout and fault paths did not trigger.

AI disclosure: I prepared this series with Claude Code (Anthropic,
Claude Fable 5.2). It drafted the binding, the drivers and the commit
messages from the datasheet and my requirements. The builds and tests
above were run under my supervision; I checked the display in the
hardware tests, reviewed every line, and take responsibility for the
patches.

---
Changes in v2:
- Patch 2: a voltage that the regulator core applies at registration no
  longer counts as a chosen VCOM. The core does this when the chip's
  value is outside a devicetree range. Whether the chip is calibrated is
  now read once, before the regulator is registered. Reported by
  sashiko-bot.
- Patch 2: always restore DVR on resume.
- Patch 1: collected Reviewed-by from Rob Herring.
- Patch 3: collected Acked-by from Guenter Roeck.
- Link to v1: https://patch.msgid.link/20261202-max17135-v1-0-beae6b70d575@gmail.com

---
Michiel van Beers (3):
      regulator: dt-bindings: Add Maxim MAX17135
      regulator: Add Maxim MAX17135 driver
      hwmon: Add Maxim MAX17135 temperature sensor driver

 .../bindings/regulator/maxim,max17135.yaml         | 155 +++++
 Documentation/hwmon/index.rst                      |   1 +
 Documentation/hwmon/max17135.rst                   |  37 ++
 MAINTAINERS                                        |  10 +
 drivers/hwmon/Kconfig                              |  11 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/max17135-hwmon.c                     | 135 +++++
 drivers/regulator/Kconfig                          |  14 +
 drivers/regulator/Makefile                         |   1 +
 drivers/regulator/max17135.c                       | 646 +++++++++++++++++++++
 include/linux/regulator/max17135.h                 |  18 +
 11 files changed, 1029 insertions(+)
---
base-commit: b19c571ddc0aa041ffc10e6f655e12c82fe3aff3
change-id: 20261202-max17135-0e9cb4752f8f

Best regards,
--  
Michiel van Beers <michielvanbeers@gmail.com>


