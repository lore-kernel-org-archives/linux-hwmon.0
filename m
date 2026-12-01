Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.130.44.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087561;
	b=JfjZJGfDlHAfCd7wjI9cFIPylboz6W1ne2Xue2fGYGxE/1UQr8yFu1SWO/tlug9Eb8Lq
	 BoCsWe1f/QnjxZPFOrQay+72OoupSbjaX2kVx8MpbBBnWg8rj/gWAMQziy5YnsQS0BvqV
	 upce9cnU5h15NFRTAIWksA6SLd+Uw6jS/zxhlXJeIFJA6mnpoxDwsZ/xt7UXZywcmp5Tr
	 FeChBC/tsRgF3JKFugU1ZW93dOE3fHMtE7i95pdNlzsLWDFF/sERYKdxwgRgwfPEMXnbR
	 HRCZ+S9B+SIiRcQUZG6jrE4J11KDyP2qNF3Ukoap3YDfJohW4fNiwmnU1dW+NzK7QmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087561;
	h=DMARC-Filter:X-MailGates:DKIM-Signature:Received:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=WMYWBNo3zulihR53UX/fIC2mpW6e0K6CV3Q9FBokGg8=;
	b=VgaF+LLXnR+OpXBqXGYoZpNiVKpy15J5gXQAgfEkr3jgdQEI3yRg84knIMLkPdjaaTVY
	 TgEWXTbVbAudUNKCofx27RyL6vMqjkRFGWr9IFqk1Oj3s8M6+MhcXaSgf46PaVDZJkc1j
	 sdVtK9FeUDr+hd786jviCRvmfwFvtzQCTEM5tODH+ZoTczYnZy3aFZfQBCdbvZlFKhLPW
	 TnjGgrq/t53XEj9UsI4RCECFLNCOvAdnazCf7n3knDKiZEy7cfIyF6VgU06lnYONaf9jW
	 vDCsLUgyKKaS5dxMrIHpiA3lwkA2bJ57RvW1sm8+VghBvxDAMh+36XaYS8HNQK893Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=richtek.com;
	spf=pass smtp.mailfrom=richtek.com;
	dkim=pass header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=Kiq0ziHh;
	arc=none smtp.remote-ip=220.130.44.152
Received: from mg.richtek.com (mg.richtek.com [220.130.44.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B69F606A31A;
	Tue,  1 Dec 2026 01:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B69F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=richtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=richtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=Kiq0ziHh
X-MailGates: (SIP:2,PASS,NONE)(compute_score:DELIVER,40,3)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=richtek.com;
	s=richtek; t=1796087557;
	bh=WMYWBNo3zulihR53UX/fIC2mpW6e0K6CV3Q9FBokGg8=; l=1282;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Kiq0ziHh2xr3mRRMJsKPuc1spRO7besWubs9b9xh811NLiM5dW262ZTiwckauNVP1
	 zwtDY5Bn3JF9uxa9/XwFn83Jv2KbAnFxJSSM1XvU1/kUqwwEvNC0lEMB8+TY27xVGx
	 +S3RivQGzF4fU/VtgmzwQel61KmHbb3ziiCNbSbx2ekPnXqTIGIKCZGl6LR2CUhGIo
	 ahmKjvoejHdCbOI6u9toaOpGr4IKiKIpk7GAwBB2n/ZvdNN4zAKrBu3KDONe6hNMbP
	 7IMAbr5jLpDgQlN8iwO8cC4dbnzQEdDgGuf/KhBHAIlT4BYfZONkrOQAHuxzcZxHbw
	 nM6j6dzIyf+Wg==
Received: from 192.168.10.47
	by mg.richtek.com with MailGates ESMTPS Server V6.0(2325302:0:AUTH_RELAY)
	(envelope-from <cy_huang@richtek.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256); Tue, 01 Dec 2026 09:12:16 +0800 (CST)
Received: from ex6.rt.l (192.168.10.47) by ex6.rt.l (192.168.10.47) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.53; Tue, 1 Dec
 2026 09:11:55 +0800
Received: from git-send.richtek.com (192.168.10.154) by ex6.rt.l
 (192.168.10.45) with Microsoft SMTP Server id 15.2.2562.53 via Frontend
 Transport; Tue, 1 Dec 2026 09:11:55 +0800
From: <cy_huang@richtek.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
CC: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, Alexis Czezar Torreno
	<alexisczezar.torreno@analog.com>, Sanman Pradhan <psanman@juniper.net>,
	Ashish Yadav <ashish.yadav@infineon.com>, Matti Vaittinen
	<mazziesaccount@gmail.com>, Colin Huang <u8813345@gmail.com>, Vincent Jardin
	<vjardin@free.fr>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>, Ziming Zhu
	<ziming.zhu@silergycorp.com>, Carlos Jones Jr <carlosjr.jones@analog.com>,
	Wensheng Wang <wenswang@yeah.net>, Charles Hsu <hsu.yungteng@gmail.com>,
	Brian Chiang <chiang.brian@inventec.com>, ChiYuan Huang
	<cy_huang@richtek.com>, <oliver_tai@richtek.com>, <lucas_tsai@richtek.com>,
	<linux-hwmon@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 0/2] hwmon: pmbus: Add support for Richtek RTQ2886B
Date: Tue, 1 Dec 2026 09:11:50 +0800
Message-ID: <cover.1796086905.git.cy_huang@richtek.com>
X-Mailer: git-send-email 2.43.5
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
Content-Type: text/plain

From: ChiYuan Huang <cy_huang@richtek.com>

The RTQ2886B is a PMBus-controlled single-output synchronous buck
regulator.

The RTQ2880B and RTQ2882B are register-compatible derivatives of the
RTQ2886B and are supported through the same driver.

This series adds the Devicetree binding, PMBus driver, regulator
integration, and MAINTAINERS entry for these devices.

v2
- Document the rtq2886 variant
- Move the default config into probe
- Remove weak MFR_ID identification
- Directly pass the rtq2886_info into pmbus_do_probe
- Add named initializaion for i2c_device_id

ChiYuan Huang (2):
  dt-bindings: hwmon: pmbus/rtq2886b: Add Richtek RTQ2886B support
  hwmon: (pmbus/rtq2886b) Add driver for Richtek RTQ2886B

 .../hwmon/pmbus/richtek,rtq2886b.yaml         |  60 +++++++++++
 Documentation/hwmon/index.rst                 |   1 +
 Documentation/hwmon/rtq2886b.rst              |  58 ++++++++++
 MAINTAINERS                                   |   8 ++
 drivers/hwmon/pmbus/Kconfig                   |  19 ++++
 drivers/hwmon/pmbus/Makefile                  |   1 +
 drivers/hwmon/pmbus/rtq2886b.c                | 100 ++++++++++++++++++
 7 files changed, 247 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
 create mode 100644 Documentation/hwmon/rtq2886b.rst
 create mode 100644 drivers/hwmon/pmbus/rtq2886b.c

-- 
2.43.0

