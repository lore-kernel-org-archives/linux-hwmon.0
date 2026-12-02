Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.130.44.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192060;
	b=F+Rh8n01mNPYs3uXTM2E3hzaPKL1JFWo02fHebGUe9Lji7vD+6u04Ec93fV0kasBKOrO
	 3ywsl4Wc0IiUnuGy3URPYFQSt7vEmoRhcnY7rbHpB0t53Txq54YhMK6B2nSayvSwxg5pA
	 5dilisoqyodWSs3MRYTxDFhmU1U2pIlZNOZT3szyVC+L9nb6ZcAYinls6FnjU0WN4FD6O
	 YXmpodrxdWewfsOWB6PsX6TOc3961QxMmxr7a4rw/9VSOhzBoZDpxKUhKBFqC520ZRnfD
	 CbYaz9zNASvily+GEXlKyQSQjQkQaQYUT7kaJ2XlnN9Il0YCi1Pal1K1kkVRkiULNMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192060;
	h=DMARC-Filter:X-MailGates:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=i0DHcJaATdVDtL/w8eoMLnwt1n9jm831eybPg53TEe8=;
	b=avno/6REUqMrgbcjEzKrbtaIP9/4J+KhiDX5Rzy6O+1ehTwBX5bigg9aDJ5kR9zWBHuK
	 ZLf+ljQ3d1KmqFOA73OiiYjA2j9wEcejYEvdj/hFtVFRUc7WLQ7iWs/B7CZNLjpJholf7
	 3CzPrs/cFaqQK0Ombx/2v8mKHhg4R24GyC2PeID/7kk0B4gzuhpmHXj2mDuMK7diHUhuS
	 IPRVTTa2Qzb+/FX7XojCbH1bG9aTnwI60Z2N4SZFXSP7MPY5Et/omYee8Ghc8dF7gdCUU
	 UMMBeKcwi08KC1ZV9kiF3lPlFLw5DYlacBDz1sgIGpMniLVqfnSuBzUel/YGyhFJOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=richtek.com;
	spf=pass smtp.mailfrom=richtek.com;
	dkim=pass header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b="rwa/uVpW";
	arc=none smtp.remote-ip=220.130.44.152
Received: from mg.richtek.com (mg.richtek.com [220.130.44.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D48A606A32F;
	Wed,  2 Dec 2026 06:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D48A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=richtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=richtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=rwa/uVpW
X-MailGates: (SIP:2,PASS,NONE)(compute_score:DELIVER,40,3)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=richtek.com;
	s=richtek; t=1796192056;
	bh=i0DHcJaATdVDtL/w8eoMLnwt1n9jm831eybPg53TEe8=; l=1421;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=rwa/uVpWkhQpba8cQ+wUMXdx+NIi8IfA2iswJsXWusp2EDI9NUACIxjJ9c5s2lNO/
	 +IitCiO+BIOlY8317BnIfe5HFAlX6lNZgexiwrclp2Wr+mw40VCYKYUAxg2XD00vbd
	 rNQFd8cRC+9l1Ox6JUH78iD9tN9MdLCTBgdnfaojMl9sDCUPIe0SLgvIfcXSzIO7Pe
	 qo0Bh6His7tewyAfexEQc6pVe5T3c9H7oKmcbRrq0zwm8/RMkL6H65miHbZIVzCalZ
	 f1yii4AsTGl+NsVNJrc8OkCZdBgFMw3TUTq5Cb6L4oHcx4X1JPfMPh9y+otLy7j8wQ
	 5/Ks/k/W561hQ==
Received: from 192.168.10.46
	by mg.richtek.com with MailGates ESMTPS Server V6.0(2325277:1:AUTH_RELAY)
	(envelope-from <cy_huang@richtek.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256); Wed, 02 Dec 2026 14:13:11 +0800 (CST)
Received: from ex4.rt.l (192.168.10.40) by ex5.rt.l (192.168.10.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.53; Wed, 2 Dec
 2026 14:13:11 +0800
Received: from ex5.rt.l (192.168.10.46) by ex4.rt.l (192.168.10.40) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.26; Wed, 2 Dec
 2026 14:13:10 +0800
Received: from git-send.richtek.com (192.168.10.154) by ex5.rt.l
 (192.168.10.45) with Microsoft SMTP Server id 15.2.2562.53 via Frontend
 Transport; Wed, 2 Dec 2026 14:13:10 +0800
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
Subject: [PATCH v3 0/2] hwmon: pmbus: Add support for Richtek RTQ2886B
Date: Wed, 2 Dec 2026 14:13:04 +0800
Message-ID: <cover.1796191594.git.cy_huang@richtek.com>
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

v3
- Add comment lines to explain VOUT_MAX/VOUT_MIN
- Check I2C adapter capability for PEC
- Add comment lines to explian why need PEC

v2
- Document the rtq2886 variant
- Move the default config into probe
- Remove weak MFR_ID identification
- Directly pass the rtq2886_info into pmbus_do_probe
- Add named initializaion for i2c_device_id


ChiYuan Huang (2):
  dt-bindings: hwmon: pmbus/rtq2886b: Add Richtek RTQ2886B support
  hwmon: (pmbus/rtq2886b) Add driver for Richtek RTQ2886B

 .../hwmon/pmbus/richtek,rtq2886b.yaml         |  60 +++++++++
 Documentation/hwmon/index.rst                 |   1 +
 Documentation/hwmon/rtq2886b.rst              |  58 +++++++++
 MAINTAINERS                                   |   8 ++
 drivers/hwmon/pmbus/Kconfig                   |  19 +++
 drivers/hwmon/pmbus/Makefile                  |   1 +
 drivers/hwmon/pmbus/rtq2886b.c                | 118 ++++++++++++++++++
 7 files changed, 265 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
 create mode 100644 Documentation/hwmon/rtq2886b.rst
 create mode 100644 drivers/hwmon/pmbus/rtq2886b.c

-- 
2.43.0

