Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589340;
	b=LOx1SCrUHoydoRfOMeOya5Wus87SiIJqVmYpku0fOiy1cL1Tr4vHl/dMLSMGvfsgYFdB
	 SLOlweYCKXeBOB5QcC4CyVTMWq/pdnj462OhhJ7WO20EocxhqKRFDNoypRR25K5JMG7ED
	 91dOm+s+DgcofXPfHfxeqKDfhqbUQav5pAz1U+RtG5lji9wepjFBvf5UW4ea6ees15fyh
	 riFm34+89VBiskl0Kz3BgfDNVMDJNu3xOPE04JUbEjhbwRSxbT1z03TwBNpa8y/N2f0QM
	 TXJmRbAl6M2cvq9zmX39f2VF8tWDb3cFScOFJ2cWoBm1ZTBgkn1hs1xlAs+O6x8ag2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589340;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IKu7TxCJUeJMHPyqJ+XoWntHs9h/bQ0ito4juQqulFA=;
	b=eIQfPyp7MG12O9lik6tK2egptrEKEAZ63YjNcjMB+QC/lp1VdPE5prjTArltaWmqVYQr
	 Jf2GovYa/3Julxnyoikekgvx5YWqfRGhQZ5gVVsb66xiHotq9uUcXUl7jVmIycc/I4qmG
	 oMQXFJzu+J0jGABfvYS1PCeWVvawT1Dmmu+4RDZiPoW6HcgiuyrFgk8uM7SdLmhWOCIe2
	 UcFNdvraXe9MqXJ0EL3A7/m+N2fe+/Hw4fHNfHstmhg8WIIUtuRuy7Eu0m6WLkuEHbVNd
	 6MwVXzJRT0gdvu5q7shV7xgQYq+sRF4IfXQaSLNKAi9ukz2R72q37p5H14OeQ/Q+sgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSghAEK9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D34606A32D;
	Fri, 18 Dec 2026 10:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSghAEK9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589340;
	b=C6bZQIsxoMdbVxsgPS/MZ+3Dm3QyDKokOLw7dalJuDbeWB8v/OPcOkEgZPO6FQGcL/U5
	 ipSWnY+mEAhGXjQtU8Wwi/Upd/54kwEt7kfGASADeWuPIz25eV8RRvR0x/8AAQvvPD6/T
	 INWiteVrnE8/oiK7SCLBVRMjJwbwUfgzIS1kHiDdJlqmXXoBalqeZtwA4SsigYCboJAOQ
	 4YhNU1KQY3NA4jw5X1JdEXEzAZ9vNDGCS3wfVum2CS2V+5rV13xzo6ETiHinY5xuDoB85
	 efjEc6QWlWPMsb88EOVD++5RMtg3iJ4j1yii0bO47b2CA4ttkSGC/qAb2HaHqNwj/bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589340;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IKu7TxCJUeJMHPyqJ+XoWntHs9h/bQ0ito4juQqulFA=;
	b=jVBJNNQ4l53oJuTA3/MpnaYn54l1tTSRq7rnCruEQepseJuxsEBK99mxtFHkkSoU0Erh
	 p/yqr06e93L7sh8MvibIPBYwCLb9RHI+vCxD2jMPnThpBsqh3aYYg+BCuYwCoSWwx9iHT
	 0M/dmvd9zzYOIJVHUyFtTJmP/ga5A2MgdbF0xCzV9XxWfbDNTnpbAUyZA7NkOpYxHdYJ0
	 ULYLvWLz6PE8W/tjT34pGZHmph55P/Ke7L5phKTYZUTucL7HkrvWU7LImgLYT2qcEhKb4
	 XEuaQELi+pRAgWSqUcSJIbX2uIRB996tPIYicvtvKHwr6i6QyVY34tCCpA+H23AMlvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB0D81F000D9;
	Fri, 18 Dec 2026 10:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589340;
	bh=IKu7TxCJUeJMHPyqJ+XoWntHs9h/bQ0ito4juQqulFA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kSghAEK9ATWKb/3K7kbVnyUBwLX3AkkhjqpmMARGMY3BWSn3sG2mdvvSrUFQS3D1J
	 JYD7ExBg4DFZZRQWwaaTydWB5SvdmSeZgQ1w7+R2kgxnSKDEPELLgaQ8YLDKQh+We7
	 I5T0wBddTbmdRqvnt8pL8AUZ2UgYfIahTX4D5AzCR3ne+Cf/eN8+/VrJEKzXR3eEXI
	 l511kHwBYl7Rwj60bz9/7/DSii1Rz+5zhE3MAAUDqKk98hFWbAFhm/2cPr6NLNIfs2
	 Z5F5i0ACwYkq2B5wbUwOlVVVbhuprYqaL8oGgwSdgDLtPuQYsTSd8mHkmV3r3uTedK
	 gjQs37ILclNgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C0DC5522F;
	Fri, 18 Dec 2026 10:22:19 +0000 (UTC)
