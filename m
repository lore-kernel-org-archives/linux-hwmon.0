Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.130.44.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007817;
	b=E1ZtICo9tdFENSM7dbGPpn+E7wAWrIZjL6iVxyX1njkwZJqmwfeWHvlsPRAOdkGqxsS8
	 y11tKy0epYLtivF6FiWRkQNAYCTDjxzzZnozGbvXFPqP6qhMMNP0ipzq8xjX1KtrxUF3g
	 qTCz1p62t6mvtz5mV0LUcVunmz+xIbEEBWh6Unm/qj9/AQtDMX6ONpZP3qwGitgo167J0
	 ixOkwVDFC+OlqK2yWo5PnH19hTgjo1YNzbZ88BkEuD/yHvV2MBmJP/CuF2okuTmGbhV0M
	 8ADmvevYXqX0P1LhD90t6V9NA5sWR4BVdwV/LAvavQkc9jxXxi3MEZUPZBVBmx6WHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007817;
	h=DMARC-Filter:X-MailGates:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=AAVMru493JtRnX+YC4Du0s7C4Pu/NmNI5bNqYtEZ43s=;
	b=LGLTt6O5BRiG1pdWLDHr5bmJDw8+DyUxeSuJWLYRd/Wbqr6JsNjS/xPOgHyBxgVn6Vwj
	 peNTSFQH/ztfigpQPTUWIhHWKBdvrCFTmaSaS60Pa9Qeg9GSipfUFHulJTLYjVpNP6tsF
	 Q5B1iQEOwdLezHEoWaTSpsT29oCw0G/8jWvUzV8FfyCEWnaoI69KvbGqNLluXNU3a+VKr
	 0JTmzgLMiVwYgGxjLrLMSGei5wt8iLO1KAJLQFv2P2WtQlUBNKWVU6VGDvMT7+NkEqOWk
	 5lMD1nfVkdc0R1hX9s8arHxy9jtYrqaGny55sJ8kljAuoS88mAJ6XFTmFmzBP8eJE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=richtek.com;
	spf=pass smtp.mailfrom=richtek.com;
	dkim=pass header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=i3Nhtq7r;
	arc=none smtp.remote-ip=220.130.44.152
Received: from mg.richtek.com (mg.richtek.com [220.130.44.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6A5606A31C;
	Mon, 30 Nov 2026 03:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC6A5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=richtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=richtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=i3Nhtq7r
X-MailGates: (SIP:2,PASS,NONE)(compute_score:DELIVER,40,3)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=richtek.com;
	s=richtek; t=1796007813;
	bh=AAVMru493JtRnX+YC4Du0s7C4Pu/NmNI5bNqYtEZ43s=; l=1065;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=i3Nhtq7rW8BcM3LWdwzwXHNQN6TSdyd7NGbYAhhHRAWN/jJ+dbmjOVmmizlEmmogs
	 zxabZz/n4PoPq9mRBpiFFA9K63TBm5OGozCNfr0JPazaxGI2+GyjSBmh8jnPyQut2f
	 wyDnBSzmUhJMajhSY1D+eYElaOL3tLaZMfE3ChMNiOFahu+brid5pr/G4EoEL7TmNq
	 BHmEO4wWisRzVCmGhjM33hnZjgY+ubYgFFKAT5pwLtUPS2zfcZuxdnnScAEsDMMoDt
	 VZvvw4ScBzhabiG0SSROhdVeAUW9lf4o1kMJx9IjI9S3pASbe+gnp6l0ELAkhpPFpN
	 +Iv71DHSzd9JA==
Received: from 192.168.10.46
	by mg.richtek.com with MailGates ESMTPS Server V6.0(2325282:0:AUTH_RELAY)
	(envelope-from <cy_huang@richtek.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256); Mon, 30 Nov 2026 11:02:05 +0800 (CST)
Received: from ex3.rt.l (192.168.10.70) by ex5.rt.l (192.168.10.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.53; Mon, 30 Nov
 2026 11:02:05 +0800
Received: from ex6.rt.l (192.168.10.47) by ex3.rt.l (192.168.10.70) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.26; Mon, 30 Nov
 2026 11:02:04 +0800
Received: from git-send.richtek.com (192.168.10.154) by ex6.rt.l
 (192.168.10.45) with Microsoft SMTP Server id 15.2.2562.53 via Frontend
 Transport; Mon, 30 Nov 2026 11:02:04 +0800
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
Subject: [PATCH 0/2] hwmon: pmbus: Add support for Richtek RTQ2886B
Date: Mon, 30 Nov 2026 11:01:57 +0800
Message-ID: <cover.1796005535.git.cy_huang@richtek.com>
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

ChiYuan Huang (2):
  dt-bindings: hwmon: pmbus/rtq2886b: Add Richtek RTQ2886B support
  hwmon: (pmbus/rtq2886b) Add driver for Richtek RTQ2886B

 .../hwmon/pmbus/richtek,rtq2886b.yaml         |  60 +++++++++
 Documentation/hwmon/index.rst                 |   1 +
 Documentation/hwmon/rtq2886b.rst              |  54 ++++++++
 MAINTAINERS                                   |   8 ++
 drivers/hwmon/pmbus/Kconfig                   |  19 +++
 drivers/hwmon/pmbus/Makefile                  |   1 +
 drivers/hwmon/pmbus/rtq2886b.c                | 117 ++++++++++++++++++
 7 files changed, 260 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
 create mode 100644 Documentation/hwmon/rtq2886b.rst
 create mode 100644 drivers/hwmon/pmbus/rtq2886b.c

-- 
2.43.0

