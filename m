Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457965;
	b=VrFur3X6RdkyilTbOwwGW350DWepXONwHhWD4ipOgpruO7z/yaugOOsxZL/h4eH9nula
	 1jneBCnyER6zIbNQ/8asW3OUmyJZ8xqFM9PNDa+z5uvaafJMVMhfeHH/c41xC0lWSJLDd
	 JV0GMlAVre1vFoJ6SITXbWhmVWBsp5uthJgKr/ekhsdMTmbiqEQgiEZNLOsVUTMHZuhsd
	 5SXPRHhep0KWElr/WIrkX7DQTWS6i31ETfCliSHFsVG508COJYlx4cv2cmw1g5+Xq+Nr6
	 FtQZ97PgoSuFawNzjbJsjwMuMTaKg1/tCEYvv271G+VlPv6qXM8/e5PjOPYlEnmtIhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
	b=YyY4jjSxAuPDKj8+nW5B3964zE9E/K3sL9jUrQl5bWafRqgRX5tMrCW/pPL7DMVAWQu2
	 Mi+297MgBZkZRN7q/yJ17CpL1LC3AL5D4cUDWA+JmF5+coIpf9qqlO28sXzgTdTOKbL4c
	 dhaQt3yyd0ynS/mAakytewVxCCwLb4hzwnB/zoynBehLw5CD9gB8QJxHKzfyaDZ57fTm1
	 x0KfdfS1150f6MZwEX4iBNDP4JiHNwyTh18MMHxMG4czTFqXC3XzNAj2TVl9CiUeeRA+r
	 NwyWdaWtIqk7Y50GiqYh+SkVd39opxF3ZkK7qUWtKdYo5W34pttuDsI+RkE8qotfgJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FA1606A32F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 21:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03f3631b2so340095ad.2
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 13:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457963; x=1798062763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=ZqV1rtKikBt19Gr1qy/65IowjFbdS2uPU0JtqIOBsMI/wqgcou9PIGnXOwwyy2naQk
         st1lXW7U1GKlhhCr6F3g6T3vbzSUWl9sCQa3FVNZcsxwNE10yiPBXrn0y1Y98XgAIoxF
         hvWblBmXWXBIdma+KMNtNVgYB3dPa4MYSYB65gL1zS7wfT1bzOF7TF17tl0f+Fuk2LlX
         Gbd1M+M4DyQ6Rm94GErUUKbwhwB74gGnGU68r+kZ/hOX+EfdEZa6DLaia/hpGYYdZH8q
         ystP1Qs6GvKVFJa33W76cK2gxF12jx6Gli+ghgZ9pDtppcE7MexJus5tV8DHOKMTTHms
         BBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457963; x=1798062763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=w/jMA5tKTLNyMESSYof2ygGcGeOq7tODhaMndpH8D5V0BdtMP01Lxh77vAEaJ4UHRv
         hk0kyWZPencejdCPQ43RMHOQocCrsmAm/P64rjVDfaiwLYDr0FXKTC5TaULLwwZ3A25I
         XZcEMxQ4jK4Bz/Y7YY5iv+z66Ofom3JYlSLYHLlbpxUW+fifdujYojGzH6NkGDDtYRUl
         nd8sNsqpvpKlO3//kN4PEG74AZG/xB1QpvRFbstkKzyJ09Ykutiaywk3gXj6UYOpsTYP
         ICcj+Pc4ksrcsnmAB8PaONIM7TnZSAHHp0zFGKNP+HI9jTHrrZqhTCNu3KJIQDx53Zdt
         5dNA==
X-Forwarded-Encrypted: i=1; AL+hErHn+ykY7Eyo7Au+PRlMw2VXUA1msvv3VribZFHYVwOC/spvcOp6ukYHdQL+92Si/4iv3E1ouurm63MmLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHaYMF3nCLL66nSs7O13s0fax+7pk31VKsNORO4Fo929HBQ6y5u
	uZDNwZcbuTH3p6ztgFvTPukCB2bP4GVlSH2ysDGdVR7Y7lfo7pXoFEcH