From: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>
Subject: [PATCH v3 0/3] regulator: Add Maxim MAX17135 E-paper PMIC driver
Date: Fri, 18 Dec 2026 11:22:02 +0100
Message-Id: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAEoJJWsC/22NzQ6DIBAGX8VwLg2giPbU92h64GdVmioNWGJjf
 PeCvXjoZZNJZr5dUQBvIaBLsSIP0QbrpgTlqUB6kFMP2JrEiBFW03TwKBcqaMkxgVarSnDWNR1
 K+stDZ5d96nb/cXirB+g599kYbJid/+y/Is3en9lIMcEKJNRKEMMFv/ajtM+zdiPKs5Edw/YQs
 hQ2pRamAlIZJY/htm1fb2wZnusAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589338; l=4796;
 i=michielvanbeers@gmail.com; s=20261107; h=from:subject:message-id;
 bh=oLywWkGSU/qF6PnhsxHooGA6nM7zaJn8Hrap3jF37vg=;
 b=FwbFWUwrSE7rJ72+3ryfWBwNkZh0Mm84Y4O020tUFO6uQKKR831EaksfJcdzOhuzlFqD6XspS
 vmZYJNCvTH6D71quRO3hAvYj7JyFAUZuHqby2RgvFij3pQXVCq6lMQg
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
  With the v3 changes: 13 more display updates, one of them after a
  suspend to idle and resume, drew correctly, and the registers read
  the same as with v2.
- dt_binding_check, arm64 build with W=1 and sparse, x86_64 build with
  W=1 and CONFIG_OF disabled, htmldocs: no warnings.

Not tested, as this board does not use them: switching with the EN and
CEN GPIOs, an active-low power good GPIO, and setting VCOM and the
delays from the devicetree. The board keeps the chip powered in suspend,
so restoring the registers after a power loss is not tested either, nor
is hibernation. The power good timeout and fault paths did not trigger.

AI disclosure: I prepared this series with Claude Code (Anthropic,
Claude Fable 5.2). It drafted the binding, the drivers and the commit
messages from the datasheet and my requirements. The builds and tests
above were run under my supervision; I checked the display in the
hardware tests, reviewed every line, and take responsibility for the
patches.

---
Changes in v3:
- Patch 1: separate vin-supply (IN) and vinn-supply (INN), and require
  vdd-supply. Dropped Rob's Reviewed-by because of this change.
- Patch 1: describe each sequencing delay.
- Patch 2: leave EN and CEN as found at probe, and no longer switch the
  rails off on unbind and at shutdown.
- Patch 2: add a register cache. On resume, restore the registers and
  the enables if the chip lost power, also after hibernation.
- Patch 2: drop the VCOM calibration check; warn at probe instead.
- Patch 2: do not report a power good timeout when the interrupt is
  late, and follow the polarity of the power good GPIO.
- Patch 2: switching off clears both the GPIO and the register bit.
- Patch 2: clear the shutdown bit at probe.
- Patch 2: only use single register transfers.
- Patch 2: depend on GPIOLIB || COMPILE_TEST.
- Patch 2: C++ style header comment.
- Link to v2: https://patch.msgid.link/20261209-max17135-v2-0-83c7d4e04dba@gmail.com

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

 .../bindings/regulator/maxim,max17135.yaml         | 173 +++++
 Documentation/hwmon/index.rst                      |   1 +
 Documentation/hwmon/max17135.rst                   |  37 ++
 MAINTAINERS                                        |  10 +
 drivers/hwmon/Kconfig                              |  11 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/max17135-hwmon.c                     | 135 ++++
 drivers/regulator/Kconfig                          |  15 +
 drivers/regulator/Makefile                         |   1 +
 drivers/regulator/max17135.c                       | 714 +++++++++++++++++++++
 include/linux/regulator/max17135.h                 |  18 +
 11 files changed, 1116 insertions(+)
---
base-commit: b19c571ddc0aa041ffc10e6f655e12c82fe3aff3
change-id: 20261202-max17135-0e9cb4752f8f

Best regards,
--  
Michiel van Beers <michielvanbeers@gmail.com>


