Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267210;
	b=IqpTUsjLV6ILJE4ErF09BKapirvl/ivI7bqR34JJHYTemeXoktUPpajHX7COHkCT1yCy
	 UlraKdjrm3bGGi4HB5OP3Fdf3sG6TJ9vpdAp7TdVo0jifwU1dBlJ1P6ikHOKqPz3Q/xdB
	 gAcxwJIbQoipizR3I0Zt4XdgUrmzodTzoTrTJUzT/WXCyZCxgFq4oPQayVSzSIHo4+Y9p
	 QlX7pSv8J0yGGs5P7ao/tdQjZrxlZUkCXEvlXjqzJZFob2H6fDxGzfIvaFxrFzOIi69pr
	 tMfhojRXiQioTTbO+KWpk893p1uZrCEjZVZ1NVyW93NA3bLM7Noxrcrrmkl3ag3Sdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267210;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k0mqKDg3kr8dtjWVWP+SN2glvX9nSo/+UtS4Vzb7X04=;
	b=E+hJuFltQs3quJMFEE/+zZ00OrW5/wos3GE9uhitwKfeECVXAgiqz+l7fL8Q7f2JDNgW
	 hXsPvkxLVl3p0SRLQAIEnNQgK04hjsWtO/7tK/bVepf9+rITjKzvBv7lghoS9G0vpgOXg
	 KNPecqRTDqpJ8tSM8MX82UNBLeBAO2c2MOVfuL70LEqhuIm2US5s0/AYjfOVYtby/gMRL
	 lRi9HmDNgDVqR81vo1ODB/hQuRKzrI+IAKSuZZe3rN35J+bhzFOpkKzG0lDNmci6uXWqg
	 dQuS80ZQsyHMnIDdNrT6P35rfHPlzQ2/wW85Ys5W1HFbUnbvlUfMw4ZCBnE6BovhSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HruXENQ0;
	arc=none smtp.remote-ip=91.218.175.38
Received: from mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8ED606A32C
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 16:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HruXENQ0
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TYd25JZpPtiogqfR2FTgaOpzPA1i6ethiIMkfwZlGH0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267207; v=1; x=1797872007;
 b=HruXENQ0S/Ie0SD3o5O4Rnr98YPH+hJmUYINvVwOA55FyiW43RYYwCDzW+kfL7D+Jwc5hZfR
 UP4NTDhycA6ah3uLDiE/9f2QLXzIdLAVn22j7d8L8Ec7vtVdWWGjdBUOXMxyufF8Mn3RkHveB0d
 uewAXkl/xZZ0Ye2YKewOud5M=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7ba456d095ce1acf;
	Mon, 14 Dec 2026 16:53:27 +0000
X-Mizu-Trace-ID: 7ba456d095ce1acf
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Phil Elwell <phil@raspberrypi.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v3 0/4] Add Raspberry Pi RP1 ADC support
Date: Tue, 15 Dec 2026 00:52:51 +0800
Message-ID: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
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

This series adds a DT binding, a hwmon driver and the DT nodes for the
ADC in the RP1 I/O controller on the Raspberry Pi 5.

I have picked up v1 series from Stanimir with his agreement and kept
him as the author [1].

This series is based on hwmon-next, commit d68da30432cb.

Changes in v3:
- dt-bindings:
  - Use RP1_CLK_ADC in the example. (Stefan)
  - Use the vref_3v3 label of the rpi-5 dts in the example.
- hwmon:
  - Use (C) in both copyright lines and BIT() for the CS bits. (Stefan)
  - Mask RESULT to its 12 bits. (Stefan)
  - Enable the temperature sensor once in rp1_adc_hw_init(), not on
    every read. (Stefan)
  - Power down the ADC and the temperature sensor on suspend and
    unbind. (Stefan, Sashiko)
  - Wait for READY after enabling the ADC. (Sashiko)
  - Scale in microvolts and round, instead of truncating to
    millivolts. (Sashiko)
  - Use pm_sleep_ptr(). (Sashiko)
  - Add me to the authors in rp1-adc.rst.
- rpi-5 dts: name the regulator VREF_3V3 and explain in a comment why it
  is a fixed regulator. (Stefan)
- Link to v2:
  https://lore.kernel.org/all/20261213171445.85910-1-cheng-yang.chou@linux.dev/

Changes in v2:
- dt-bindings:
  - Add #io-channel-cells. (Conor)
  - Describe the ADC interrupt (required) and its DMA request
    (optional).
  - Fix the typo in title.
- hwmon:
  - Explain in the commit message why this is not part of
    raspberrypi-hwmon. (Guenter)
  - Avoid 64-bit divisions, which do not link on 32-bit ARM. (Guenter)
  - Drop the mutex, the hwmon core serializes the callbacks. (Guenter)
  - Use devm_clk_get_enabled() and
    devm_regulator_get_enable_read_voltage(), drop .remove(), so the
    hwmon device goes away before its clock and supply. (Guenter)
  - Add Documentation/hwmon/rp1-adc.rst. (Guenter)
  - Report in*_input in millivolts, not raw ADC counts.
  - Enable the ADC before registering the hwmon device.
  - Use hwmon_ops.visible instead of .is_visible().
  - Drop the unused register definitions.
  - Drop the error message after devm_platform_ioremap_resource(),
    which prints its own.
  - Set up the ADC registers again on resume, in case RP1 lost power.
  - Sort the includes.
  - Kconfig: allow COMPILE_TEST, sort next to SENSORS_RASPBERRYPI_HWMON.
  - Add me to MODULE_AUTHOR.
- rp1 dts:
  - Sort the ADC node by address.
  - Add the ADC interrupt (52, from the Raspberry Pi downstream rp1.h).
- rpi-5 dts:
  - Move the vref regulator and the enablement to bcm2712-rpi-5-b.dts,
    as the -ovl-rp1 board variant is gone.
  - Use a generic node name for the regulator.
- Add a MAINTAINERS entry with Stanimir and me as maintainers, and
  add me to the binding maintainers.
- Link to v1:
  https://lore.kernel.org/all/20250925000416.2408457-1-svarbanov@suse.de/

[1]: https://lore.kernel.org/all/9df1cbb1-0fb2-4d4c-b243-d761173d7419@suse.de/

Stanimir Varbanov (4):
  dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
  hwmon: Add Raspberry Pi RP1 ADC driver
  arm64: dts: broadcom: rp1: Add ADC node
  arm64: dts: broadcom: rpi-5: Enable RP1 ADC

 .../bindings/hwmon/raspberrypi,rp1-adc.yaml   |  66 +++++
 Documentation/hwmon/index.rst                 |   1 +
 Documentation/hwmon/rp1-adc.rst               |  36 +++
 MAINTAINERS                                   |   9 +
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     |  17 ++
 arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |   8 +
 drivers/hwmon/Kconfig                         |  11 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/rp1-adc.c                       | 268 ++++++++++++++++++
 9 files changed, 417 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
 create mode 100644 Documentation/hwmon/rp1-adc.rst
 create mode 100644 drivers/hwmon/rp1-adc.c


base-commit: d68da30432cbe77e9daf2f95e84d9aa3900e0cf0
-- 
2.56.0