X-Gm-Gg: AZFdTZcR/abEIZhkfnZ3srtnbI+u/KzH/iwMVanmmiyF7pd63E9Xx7nlaz0XvGzCLuo
	+eF15o0jAr4S/LG/yog/5pWpNFHmAxdPmT7+MCfWrX4lRoTLSyvfSBHAohQz82Wwgi3VePK9sEg
	WqpS3uHBkzSOvyH4RjUiYPVcRXl47NcLr+5y9xSxXn18DVN+bNbqoke/CjUKWubge0HXqPEfMGf
	zkZZOMlSPeBf7CreNwQs+uPCkAkWNhs+kEWLMCKiGq6mErTA18IOMWQ4gTedZvCISY60EC26Gs7
	8lFQHQJ1WwmQTremNvpLKKapVJ0Qtv6vVr7JuqwXkOmRx2wZ/kI2uvdTUlbn3YIirR39xXFHl9y
	VMeBTZFgqTl/OhZ83LPmns1EJW3n8V8JEjJkIZ6n3c4wIdBCkCEiOY8o+QzrOrrEUOyfg1i2/ne
	Zhfh7DoV8hPC3hfmSvQuIr3hfA8H4t0IQ5vjCenGFc8YgB3XG7di9DIsM41v5KPKHY4JQqymL8I
	PKcDc81BHKA4HerfFzeKXcF3ZRMIvPir7FBLoLK4fB1TGi4yZTBOvNxk2eYgXjw4gjqV8DgDXjg
	oAeuZv+QXbQO9ARxiEgDWfWjXYH43alqfOutDkGeizkBmT/03B+aeHaYCHIEehJcaj7zDEI/9Le
	qVr1NIo8j+FFXi4QxH2qTjbUPMK7+5p5md8lVqJRhWOMwqyk6nmHN/flBCPDDTCmHoI3iSXvwoj
	a4UruwJHEv
X-Received: by 2002:a17:903:32c7:b0:2e8:4f3f:60dd with SMTP id d9443c01a7336-2f51f299a64mr33231215ad.37.1797457963372;
        Wed, 16 Dec 2026 13:52:43 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:42 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform: arm64: HP OmniBook 5 16 embedded controller
Date: Thu, 17 Dec 2026 03:22:31 +0530
Message-ID: <20261216215233.1962-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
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

This series adds a binding and a driver for the embedded controller of
the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the Snapdragon X2
Plus/Elite SoC.

The EC sits on I2C at 0x76 and takes commands through a mailbox. Its
protocol and its command and event codes follow HP's ACPI methods on
this laptop. The driver exposes the fan speed and four thermistors
through hwmon (the thermistors can also serve as thermal sensors for
skin temperature zones), the mute and mic mute LEDs, the keyboard
backlight level as a read-only LED and its timeout, the function-key
lock, and the F9 and F11 hotkeys, which only the EC reports. On suspend
and resume it tells the EC what HP's modern standby _DSM tells it.

The hwmon device is registered from the platform driver, as the other
EC drivers in drivers/platform/arm64/ do.

The board device tree that uses this binding will follow in a separate
series to the Qualcomm maintainers.

I would like this to make 7.5 if it is not too late; the ABI entries
say 7.5 and can move to 7.6 if it is.

Testing: the driver has run on the laptop daily since late September,
on Qualcomm's qcom-next, including suspend and resume. The board device
tree with the EC node passes dtbs_check against this binding.

Changes in v2:
- dt-bindings: describe the EC's event interrupt, make it required and
  add it to the example
- Drop the kbd_backlight_level attribute; register the level as a
  read-only platform::kbd_backlight LED with LED_BRIGHT_HW_CHANGED,
  notified on the EC's keyboard backlight events
- Read the LED state through a named mask instead of "& 1"
- Explain in a comment why commands without a reply do not read the
  reply buffer, as HP's ACPI does not
- Add a read-only fn_lock attribute, notified when Left Shift+Fn
  switches the mode inside the EC
- Add suspend and resume: display off and standby entry, then standby
  exit and display on, as HP's modern standby _DSM; retry the standby
  exit, since the first transfer after wake-up can fail
- Retry the event read and clear in the interrupt handler: the EC holds
  its event line until the event is cleared
- Link to v1: https://lore.kernel.org/r/20261109104914.1534-1-theflyingrahul@gmail.com

Rahul Pon (2):
  dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
  platform: arm64: Add HP OmniBook 5 16 embedded controller driver

 .../ABI/testing/sysfs-driver-hp-omnibook-5-ec |  26 +
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           |  54 ++
 MAINTAINERS                                   |   8 +
 drivers/platform/arm64/Kconfig                |  17 +
 drivers/platform/arm64/Makefile               |   1 +
 drivers/platform/arm64/hp-omnibook-5-ec.c     | 555 ++++++++++++++++++
 6 files changed, 661 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hp-omnibook-5-ec
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
 create mode 100644 drivers/platform/arm64/hp-omnibook-5-ec.c


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

